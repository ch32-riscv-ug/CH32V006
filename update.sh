#!/bin/bash
#
# Download this mirror's documents and extract its EVT archive.
# このmirrorが担当する文書をダウンロードし、EVTを展開する。
# Run by GitHub Actions (.github/workflows/update.yml); the workflow does git commit/push.
# GitHub Actions から実行される。git の commit/push はワークフローが行う。
#
# What to fetch is not written here. It comes from the catalogue in
# ch32-riscv-ug/ch32-device-data, which records for every WCH document its download
# id per language and which mirror owns it. That assignment is a judgement -- one
# datasheet can cover several product families, the same document is published under
# two names, and a product with its own reference manual needs its own mirror -- so it
# is decided in one place rather than repeated in ten update scripts.
# 取得対象はここには書かない。ch32-device-data のカタログが、文書ごとの言語別
# download id と担当mirrorを持つ。どの文書がどのmirrorのものかは判断を要する
# ため、10箇所のスクリプトに複製せず1箇所で決める。
#
# Failure policy / 失敗時の方針:
#   - any HTTP error status (4xx incl. 404, and 5xx) -> fail the job (alert).
#     HTTP エラー応答(404 等の 4xx・5xx サーバエラー)はジョブを失敗させて通知する。
#   - transport-level glitches only (HTTP/2 PROTOCOL_ERROR, timeout, reset,
#     empty / truncated transfer) -> skip this file; the next daily run retries.
#     伝送レベルの一時障害はその回スキップし翌日再試行。
#   One request per file, no in-run retry — the daily schedule is the retry.
#   リトライせず1ファイル1回のみ。日次実行が再試行を兼ねる。

set -euo pipefail

cd "$(dirname "$0")"

# The mirror names itself; the catalogue says what belongs to it.
# mirror名は自分で名乗り、担当文書はカタログが決める。
REPOSITORY="${REPOSITORY:-$(basename "$(pwd)")}"
CATALOGUE_URL="${CATALOGUE_URL:-https://raw.githubusercontent.com/ch32-riscv-ug/ch32-device-data/main/manifests/documents.json}"
CATALOGUE_CACHE="documents.json"

HARD_FAILS=()     # HTTP error status (4xx/5xx) -> fail the job
SOFT_FAILS=()     # transport glitch -> skip this file, retry next run
LAST_FETCH_OK=0   # set by fetch(): 1 if the last call updated the file

# fetch <url> <output>
#   One attempt: download to a temp file, validate it, then atomically replace the
#   target. Forces HTTP/1.1 to avoid the intermittent HTTP/2 PROTOCOL_ERROR from the
#   CDN. Never aborts the script: outcomes go to HARD_FAILS / SOFT_FAILS.
fetch() {
  local url="$1" out="$2"
  local tmp="${out}.download.$$"
  local code
  LAST_FETCH_OK=0
  echo "Fetching ${out} <- ${url}"
  code=$(curl -sSL --http1.1 \
              --connect-timeout 30 --max-time 900 \
              --speed-time 30 --speed-limit 1024 \
              -o "$tmp" -w '%{http_code}' "$url") || code="000"
  if [ "$code" = "200" ] && _valid "$tmp" "$out"; then
    mv -f "$tmp" "$out"
    echo "  saved ${out} ($(wc -c < "$out") bytes)"
    LAST_FETCH_OK=1
    return 0
  fi
  rm -f "$tmp"
  if [ "$code" = "200" ] || [ "$code" = "000" ]; then
    echo "  -> transient failure (status=${code}); skipping, will retry next run" >&2
    SOFT_FAILS+=("${out}  ${url}")
  else
    echo "  -> HTTP ${code}: genuine error (URL changed or server error)" >&2
    HARD_FAILS+=("${out}  HTTP ${code}  ${url}")
  fi
}

# _valid <tmpfile> <outname>: true if the download looks complete and correct.
_valid() {
  local tmp="$1" out="$2"
  [ -s "$tmp" ] || { echo "  -> empty" >&2; return 1; }
  case "${out##*.}" in
    PDF|pdf)
      if [ "$(head -c 4 "$tmp")" != "%PDF" ]; then
        echo "  -> not a PDF" >&2
        return 1
      fi
      ;;
    ZIP|zip)
      if ! unzip -tqq "$tmp" >/dev/null 2>&1; then
        echo "  -> not a valid ZIP" >&2
        return 1
      fi
      ;;
  esac
  return 0
}

# unzip_evt <zipfile>: replace ./EVT with the contents of a freshly fetched zip.
unzip_evt() {
  rm -rf EVT
  unzip -O GB2312 "$1"
  rm -f "$1"
}

finish() {
  if [ ${#SOFT_FAILS[@]} -gt 0 ]; then
    echo "::warning::skipped ${#SOFT_FAILS[@]} download(s) due to transient errors; will retry next run"
    printf '  %s\n' "${SOFT_FAILS[@]}"
  fi
  if [ ${#HARD_FAILS[@]} -gt 0 ]; then
    echo "::error::${#HARD_FAILS[@]} download(s) failed with a genuine error (URL changed / server error)" >&2
    printf '  %s\n' "${HARD_FAILS[@]}" >&2
    exit 1
  fi
}

# Refresh the catalogue, but keep working from the committed copy if the fetch
# fails: a bad day upstream should not stop the mirror from updating its files.
# カタログ取得に失敗しても、commit済みの写しで動き続ける。
#
# **Only this mirror's own rows are kept.** Upstream lists every document WCH
# publishes (76 of them); a mirror owns 3 to 7. Committing the whole catalogue
# meant that changing one document's download id produced an "update (automated)"
# commit in **every** mirror, including the twelve that own nothing that changed.
# ch32-device-data records each mirror's HEAD in `catalog/sources.csv` to tell
# "the input moved" from "the generation was not re-run", so a commit that moves
# no document takes that signal away. Slicing keeps the offline fallback intact
# (`plan()` below reads exactly these rows) and makes the committed file change
# only when this mirror's own documents change.
#
# 上流のカタログは全76文書、mirrorの担当は3〜7件。丸ごとcommitしていたので、
# 無関係な文書のidが変わっただけで13 mirror全部に空身のコミットが立ち、
# `catalog/sources.csv`の「入力が動いたか」の判定を潰していた。担当ぶんだけ持つ。
# 取得・JSON検査・切り出しをすべて `documents.json.new` の上でやる。この名前は
# **どの mirror の .gitignore も既に無視している**ので、一時ファイルを増やさずに済む
# （増やすと13本の .gitignore を触ることになり、しかも途中で落ちたときに
# `git add -A` が拾う候補が増える）。
slice_catalogue() {
  REPOSITORY="$REPOSITORY" python3 - "$1" <<'SLICEEOF'
import json, os, sys

path = sys.argv[1]
try:
    full = json.load(open(path, encoding="utf-8"))
except (OSError, ValueError) as exc:
    print(f"  -> not usable as a catalogue: {exc}", file=sys.stderr)
    sys.exit(1)
mine = os.environ["REPOSITORY"]
kept = [d for d in full.get("documents", []) if mine in (d.get("repositories") or [])]
if not kept:
    # An empty slice means the fetch returned a broken catalogue, or this mirror
    # lost its assignment upstream. Either way, do not overwrite a good copy --
    # exit non-zero and let the caller fall back to the committed one.
    # 空になるのは取得が壊れたか担当が外れたとき。良い写しは潰さない。
    print(f"  -> the catalogue assigns no document to {mine}", file=sys.stderr)
    sys.exit(1)
out = {k: v for k, v in full.items() if k != "documents"}
out["repository"] = mine
out["catalogue_note"] = (
    "Only the documents assigned to this mirror. The full catalogue is "
    "manifests/documents.json in ch32-riscv-ug/ch32-device-data."
)
out["documents"] = kept
with open(path, "w", encoding="utf-8") as f:
    json.dump(out, f, ensure_ascii=False, indent=2)
    f.write("\n")
print(f"  {len(kept)} document(s) assigned to {mine}")
SLICEEOF
}

echo "Catalogue: ${CATALOGUE_URL}"
if curl -sSL --http1.1 --connect-timeout 30 --max-time 120 \
        -o "${CATALOGUE_CACHE}.new" "$CATALOGUE_URL" \
   && slice_catalogue "${CATALOGUE_CACHE}.new"; then
  mv -f "${CATALOGUE_CACHE}.new" "$CATALOGUE_CACHE"
  echo "  updated ${CATALOGUE_CACHE} for ${REPOSITORY}"
else
  echo "::warning::could not refresh the catalogue; using the committed copy"
  if [ ! -f "$CATALOGUE_CACHE" ]; then
    echo "::error::no catalogue available (fetch failed and no committed copy)" >&2
    rm -f "${CATALOGUE_CACHE}.new"
    exit 1
  fi
fi
rm -f "${CATALOGUE_CACHE}.new"

mkdir -p datasheet_en datasheet_zh

# Emit one "<language> <file_id> <name>" line per document assigned to this mirror.
# 担当文書を1行1件で書き出す。
#
# **An EVT archive gets one line, not one per language.** ./EVT holds a single
# tree, and each archive replaces it whole. With both languages fetched in turn,
# the tree was whichever download happened to succeed last: on 2026-12-18 the
# Chinese CH32H417EVT.ZIP (1.81) timed out, the English one (1.3, a year older)
# had already replaced ./EVT, and the mirror committed the old tree -- 2,391
# files deleted, the example list dated 2025.10 instead of 2026.11. So pick the
# newer version the catalogue states (Chinese on a tie, as the Chinese site
# usually leads), fetch only that, and leave ./EVT untouched when it fails.
# EVT は ./EVT 1つを丸ごと置き換えるので、言語ごとに順に取ると「最後に成功した
# 方」が残る。2026-12-18 に H417 の中国語版(1.81)が時間切れになり、先に展開した
# 英語版(1.3、1年古い)が commit された。カタログの版が新しい方だけを取る
# （同じ版なら中国語版）。取れなければ ./EVT は触らない。
plan() {
  REPOSITORY="$REPOSITORY" python3 - "$CATALOGUE_CACHE" <<'PYEOF'
import json, os, sys

def version_key(lang, src):
    # WCH numbers versions as decimals (1.8 -> 1.81 -> 1.9). An unreadable one
    # ranks lowest; the language breaks ties, zh first.
    try:
        number = float(src.get("version") or "")
    except ValueError:
        number = float("-inf")
    return (number, lang == "zh")

catalogue = json.load(open(sys.argv[1], encoding="utf-8"))
mine = os.environ["REPOSITORY"]
for doc in catalogue["documents"]:
    if doc.get("status") != "assigned" or mine not in doc.get("repositories", []):
        continue
    sources = [(lang, src) for lang, src in sorted(doc.get("sources", {}).items())
               if src.get("file_id") is not None]
    if doc["name"].lower().endswith(".zip") and sources:
        sources = [max(sources, key=lambda item: version_key(*item))]
    for lang, src in sources:
        print(lang, src["file_id"], doc["name"])
PYEOF
}

PLAN="$(plan)"
if [ -z "$PLAN" ]; then
  echo "::error::the catalogue assigns no document to ${REPOSITORY}" >&2
  exit 1
fi
echo "${REPOSITORY}: $(printf '%s\n' "$PLAN" | wc -l) document(s) to fetch"

# An EVT archive (one language only, chosen by plan()) is fetched at the top level
# and replaces ./EVT only once it has downloaded and tested whole; PDFs go to the
# directory of their language. Only the Chinese site publishes some documents, and
# the two languages can be at different versions, so each PDF is fetched on its own.
# EVTは直下で取得し、完全に取れたときだけ ./EVT を置き換える（言語は plan() が
# 1つ選ぶ）。PDFは言語別ディレクトリへ。
while read -r lang id name; do
  [ -n "$name" ] || continue
  case "$lang" in
    en) url="https://www.wch-ic.com/download/file?id=${id}" ;;
    zh) url="https://file.wch.cn/download/file?id=${id}" ;;
    *)  echo "::error::unknown language '${lang}' in the catalogue" >&2; exit 1 ;;
  esac
  case "$name" in
    *.ZIP|*.zip)
      fetch "$url" "$name"
      if [ "$LAST_FETCH_OK" = 1 ]; then unzip_evt "$name"; fi
      ;;
    *)
      ( cd "datasheet_${lang}" && fetch "$url" "$name" )
      ;;
  esac
done <<< "$PLAN"

# The README is generated from the normalised tables in ch32-device-data and
# fetched like the catalogue, so mirrors carry no generator and need no
# cross-repository token. Not fatal: a repository without a generated README
# keeps its existing one, and a transient failure retries tomorrow.
# READMEはch32-device-dataのtablesから生成されたものを取得して置き換える。
# 生成が無いrepositoryや一時障害は警告のみで、既存READMEを保持する。
README_URL="${README_URL:-https://raw.githubusercontent.com/ch32-riscv-ug/ch32-device-data/main/generated/readme/${REPOSITORY}.md}"
readme_code=$(curl -sSL --http1.1 --connect-timeout 30 --max-time 120   -o README.md.download -w '%{http_code}' "$README_URL") || readme_code="000"
if [ "$readme_code" = "200" ] && head -1 README.md.download | grep -q "^# "; then
  mv -f README.md.download README.md
  echo "README.md updated from the generated tables"
else
  rm -f README.md.download
  echo "::warning::README not updated (HTTP ${readme_code}); keeping the existing one"
fi

finish
