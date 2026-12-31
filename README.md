# CH32V006

<!-- This file is generated from ch32-riscv-ug/ch32-device-data (index/ + evidence/ + pipeline/build/build_readme.py). Edit there, not here. -->

[Choose a part](#product-comparison) &middot; [Documents](#documents) &middot; [Pin maps](#pin-maps--alternate-functions) &middot; [Pin viewer](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007) &middot; [Errata](#errata) &middot; [Examples](#evt-examples) &middot; [Address map](#address-map)

## Quick start

Programming and debug: **1-wire SDI** (WCH-Link, `Serial Debug Interface`).

### Debug / serial defaults

Where these land **without writing a remap register**. SWD is live at reset; the UART pads are not -- the pin must still be put into alternate-function mode. See `route` in evidence/README.ja.md.

| Series | SWDIO | SWCLK | UART TX | UART RX |
|---|---|---|---|---|
| CH32M007 | PD1 | PB3 | PD5 (USART1) | PD6 (USART1); PB3 (USART2) |
| CH32V002 | PD1 | - | PD5 (USART1) | PD6 (USART1) |
| CH32V004 | PD1 | - | PD5 (USART1) | PD6 (USART1) |
| CH32V005 | PD1 | PB3 | PD5 (USART1) | PD6 (USART1); PB3 (USART2) |
| CH32V006 | PD1 | PB3 | PD5 (USART1); PA7 (USART2) | PD6 (USART1); PB3 (USART2) |
| CH32V007 | PD1 | PB3 | PD5 (USART1); PA7 (USART2) | PD6 (USART1); PB3 (USART2) |

### Datasheets and reference manual

- CH32V002DS0.PDF (datasheet): [English](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF) · [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF)
- CH32V004DS0.PDF (datasheet): [English](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V004DS0.PDF) · [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V004DS0.PDF)
- CH32V006DS0.PDF (datasheet): [English](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V006DS0.PDF) · [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS0.PDF)
- CH32V006DS2.PDF (datasheet): [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS2.PDF)
- CH32V007DS0.PDF (datasheet): [English](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF) · [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF)
- CH32V00XRM.PDF (reference manual): [English](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V00XRM.PDF) · [中文](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V00XRM.PDF)

## Series

Flash and SRAM list every value the series has; more than one means it varies by part number, and the per-part values are in the comparison table below.

| Series | Core | ISA | Flash | SRAM | Main clock | VDD | Packages | Products | Official |
|---|---|---|---|---|---|---|---|---|---|
| **CH32M007** | QingKe V2C | RV32EmC | 62K | 8K | 48 MHz | 2.0-5.5V | QFN26C3,QFN32,QSOP24,QSOP28 | 5 | [en](https://www.wch-ic.com/products/CH32M007.html) / [zh](https://www.wch.cn/products/CH32M007.html) |
| **CH32V002** | QingKe V2C | RV32EmC | 16K | 4K | 48 MHz | 2.0-5.5V | QFN12,QFN20,SOP16,SOP8,TSSOP20 | 5 | [en](https://www.wch-ic.com/products/CH32V002.html) / [zh](https://www.wch.cn/products/CH32V002.html) |
| **CH32V004** | QingKe V2C | RV32EmC | 32K | 6K | 48 MHz | 2.7-5.5V | QFN20L,TSSOP20 | 2 | [en](https://www.wch-ic.com/products/CH32V004.html) / [zh](https://www.wch.cn/products/CH32V004.html) |
| **CH32V005** | QingKe V2C | RV32EmC | 32K | 6K | 48 MHz | 2.0-5.5V | QFN12,QFN20,QSOP24,TSSOP20 | 4 | [en](https://www.wch-ic.com/products/CH32V005.html) / [zh](https://www.wch.cn/products/CH32V005.html) |
| **CH32V006** | QingKe V2C | RV32EmC | 16K/62K | 4K/8K | 48 MHz | 2.0-5.5V | QFN12,QFN20,QFN32,QSOP24,TSSOP20 | 9 | [en](https://www.wch-ic.com/products/CH32V006.html) / [zh](https://www.wch.cn/products/CH32V006.html) |
| **CH32V007** | QingKe V2C | RV32EmC | 62K | 8K | 48 MHz | 2.0-5.5V | QFN32,QSOP24 | 4 | [en](https://www.wch-ic.com/products/CH32V007.html) / [zh](https://www.wch.cn/products/CH32V007.html) |

## Product comparison

### CH32M007 product comparison

Only the 4 rows that differ between these 5 products; the other 15 are the same for all of them.

| | [CH32M007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8R6)&#8203;(QSOP24) | [CH32M007&#8203;E8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8U7)&#8203;(QFN26C3) | [CH32M007&#8203;G8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R6)&#8203;(QSOP28) | [CH32M007&#8203;G8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R7)&#8203;(QSOP28) | [CH32M007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007K8U7)&#8203;(QFN32) |
|---|---|---|---|---|---|
| **GPIO** | 15 | 16 | 12 | 12 | 17 |
| **Temperature** | -40..85C | -40..105C | -40..85C | -40..105C | -40..105C |
| Three-phase pre-drive Voltage | 24V | 24V | 48V | 48V | 48V |
| Structure | P+N | P+N | N+N | N+N | N+N |

<details><summary>All 19 rows</summary>

| | [CH32M007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8R6)&#8203;(QSOP24) | [CH32M007&#8203;E8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8U7)&#8203;(QFN26C3) | [CH32M007&#8203;G8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R6)&#8203;(QSOP28) | [CH32M007&#8203;G8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R7)&#8203;(QSOP28) | [CH32M007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007K8U7)&#8203;(QFN32) |
|---|---|---|---|---|---|
| **Flash** | 62K | 62K | 62K | 62K | 62K |
| **SRAM** | 8K | 8K | 8K | 8K | 8K |
| **GPIO** | 15 | 16 | 12 | 12 | 17 |
| **Temperature** | -40..85C | -40..105C | -40..85C | -40..105C | -40..105C |
| ADTM | 1 | 1 | 1 | 1 | 1 |
| GPTM | 1 | 1 | 1 | 1 | 1 |
| Streamlined timer | 1 | 1 | 1 | 1 | 1 |
| Watchdog | 2 | 2 | 2 | 2 | 2 |
| Three-phase pre-drive Voltage | 24V | 24V | 48V | 48V | 48V |
| Structure | P+N | P+N | N+N | N+N | N+N |
| ADC | 7+2 | 7+2 | 7+2 | 7+2 | 7+2 |
| Touch-key button | 7 | 7 | 7 | 7 | 7 |
| OPA | 1 | 1 | 1 | 1 | 1 |
| OPA Polling | 3 | 3 | 3 | 3 | 3 |
| CMP | 2 | 2 | 2 | 2 | 2 |
| Serial port | 2 | 2 | 2 | 2 | 2 |
| I2C | 1 | 1 | 1 | 1 | 1 |
| SPI | 1 | 1 | 1 | 1 | 1 |
| BOOT+Code area | 65K | 65K | 65K | 65K | 65K |

</details>

### CH32V002 product comparison

Only the 3 rows that differ between these 5 products; the other 8 are the same for all of them.

| | [CH32V002&#8203;A4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002A4M6)&#8203;(SOP16) | [CH32V002&#8203;D4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002D4U6)&#8203;(QFN12) | [CH32V002&#8203;F4P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4P6)&#8203;(TSSOP20) | [CH32V002&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4U6)&#8203;(QFN20) | [CH32V002&#8203;J4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002J4M6)&#8203;(SOP8) |
|---|---|---|---|---|---|
| **GPIO** | 14 | 11 | 18 | 18 | 6 |
| ADC | 6+2 | 4+2 | 8+2 | 8+2 | 6+2 |
| SPI | 1 | - | 1 | 1 | - |

<details><summary>All 11 rows</summary>

| | [CH32V002&#8203;A4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002A4M6)&#8203;(SOP16) | [CH32V002&#8203;D4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002D4U6)&#8203;(QFN12) | [CH32V002&#8203;F4P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4P6)&#8203;(TSSOP20) | [CH32V002&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4U6)&#8203;(QFN20) | [CH32V002&#8203;J4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002J4M6)&#8203;(SOP8) |
|---|---|---|---|---|---|
| **Flash** | 16K | 16K | 16K | 16K | 16K |
| **SRAM** | 4K | 4K | 4K | 4K | 4K |
| **GPIO** | 14 | 11 | 18 | 18 | 6 |
| **Temperature** | -40..85C | -40..85C | -40..85C | -40..85C | -40..85C |
| ADTM | 1 | 1 | 1 | 1 | 1 |
| GPTM | 1 | 1 | 1 | 1 | 1 |
| Watchdog | 2 | 2 | 2 | 2 | 2 |
| ADC | 6+2 | 4+2 | 8+2 | 8+2 | 6+2 |
| Serial port | 1 | 1 | 1 | 1 | 1 |
| I2C | 1 | 1 | 1 | 1 | 1 |
| SPI | 1 | - | 1 | 1 | - |

</details>

### CH32V004 product comparison

| | [CH32V004&#8203;F6P1](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004F6P1)&#8203;(TSSOP20) | [CH32V004&#8203;F6U1](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004F6U1)&#8203;(QFN20L) |
|---|---|---|
| **Flash** | 32K | 32K |
| **SRAM** | 6K | 6K |
| **GPIO** | 18 | 18 |
| ADTM | 1 | 1 |
| GPTM | 1 | 1 |
| Watchdog | 2 | 2 |
| ADC | 8+2 | 8+2 |
| Serial port | 1 | 1 |
| I2C | 1 | 1 |
| SPI | 1 | 1 |

### CH32V005 product comparison

Only the 3 rows that differ between these 4 products; the other 9 are the same for all of them.

| | [CH32V005&#8203;D6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005D6U6)&#8203;(QFN12) | [CH32V005&#8203;E6R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005E6R6)&#8203;(QSOP24) | [CH32V005&#8203;F6P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6P6)&#8203;(TSSOP20) | [CH32V005&#8203;F6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6U6)&#8203;(QFN20) |
|---|---|---|---|---|
| **GPIO** | 11 | 22 | 18 | 18 |
| ADC | 4+2 | 8+2 | 8+2 | 8+2 |
| SPI | - | 1 | 1 | 1 |

<details><summary>All 12 rows</summary>

| | [CH32V005&#8203;D6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005D6U6)&#8203;(QFN12) | [CH32V005&#8203;E6R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005E6R6)&#8203;(QSOP24) | [CH32V005&#8203;F6P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6P6)&#8203;(TSSOP20) | [CH32V005&#8203;F6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6U6)&#8203;(QFN20) |
|---|---|---|---|---|
| **Flash** | 32K | 32K | 32K | 32K |
| **SRAM** | 6K | 6K | 6K | 6K |
| **GPIO** | 11 | 22 | 18 | 18 |
| **Temperature** | -40..85C | -40..85C | -40..85C | -40..85C |
| ADTM | 1 | 1 | 1 | 1 |
| GPTM | 1 | 1 | 1 | 1 |
| Watchdog | 2 | 2 | 2 | 2 |
| ADC | 4+2 | 8+2 | 8+2 | 8+2 |
| OPA | 1 | 1 | 1 | 1 |
| Serial port | 2 | 2 | 2 | 2 |
| I2C | 1 | 1 | 1 | 1 |
| SPI | - | 1 | 1 | 1 |

</details>

### CH32V006 product comparison

CH32V006F8U6, CH32V006K8U6 are not in the datasheet's comparison table; their columns are copied from the part that differs only in the temperature-grade digit (`rule:pn-temp-grade-sibling`, see `catalog/README.md`).

Only the 10 rows that differ between these 9 products; the other 5 are the same for all of them.

| | [CH32V006&#8203;D8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006D8U7)&#8203;(QFN12) | [CH32V006&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R6)&#8203;(QSOP24) | [CH32V006&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R7)&#8203;(QSOP24) | [CH32V006&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F4U6)&#8203;(QFN20) | [CH32V006&#8203;F8P7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8P7)&#8203;(TSSOP20) | [CH32V006&#8203;F8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U6)&#8203;(QFN20) | [CH32V006&#8203;F8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U7)&#8203;(QFN20) | [CH32V006&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U6)&#8203;(QFN32) | [CH32V006&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U7)&#8203;(QFN32) |
|---|---|---|---|---|---|---|---|---|---|
| **Flash** | 62K | 62K | 62K | 16K | 62K | 62K | 62K | 62K | 62K |
| **SRAM** | 8K | 8K | 8K | 4K | 8K | 8K | 8K | 8K | 8K |
| **GPIO** | 11 | 22 | 22 | 18 | 18 | 18 | 18 | 31 | 31 |
| **Temperature** | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C |
| ADC | 4+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 |
| Capacitive touchkey | 4 | 8 | 8 | 8 | 8 | 8 | 8 | 8 | 8 |
| OPA | 1 | 1 | 1 | - | 1 | 1 | 1 | 1 | 1 |
| Serial port | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 |
| OPA polling | 3 | 3 | 3 | - | 3 | 3 | 3 | 3 | 3 |
| SPI | - | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

<details><summary>All 15 rows</summary>

| | [CH32V006&#8203;D8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006D8U7)&#8203;(QFN12) | [CH32V006&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R6)&#8203;(QSOP24) | [CH32V006&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R7)&#8203;(QSOP24) | [CH32V006&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F4U6)&#8203;(QFN20) | [CH32V006&#8203;F8P7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8P7)&#8203;(TSSOP20) | [CH32V006&#8203;F8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U6)&#8203;(QFN20) | [CH32V006&#8203;F8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U7)&#8203;(QFN20) | [CH32V006&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U6)&#8203;(QFN32) | [CH32V006&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U7)&#8203;(QFN32) |
|---|---|---|---|---|---|---|---|---|---|
| **Flash** | 62K | 62K | 62K | 16K | 62K | 62K | 62K | 62K | 62K |
| **SRAM** | 8K | 8K | 8K | 4K | 8K | 8K | 8K | 8K | 8K |
| **GPIO** | 11 | 22 | 22 | 18 | 18 | 18 | 18 | 31 | 31 |
| **Temperature** | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C | -40..85C | -40..105C |
| ADTM | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| GPTM | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Streamlined timer | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Watchdog | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| ADC | 4+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 | 8+2 |
| Capacitive touchkey | 4 | 8 | 8 | 8 | 8 | 8 | 8 | 8 | 8 |
| OPA | 1 | 1 | 1 | - | 1 | 1 | 1 | 1 | 1 |
| Serial port | 2 | 2 | 2 | 1 | 2 | 2 | 2 | 2 | 2 |
| OPA polling | 3 | 3 | 3 | - | 3 | 3 | 3 | 3 | 3 |
| I2C | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| SPI | - | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

</details>

### CH32V007 product comparison

Only the 2 rows that differ between these 4 products; the other 15 are the same for all of them.

| | [CH32V007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R6)&#8203;(QSOP24) | [CH32V007&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R7)&#8203;(QSOP24) | [CH32V007&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U6)&#8203;(QFN32) | [CH32V007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U7)&#8203;(QFN32) |
|---|---|---|---|---|
| **GPIO** | 22 | 22 | 31 | 31 |
| **Temperature** | -40..85C | -40..105C | -40..85C | -40..105C |

<details><summary>All 17 rows</summary>

| | [CH32V007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R6)&#8203;(QSOP24) | [CH32V007&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R7)&#8203;(QSOP24) | [CH32V007&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U6)&#8203;(QFN32) | [CH32V007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U7)&#8203;(QFN32) |
|---|---|---|---|---|
| **Flash** | 62K | 62K | 62K | 62K |
| **SRAM** | 8K | 8K | 8K | 8K |
| **GPIO** | 22 | 22 | 31 | 31 |
| **Temperature** | -40..85C | -40..105C | -40..85C | -40..105C |
| ADTM | 1 | 1 | 1 | 1 |
| GPTM | 1 | 1 | 1 | 1 |
| Streamlined timer | 1 | 1 | 1 | 1 |
| Watchdog | 2 | 2 | 2 | 2 |
| ADC | 8+2 | 8+2 | 8+2 | 8+2 |
| Touch-key button | 8 | 8 | 8 | 8 |
| OPA | 1 | 1 | 1 | 1 |
| OPA Polling | 3 | 3 | 3 | 3 |
| CMP | 2 | 2 | 2 | 2 |
| Serial port | 2 | 2 | 2 | 2 |
| I2C | 1 | 1 | 1 | 1 |
| SPI | 1 | 1 | 1 | 1 |
| BOOT+Code area | 65K | 65K | 65K | 65K |

</details>

## Block diagrams

### CH32M007

<img src="image/system_CH32M007.jpg" alt="CH32M007 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32M007.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32M007.png" alt="CH32M007 internal block diagram" />

</details>

### CH32V002

<img src="image/system_CH32V002.png" alt="CH32V002 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32V002.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32V002.png" alt="CH32V002 internal block diagram" />

</details>

### CH32V004

<img src="image/system_CH32V004.png" alt="CH32V004 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32V004.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32V004.png" alt="CH32V004 internal block diagram" />

</details>

### CH32V005

<img src="image/system_CH32V005.png" alt="CH32V005 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32V005.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32V005.png" alt="CH32V005 internal block diagram" />

</details>

### CH32V006

<img src="image/system_CH32V006.jpg" alt="CH32V006 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32V006.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32V006.png" alt="CH32V006 internal block diagram" />

</details>

### CH32V007

<img src="image/system_CH32V007.jpg" alt="CH32V007 system block diagram" />

System block diagram from the [WCH product page](https://www.wch-ic.com/products/CH32V007.html).

<details><summary>Internal block diagram (datasheet)</summary>

<img src="image/architecture_CH32V007.png" alt="CH32V007 internal block diagram" />

</details>

## Documents

| Document | Kind | English | 中文 |
|---|---|---|---|
| CH32V002DS0.PDF | datasheet | [page](https://www.wch-ic.com/downloads/CH32V002DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF) v1.7 | [page](https://www.wch.cn/downloads/CH32V002DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF) v1.7 |
| CH32V004DS0.PDF | datasheet | [page](https://www.wch-ic.com/downloads/CH32V004DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V004DS0.PDF) v1.9 | [page](https://www.wch.cn/downloads/CH32V004DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V004DS0.PDF) v1.9 |
| CH32V006DS0.PDF | datasheet | [page](https://www.wch-ic.com/downloads/CH32V006DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V006DS0.PDF) v2.0 | [page](https://www.wch.cn/downloads/CH32V006DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS0.PDF) v2.0 |
| CH32V006DS2.PDF | datasheet | - | [page](https://www.wch.cn/downloads/CH32V006DS2_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS2.PDF) v1.1 |
| CH32V007DS0.PDF | datasheet | [page](https://www.wch-ic.com/downloads/CH32V007DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF) v1.8 | [page](https://www.wch.cn/downloads/CH32V007DS0_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF) v1.9 |
| CH32V00XRM.PDF | reference-manual | [page](https://www.wch-ic.com/downloads/CH32V00XRM_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V00XRM.PDF) v1.6 | [page](https://www.wch.cn/downloads/CH32V00XRM_PDF.html) [mirror](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V00XRM.PDF) v1.6 |
| CH32V006EVT.ZIP | evt | - | [page](https://www.wch.cn/downloads/CH32V006EVT_ZIP.html) [mirror](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT) v1.72 |

### Evaluation boards

- board-manual:en: [CH32V00X Evaluation Board Reference.pdf](https://ch32-riscv-ug.github.io/CH32V006/EVT/PUB/CH32V00X%20Evaluation%20Board%20Reference.pdf)
- board-manual:zh: [CH32V00X评估板说明书.pdf](https://ch32-riscv-ug.github.io/CH32V006/EVT/PUB/CH32V00X%E8%AF%84%E4%BC%B0%E6%9D%BF%E8%AF%B4%E6%98%8E%E4%B9%A6.pdf)
- schematic-pdf: [CH32V00XSCH.pdf](https://ch32-riscv-ug.github.io/CH32V006/EVT/PUB/CH32V00XSCH.pdf)

11 board schematics under `EVT/PUB/SCHPCB/`: `CH32V002A4M-R0`, `CH32V002D4U-R0`, `CH32V002F4P-R0`, `CH32V002F4U-R0`, `CH32V002J4M-R0`, `CH32V005D6U-R0`, `CH32V005F6P-R0`, `CH32V005F6U-R0`, `CH32V006K8U-R0`, `CH32V007E8R-R0`, `CH32V007K8U-R0`

## Packages & pinout drawings

Pinout drawings are in the datasheet (chapter *Pinouts*); each link opens at the page that carries the drawing:

| Package | Products | Datasheet | Outline |
|---|---|---|---|
| QSOP24 | CH32M007E8R6 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF#page=20) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF#page=16) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QSOP24.png) |
| QFN26C3 | CH32M007E8U7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF#page=20) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF#page=16) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN26C3.png) |
| QSOP28 | CH32M007G8R6, CH32M007G8R7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF#page=19) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF#page=15) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QSOP28.png) |
| QFN32 | CH32M007K8U7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V007DS0.PDF#page=19) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V007DS0.PDF#page=15) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN32.png) |
| SOP16 | CH32V002A4M6 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF#page=14) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF#page=11) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_SOP16.png) |
| QFN12 | CH32V002D4U6, CH32V005D6U6, CH32V006D8U7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF#page=14) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF#page=11) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN12.png) |
| TSSOP20 | CH32V002F4P6, CH32V004F6P1, CH32V005F6P6, CH32V006F8P7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF#page=13) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF#page=10) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_TSSOP20.png) |
| QFN20 | CH32V002F4U6, CH32V005F6U6, CH32V006F4U6, CH32V006F8U6, CH32V006F8U7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF#page=13) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF#page=10) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN20.png) |
| SOP8 | CH32V002J4M6 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V002DS0.PDF#page=14) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V002DS0.PDF#page=11) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_SOP8.png) |
| QFN20L | CH32V004F6U1 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V004DS0.PDF#page=13) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V004DS0.PDF#page=10) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN20L.png) |
| QSOP24 | CH32V005E6R6, CH32V006E8R6, CH32V006E8R7, CH32V007E8R6, CH32V007E8R7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V006DS0.PDF#page=17) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS0.PDF#page=13) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QSOP24.png) |
| QFN32 | CH32V006K8U6, CH32V006K8U7, CH32V007K8U6, CH32V007K8U7 | [en](https://ch32-riscv-ug.github.io/CH32V006/datasheet_en/CH32V006DS0.PDF#page=14) / [zh](https://ch32-riscv-ug.github.io/CH32V006/datasheet_zh/CH32V006DS0.PDF#page=10) | [drawing](https://raw.githubusercontent.com/ch32-riscv-ug/WCH-common/main/image/package_QFN32.png) |

## Pin maps & alternate functions

> [!NOTE]
> These are the **pin-table superset**: the datasheet prints one pad table for every product that shares a pinout, so a pad row does not mean this part has the peripheral. Use the product comparison table above for what a given part number contains.

### CH32M007 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007&features=USB)

<details><summary><b>CH32M007 pin map</b> (34 pads x 5 products)</summary>

| Pin name | Type | [CH32M007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8R6)&#8203;(QSOP24) | [CH32M007&#8203;E8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007E8U7)&#8203;(QFN26C3) | [CH32M007&#8203;G8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R6)&#8203;(QSOP28) | [CH32M007&#8203;G8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007G8R7)&#8203;(QSOP28) | [CH32M007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32M007K8U7)&#8203;(QFN32) | Notes |
|---|---|---|---|---|---|---|---|
| PA1 | I/O/A | 24 | 26 | 24 | 24 | 26 |  |
| PA4 | I/O/A | 8 | 11 | 28 | 28 | 4 |  |
| PA5 | I/O/A | 9 | 12 | - | - | 5 |  |
| PB3 | I/O/A | 19 | 22 | 22 | 22 | 21 | SWCLK, UART RX (USART2) |
| PC0 | I/O/A | - | 23 | - | - | 23 |  |
| PC1 | I/O | 20 | 24 | - | - | 24 |  |
| PC2 | I/O/A | 21 | 25 | 23 | 23 | 25 |  |
| PC4 | I/O/A | 22 | 1 | 26 | 26 | 29 |  |
| PC5 | I/O/A | 23 | 2 | 27 | 27 | 27 |  |
| PC7 | I/O | - | - | - | - | 28 |  |
| PD1 | I/O/A | 1 | 5 | 23 | 23 | 22 | SWDIO |
| PD2 | I/O/A | 2 | 4 | 2 | 2 | 30 |  |
| PD3 | I/O/A | 3 | 6 | 3 | 3 | 31 |  |
| PD4 | I/O/A | 4 | 7 | 4 | 4 | 32 |  |
| PD5 | I/O/A | 5 | 8 | 5 | 5 | 1 | UART TX (USART1) |
| PD6 | I/O/A | 6 | 9 | 6 | 6 | 2 | UART RX (USART1) |
| PD7 | I/O/A | 7 | 10 | 1 | 1 | 3 |  |
| HO1 (PA3) | O | 13 | 16 | 15 | 15 | 14 |  |
| HO2 (PB0) | O | 15 | 18 | 18 | 18 | 17 |  |
| HO3 (PB1) | O | 17 | 20 | 21 | 21 | 20 |  |
| LO1 (PA0) | O | 14 | 17 | 10 | 10 | 9 |  |
| LO2 (PA2) | O | 16 | 19 | 11 | 11 | 10 |  |
| LO3 (PD0) | O | 18 | 21 | 12 | 12 | 11 |  |
| VB1 | P | - | - | 14 | 14 | 13 |  |
| VB2 | P | - | - | 17 | 17 | 16 |  |
| VB3 | P | - | - | 20 | 20 | 19 |  |
| VCC12V | P | - | - | 9 | 9 | 8 |  |
| VDD | P | 10 | 13 | 7 | 7 | 6 |  |
| VHREG | P | - | 14 | - | - | - |  |
| VHV | P | 12 | 15 | 8 | 8 | 7 |  |
| VS1 | P | - | - | 13 | 13 | 12 |  |
| VS2 | P | - | - | 16 | 16 | 15 |  |
| VS3 | P | - | - | 19 | 19 | 18 |  |
| VSS | P | 11 | 3/EP | 25 | 25 | EP |  |

</details>

<details><summary><b>CH32M007 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA1 | ADC_IN1, OPA_N0, TIM1_CH2 | XI | TIM1_CH2 | USART2_RTS | USART2_RTS | USART2_RTS | SPI_SCK, TIM2_CH2, USART2_RTS | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA4 | OPA_N2, USART2_CTS | - | USART2_TX | - | - | - | USART2_CTS | - | - | - | - |
| PA5 | OPA_OUT1, USART2_RTS | - | USART2_RX | - | - | USART1_RTS | USART1_RTS | USART2_RX | - | - | - |
| PB3 | CMP1_P1, SWCLK, USART2_RX | - | USART2_RTS | SPI_MISO, TIM2_CH2 | - | I2C_SCL, TIM1_BKIN, USART1_RX | TIM1_BKIN, USART1_TX | USART2_RTS | - | - | - |
| PC0 | CMP1_OUT0, TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | CMP1_N0, I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | I2C_SDA, SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | USART2_TX | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | CMP1_P0, RST, SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD1 | ADC_IETR, OPA_P3, SWDIO, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX, USART2_RX | - | - | - | - |
| PD2 | ADC_IN3, CMP1_P2, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N, USART2_TX | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, OPA_P2, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | USART2_RX | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, OPA_OUT0, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, CMP1_N1, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | OPA_P1, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

### CH32V002 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002&features=USB)

<details><summary><b>CH32V002 pin map</b> (20 pads x 5 products)</summary>

| Pin name | Type | [CH32V002&#8203;A4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002A4M6)&#8203;(SOP16) | [CH32V002&#8203;D4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002D4U6)&#8203;(QFN12) | [CH32V002&#8203;F4P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4P6)&#8203;(TSSOP20) | [CH32V002&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002F4U6)&#8203;(QFN20) | [CH32V002&#8203;J4M6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V002J4M6)&#8203;(SOP8) | Notes |
|---|---|---|---|---|---|---|---|
| PA1 | I/O/A | 12 | 1 | 5 | 2 | 1 |  |
| PA2 | I/O/A | 13 | 2 | 6 | 3 | 3 |  |
| PC0 | I/O | 16 | 5 | 10 | 7 | - |  |
| PC1 | I/O | 1 | - | 11 | 8 | 5 |  |
| PC2 | I/O | 2 | - | 12 | 9 | 6 |  |
| PC3 | I/O | 3 | 6 | 13 | 10 | - |  |
| PC4 | I/O | 4 | 7 | 14 | 11 | 7 |  |
| PC5 | I/O | - | - | 15 | 12 | - |  |
| PC6 | I/O | 5 | 8 | 16 | 13 | - |  |
| PC7 | I/O | 6 | 9 | 17 | 14 | - |  |
| PD0 | I/O | - | 3 | 8 | 5 | - |  |
| PD1 | I/O/A | 7 | 10 | 18 | 15 | 8 | SWDIO |
| PD2 | I/O/A | - | - | 19 | 16 | - |  |
| PD3 | I/O/A | - | - | 20 | 17 | - |  |
| PD4 | I/O/A | 8 | 11 | 1 | 18 | 8 |  |
| PD5 | I/O/A | 9 | - | 2 | 19 | 8 | UART TX (USART1) |
| PD6 | I/O/A | 10 | - | 3 | 20 | 1 | UART RX (USART1) |
| PD7 | I/O | 11 | 12 | 4 | 1 | - |  |
| VDD | P | 15 | 4 | 9 | 6 | 4 |  |
| VSS | P | 14 | EP | 7 | 4/EP | 2 |  |

</details>

<details><summary><b>CH32V002 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA1 | ADC_IN1, TIM1_CH2 | XI | TIM1_CH2 | - | - | - | SPI_SCK, TIM2_CH2 | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA2 | ADC_IN0, TIM1_CH2N | X0 | ADC_IETR, TIM1_CH2N | - | - | TIM1_CH2N | SPI_MOSI, TIM1_CH2N, TIM2_CH3 | TIM1_CH2N, TIM2_CH3 | TIM2_CH3 | - | TIM1_CH3 |
| PC0 | TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | TIM2_CH2, USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC3 | TIM1_CH3 | - | TIM1_CH3 | TIM1_CH1N, USART1_CTS | TIM1_CH1N | TIM2_CH3 | TIM1_CH3 | - | - | - | - |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | - | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC6 | SPI_MOSI | - | SPI_MOSI, USART1_CTS | I2C_SDA, TIM1_CH1 | TIM1_CH3N, USART1_CTS | - | - | USART1_RX | TIM1_CH3 | TIM1_CH3 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD0 | TIM1_CH1N | - | I2C_SDA, TIM1_CH1N | USART1_TX | - | TIM1_CH3N | TIM1_CH3N | TIM1_CH3N | - | - | - |
| PD1 | ADC_IETR, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX | - | - | - | - |
| PD2 | ADC_IN3, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | - | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | RST, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

### CH32V004 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004&features=USB)

<details><summary><b>CH32V004 pin map</b> (21 pads x 2 products)</summary>

| Pin name | Type | [CH32V004&#8203;F6P1](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004F6P1)&#8203;(TSSOP20) | [CH32V004&#8203;F6U1](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V004F6U1)&#8203;(QFN20L) | Notes |
|---|---|---|---|---|
| PA1 | I/O/A | 5 | 2 |  |
| PA2 | I/O/A | 6 | 3 |  |
| PA4 | I/O | 4 | 1 |  |
| PC0 | I/O | 10 | 7 |  |
| PC1 | I/O | 11 | 8 |  |
| PC2 | I/O | 12 | 9 |  |
| PC3 | I/O | 13 | 10 |  |
| PC4 | I/O | 14 | 11 |  |
| PC5 | I/O | 15 | 12 |  |
| PC6 | I/O | 16 | 13 |  |
| PC7 | I/O | 17 | 14 |  |
| PD0 | I/O | 8 | 5 |  |
| PD1 | I/O/A | 18 | 15 | SWDIO |
| PD2 | I/O/A | 19 | 16 |  |
| PD3 | I/O/A | 20 | 17 |  |
| PD4 | I/O/A | 1 | 18 |  |
| PD5 | I/O/A | 2 | 19 | UART TX (USART1) |
| PD6 | I/O/A | 3 | 20 | UART RX (USART1) |
| PD7 | I/O | 4 | 1 |  |
| VDD | P | 9 | 6 |  |
| VSS | P | 7 | 4/EP |  |

</details>

<details><summary><b>CH32V004 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA1 | ADC_IN1, TIM1_CH2 | XI | TIM1_CH2 | - | - | - | SPI_SCK, TIM2_CH2 | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA2 | ADC_IN0, TIM1_CH2N | X0 | ADC_IETR, TIM1_CH2N | - | - | TIM1_CH2N | SPI_MOSI, TIM1_CH2N, TIM2_CH3 | TIM1_CH2N, TIM2_CH3 | TIM2_CH3 | - | TIM1_CH3 |
| PC0 | TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | TIM2_CH2, USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC3 | TIM1_CH3 | - | TIM1_CH3 | TIM1_CH1N, USART1_CTS | TIM1_CH1N | TIM2_CH3 | TIM1_CH3 | - | - | - | - |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | - | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC6 | SPI_MOSI | - | SPI_MOSI, USART1_CTS | I2C_SDA, TIM1_CH1 | TIM1_CH3N, USART1_CTS | - | - | USART1_RX | TIM1_CH3 | TIM1_CH3 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD0 | TIM1_CH1N | - | I2C_SDA, TIM1_CH1N | USART1_TX | - | TIM1_CH3N | TIM1_CH3N | TIM1_CH3N | - | - | - |
| PD1 | ADC_IETR, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX | - | - | - | - |
| PD2 | ADC_IN3, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | - | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | RST, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

### CH32V005 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005&features=USB)

<details><summary><b>CH32V005 pin map</b> (28 pads x 4 products)</summary>

| Pin name | Type | [CH32V005&#8203;D6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005D6U6)&#8203;(QFN12) | [CH32V005&#8203;E6R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005E6R6)&#8203;(QSOP24) | [CH32V005&#8203;F6P6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6P6)&#8203;(TSSOP20) | [CH32V005&#8203;F6U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V005F6U6)&#8203;(QFN20) | Notes |
|---|---|---|---|---|---|---|
| PA0 | I/O | - | 18 | - | - |  |
| PA1 | I/O/A | 1 | 17 | 5 | 2 |  |
| PA2 | I/O/A | 2 | 19 | 6 | 3 |  |
| PA3 | I/O | - | 21 | - | - |  |
| PA4 | I/O/A | 12 | 15 | 4 | 1 |  |
| PA5 | I/O/A | - | 16 | - | - |  |
| PA6 | I/O | - | 17 | - | - |  |
| PB0 | I/O | - | 22 | - | - |  |
| PB1 | I/O | - | 23 | - | - |  |
| PB3 | I/O | - | 24 | - | - |  |
| PC0 | I/O | 5 | 2 | 10 | 7 |  |
| PC1 | I/O | - | 3 | 11 | 8 |  |
| PC2 | I/O/A | - | 4 | 12 | 9 |  |
| PC3 | I/O | 6 | - | 13 | 10 |  |
| PC4 | I/O/A | 7 | 8 | 14 | 11 |  |
| PC5 | I/O | - | 7 | 15 | 12 |  |
| PC6 | I/O | 8 | - | 16 | 13 |  |
| PC7 | I/O | 9 | - | 17 | 14 |  |
| PD0 | I/O/A | 3 | 20 | 8 | 5 |  |
| PD1 | I/O/A | 10 | 1 | 18 | 15 | SWDIO |
| PD2 | I/O/A | - | 9 | 19 | 16 |  |
| PD3 | I/O/A | - | 10 | 20 | 17 |  |
| PD4 | I/O/A | 11 | 11 | 1 | 18 |  |
| PD5 | I/O/A | - | 12 | 2 | 19 |  |
| PD6 | I/O/A | - | 13 | 3 | 20 |  |
| PD7 | I/O/A | 12 | 14 | 4 | 1 |  |
| VDD | P | 4 | 6 | 9 | 6 |  |
| VSS | P | EP | 5 | 7 | 4/EP |  |

</details>

<details><summary><b>CH32V005 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA0 | - | - | - | USART2_CTS | USART2_CTS | TIM1_CH1N | TIM1_CH1N, TIM2_CH1_ETR | TIM1_CH1N | - | USART1_TX | TIM1_CH1, USART1_TX |
| PA1 | ADC_IN1, OPA_N0, TIM1_CH2 | XI | TIM1_CH2 | USART2_RTS | USART2_RTS | USART2_RTS | SPI_SCK, TIM2_CH2, USART2_RTS | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA2 | ADC_IN0, OPA_P0, TIM1_CH2N | XO | ADC_IETR, TIM1_CH2N | USART2_TX | - | TIM1_CH2N | SPI_MOSI, TIM1_CH2N, TIM2_CH3 | TIM1_CH2N, TIM2_CH3 | TIM2_CH3 | - | TIM1_CH3 |
| PA3 | - | - | - | USART2_RX | - | TIM1_CH1 | TIM1_CH1, TIM2_CH4 | TIM1_CH1, TIM2_CH4 | TIM2_CH4 | TIM1_CH1N | TIM1_CH4 |
| PA4 | OPA_N2, USART2_CTS | - | USART2_TX | - | - | - | USART2_CTS | - | - | - | - |
| PA5 | OPA_OUT1, USART2_RTS | - | USART2_RX | - | - | USART1_RTS | USART1_RTS | USART2_RX | - | - | - |
| PA6 | - | - | - | - | - | - | - | USART2_TX | - | - | - |
| PB0 | - | - | - | - | SPI_NSS | TIM1_CH2, USART2_TX | TIM1_CH2 | TIM1_CH2 | - | TIM1_CH2N | - |
| PB1 | - | - | - | - | SPI_SCK | TIM1_CH3, USART2_RX | - | TIM1_CH3, TIM2_CH1_ETR | - | TIM1_CH3N | - |
| PB3 | SWCLK, USART2_RX | - | USART2_RTS | SPI_MISO | - | I2C_SCL, TIM1_BKIN, USART1_RX | TIM1_BKIN, USART1_TX | USART2_RTS | - | - | - |
| PC0 | TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | TIM2_CH2, USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC3 | TIM1_CH3 | - | TIM1_CH3 | TIM1_CH1N, USART1_CTS | TIM1_CH1N | TIM2_CH3 | TIM1_CH3 | - | - | - | - |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | USART2_TX | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | RST, SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC6 | SPI_MOSI | - | SPI_MOSI, USART1_CTS | I2C_SDA, TIM1_CH1 | TIM1_CH3N, USART1_CTS | - | - | USART1_RX | TIM1_CH3 | TIM1_CH3 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD0 | OPA_N1, TIM1_CH1N | - | I2C_SDA, TIM1_CH1N | USART1_TX | - | TIM1_CH3N | TIM1_CH3N | TIM1_CH3N | - | - | - |
| PD1 | ADC_IETR, OPA_P3, SWDIO, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX, USART2_RX | - | - | - | - |
| PD2 | ADC_IN3, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N, USART2_TX | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, OPA_P2, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | USART2_RX | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, OPA_OUT0, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | OPA_P1, RST, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

### CH32V006 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006&features=USB)

<details><summary><b>CH32V006 pin map</b> (33 pads x 9 products)</summary>

| Pin name | Type | [CH32V006&#8203;D8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006D8U7)&#8203;(QFN12) | [CH32V006&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R6)&#8203;(QSOP24) | [CH32V006&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006E8R7)&#8203;(QSOP24) | [CH32V006&#8203;F4U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F4U6)&#8203;(QFN20) | [CH32V006&#8203;F8P7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8P7)&#8203;(TSSOP20) | [CH32V006&#8203;F8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U6)&#8203;(QFN20) | [CH32V006&#8203;F8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006F8U7)&#8203;(QFN20) | [CH32V006&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U6)&#8203;(QFN32) | [CH32V006&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V006K8U7)&#8203;(QFN32) | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA0 | I/O | - | 18 | 18 | - | - | - | - | 5 | 5 |  |
| PA1 | I/O/A | 1 | 17 | 17 | 2 | 5 | 2 | 2 | 6 | 6 |  |
| PA2 | I/O/A | 2 | 19 | 19 | 3 | 6 | 3 | 3 | 7 | 7 |  |
| PA3 | I/O | - | 21 | 21 | - | - | - | - | 9 | 9 |  |
| PA4 | I/O/A | 12 | 15 | 15 | - | 4 | 1 | 1 | 32 | 32 |  |
| PA5 | I/O/A | - | 16 | 16 | - | - | - | - | 2 | 2 |  |
| PA6 | I/O | - | 17 | 17 | - | - | - | - | 3 | 3 |  |
| PA7 | I/O | - | - | - | - | - | - | - | 4 | 4 |  |
| PB0 | I/O | - | 22 | 22 | - | - | - | - | 10 | 10 |  |
| PB1 | I/O | - | 23 | 23 | - | - | - | - | 11 | 11 |  |
| PB2 | I/O | - | - | - | - | - | - | - | 12 | 12 |  |
| PB3 | I/O | - | 24 | 24 | - | - | - | - | 1 | 1 |  |
| PB4 | I/O | - | - | - | - | - | - | - | 22 | 22 |  |
| PB5 | I/O | - | - | - | - | - | - | - | 29 | 29 |  |
| PB6 | I/O | - | - | - | - | - | - | - | 30 | 30 |  |
| PC0 | I/O | 5 | 2 | 2 | 7 | 10 | 7 | 7 | 13 | 13 |  |
| PC1 | I/O | - | 3 | 3 | 8 | 11 | 8 | 8 | 14 | 14 |  |
| PC2 | I/O/A | - | 4 | 4 | 9 | 12 | 9 | 9 | 15 | 15 |  |
| PC3 | I/O | 6 | - | - | 10 | 13 | 10 | 10 | 16 | 16 |  |
| PC4 | I/O/A | 7 | 8 | 8 | 11 | 14 | 11 | 11 | 18 | 18 |  |
| PC5 | I/O | - | 7 | 7 | 12 | 15 | 12 | 12 | 19 | 19 |  |
| PC6 | I/O | 8 | - | - | 13 | 16 | 13 | 13 | 20 | 20 |  |
| PC7 | I/O | 9 | - | - | 14 | 17 | 14 | 14 | 21 | 21 |  |
| PD0 | I/O/A | 3 | 20 | 20 | 5 | 8 | 5 | 5 | 8 | 8 |  |
| PD1 | I/O/A | 10 | 1 | 1 | 15 | 18 | 15 | 15 | 23 | 23 | SWDIO |
| PD2 | I/O/A | - | 9 | 9 | 16 | 19 | 16 | 16 | 24 | 24 |  |
| PD3 | I/O/A | - | 10 | 10 | 17 | 20 | 17 | 17 | 25 | 25 |  |
| PD4 | I/O/A | 11 | 11 | 11 | 18 | 1 | 18 | 18 | 26 | 26 |  |
| PD5 | I/O/A | - | 12 | 12 | 19 | 2 | 19 | 19 | 27 | 27 |  |
| PD6 | I/O/A | - | 13 | 13 | 20 | 3 | 20 | 20 | 28 | 28 |  |
| PD7 | I/O/A | 12 | 14 | 14 | 1 | 4 | 1 | 1 | 31 | 31 |  |
| VDD | P | 4 | 6 | 6 | 6 | 9 | 6 | 6 | 17 | 17 |  |
| VSS | P | EP | 5 | 5 | 4/EP | 7 | 4/EP | 4/EP | EP | EP |  |

</details>

<details><summary><b>CH32V006 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA0 | - | - | - | USART2_CTS | USART2_CTS | TIM1_CH1N | TIM1_CH1N, TIM2_CH1_ETR | TIM1_CH1N | - | USART1_TX | TIM1_CH1, USART1_TX |
| PA1 | ADC_IN1, OPA_N0, TIM1_CH2 | XI | TIM1_CH2 | USART2_RTS | USART2_RTS | USART2_RTS | SPI_SCK, TIM2_CH2, USART2_RTS | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA2 | ADC_IN0, OPA_P0, TIM1_CH2N | X0, XO | ADC_IETR, TIM1_CH2N | USART2_TX | - | TIM1_CH2N | SPI_MOSI, TIM1_CH2N, TIM2_CH3 | TIM1_CH2N, TIM2_CH3 | TIM2_CH3 | - | TIM1_CH3 |
| PA3 | - | - | - | USART2_RX | - | TIM1_CH1 | TIM1_CH1, TIM2_CH4 | TIM1_CH1, TIM2_CH4 | TIM2_CH4 | TIM1_CH1N | TIM1_CH4 |
| PA4 | OPA_N2, USART2_CTS | - | USART2_TX | - | - | - | USART2_CTS | - | - | - | - |
| PA5 | OPA_OUT1, USART2_RTS | - | USART2_RX | - | - | USART1_RTS | USART1_RTS | USART2_RX | - | - | - |
| PA6 | - | - | - | - | - | - | - | USART2_TX | - | - | - |
| PA7 | RST, USART2_TX | - | USART2_CTS | - | - | - | - | TIM1_BKIN, USART2_CTS | - | - | - |
| PB0 | - | - | - | - | SPI_NSS | TIM1_CH2, USART2_TX | TIM1_CH2 | TIM1_CH2 | - | TIM1_CH2N | - |
| PB1 | - | - | - | - | SPI_SCK | TIM1_CH3, USART2_RX | - | TIM1_CH3, TIM2_CH1_ETR | - | TIM1_CH3N | - |
| PB2 | - | - | - | - | SPI_MISO | - | - | TIM1_CH4 | TIM1_BKIN | TIM1_BKIN | TIM1_BKIN |
| PB3 | SWCLK, USART2_RX | - | USART2_RTS | SPI_MISO | - | I2C_SCL, TIM1_BKIN, USART1_RX | TIM1_BKIN, USART1_TX | USART2_RTS | - | - | - |
| PB4 | - | - | - | - | - | - | - | SPI_MOSI, USART1_RTS | TIM1_ETR, USART1_RTS | TIM1_ETR | TIM1_ETR |
| PB5 | - | - | - | - | I2C_SCL | - | SPI_MISO | SPI_SCK | USART1_TX | - | - |
| PB6 | - | - | - | - | I2C_SDA | TIM2_CH4, USART2_CTS | - | - | USART1_RX | - | - |
| PC0 | TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | TIM2_CH2, USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC3 | TIM1_CH3 | - | TIM1_CH3 | TIM1_CH1N, USART1_CTS | TIM1_CH1N | TIM2_CH3 | TIM1_CH3 | - | - | - | - |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | USART2_TX | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | RST, SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC6 | SPI_MOSI | - | SPI_MOSI, USART1_CTS | I2C_SDA, TIM1_CH1 | TIM1_CH3N, USART1_CTS | - | - | USART1_RX | TIM1_CH3 | TIM1_CH3 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD0 | OPA_N1, TIM1_CH1N | - | I2C_SDA, TIM1_CH1N | USART1_TX | - | TIM1_CH3N | TIM1_CH3N | TIM1_CH3N | - | - | - |
| PD1 | ADC_IETR, OPA_P3, SWDIO, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX, USART2_RX | - | - | - | - |
| PD2 | ADC_IN3, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N, USART2_TX | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, OPA_P2, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | USART2_RX | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, OPA_OUT0, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | OPA_P1, RST, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

### CH32V007 pin map

Pin functions (filterable): [ALL](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007) [ADC](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=ADC) [I2C](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=I2C) [SPI](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=SPI) [SYS](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=SYS) [TIM](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=TIM) [UART](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=UART) [USB](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007&features=USB)

<details><summary><b>CH32V007 pin map</b> (33 pads x 4 products)</summary>

| Pin name | Type | [CH32V007&#8203;E8R6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R6)&#8203;(QSOP24) | [CH32V007&#8203;E8R7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007E8R7)&#8203;(QSOP24) | [CH32V007&#8203;K8U6](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U6)&#8203;(QFN32) | [CH32V007&#8203;K8U7](https://ch32-riscv-ug.github.io/ch32-device-data/pins.html?chip=CH32V007K8U7)&#8203;(QFN32) | Notes |
|---|---|---|---|---|---|---|
| PA0 | I/O | 18 | 18 | 5 | 5 |  |
| PA1 | I/O/A | 17 | 17 | 6 | 6 |  |
| PA2 | I/O/A | 19 | 19 | 7 | 7 |  |
| PA3 | I/O | 21 | 21 | 9 | 9 |  |
| PA4 | I/O/A | 15 | 15 | 32 | 32 |  |
| PA5 | I/O/A | 16 | 16 | 2 | 2 |  |
| PA6 | I/O/A | 17 | 17 | 3 | 3 |  |
| PA7 | I/O | - | - | 4 | 4 |  |
| PB0 | I/O | 22 | 22 | 10 | 10 |  |
| PB1 | I/O | 23 | 23 | 11 | 11 |  |
| PB2 | I/O | - | - | 12 | 12 |  |
| PB3 | I/O/A | 24 | 24 | 1 | 1 | SWCLK, UART RX (USART2) |
| PB4 | I/O | - | - | 22 | 22 |  |
| PB5 | I/O | - | - | 29 | 29 |  |
| PB6 | I/O | - | - | 30 | 30 |  |
| PC0 | I/O/A | 2 | 2 | 13 | 13 |  |
| PC1 | I/O | 3 | 3 | 14 | 14 |  |
| PC2 | I/O/A | 4 | 4 | 15 | 15 |  |
| PC3 | I/O | - | - | 16 | 16 |  |
| PC4 | I/O/A | 8 | 8 | 18 | 18 |  |
| PC5 | I/O/A | 7 | 7 | 19 | 19 |  |
| PC6 | I/O | - | - | 20 | 20 |  |
| PC7 | I/O | - | - | 21 | 21 |  |
| PD0 | I/O/A | 20 | 20 | 8 | 8 |  |
| PD1 | I/O/A | 1 | 1 | 23 | 23 | SWDIO |
| PD2 | I/O/A | 9 | 9 | 24 | 24 |  |
| PD3 | I/O/A | 10 | 10 | 25 | 25 |  |
| PD4 | I/O/A | 11 | 11 | 26 | 26 |  |
| PD5 | I/O/A | 12 | 12 | 27 | 27 | UART TX (USART1) |
| PD6 | I/O/A | 13 | 13 | 28 | 28 | UART RX (USART1) |
| PD7 | I/O/A | 14 | 14 | 31 | 31 |  |
| VDD | P | 6 | 6 | 17 | 17 |  |
| VSS | P | 5 | 5 | EP | EP |  |

</details>

<details><summary><b>CH32V007 alternate functions</b></summary>

| Pad | default | (no route stated) | remap-1 | remap-2 | remap-3 | remap-4 | remap-5 | remap-6 | remap-7 | remap-8 | remap-9 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| PA0 | - | - | - | USART2_CTS | USART2_CTS | TIM1_CH1N | TIM1_CH1N, TIM2_CH1_ETR | TIM1_CH1N | - | USART1_TX | TIM1_CH1, USART1_TX |
| PA1 | ADC_IN1, OPA_N0, TIM1_CH2 | XI | TIM1_CH2 | USART2_RTS | USART2_RTS | USART2_RTS | SPI_SCK, TIM2_CH2, USART2_RTS | TIM2_CH2 | - | USART1_RX | TIM1_CH2 |
| PA2 | ADC_IN0, OPA_P0, TIM1_CH2N | XO | ADC_IETR, TIM1_CH2N | USART2_TX | - | TIM1_CH2N | SPI_MOSI, TIM1_CH2N, TIM2_CH3 | TIM1_CH2N, TIM2_CH3 | TIM2_CH3 | - | TIM1_CH3 |
| PA3 | - | - | - | USART2_RX | - | TIM1_CH1 | TIM1_CH1, TIM2_CH4 | TIM1_CH1, TIM2_CH4 | TIM2_CH4 | TIM1_CH1N | TIM1_CH4 |
| PA4 | OPA_N2, USART2_CTS | - | USART2_TX | - | - | - | USART2_CTS | - | - | - | - |
| PA5 | OPA_OUT1, USART2_RTS | - | USART2_RX | - | - | USART1_RTS | USART1_RTS | USART2_RX | - | - | - |
| PA6 | CMP1_N2 | - | - | - | - | - | - | USART2_TX | - | - | - |
| PA7 | USART2_TX | - | USART2_CTS | - | - | - | - | TIM1_BKIN, USART2_CTS | - | - | - |
| PB0 | - | - | - | - | SPI_NSS | TIM1_CH2, USART2_TX | TIM1_CH2 | TIM1_CH2 | - | TIM1_CH2N | - |
| PB1 | - | - | - | - | SPI_SCK | TIM1_CH3, USART2_RX | - | TIM1_CH3, TIM2_CH1_ETR | - | TIM1_CH3N | - |
| PB2 | - | - | - | - | SPI_MISO | - | - | TIM1_CH4 | TIM1_BKIN | TIM1_BKIN | TIM1_BKIN |
| PB3 | CMP1_P1, SWCLK, USART2_RX | - | USART2_RTS | SPI_MISO, TIM2_CH2 | - | I2C_SCL, TIM1_BKIN, USART1_RX | TIM1_BKIN, USART1_TX | USART2_RTS | - | - | - |
| PB4 | - | - | - | - | - | - | - | SPI_MOSI, USART1_RTS | TIM1_ETR, USART1_RTS | TIM1_ETR | TIM1_ETR |
| PB5 | - | - | - | - | I2C_SCL | - | SPI_MISO | SPI_SCK | USART1_TX | - | - |
| PB6 | - | - | - | - | I2C_SDA | TIM2_CH4, USART2_CTS | - | - | USART1_RX | - | - |
| PC0 | CMP1_OUT0, TIM2_CH3 | - | SPI_NSS, TIM2_CH3 | TIM1_CH3 | SPI_MOSI, USART1_TX | TIM2_CH1_ETR | - | - | TIM1_CH1N | - | TIM1_CH1N |
| PC1 | I2C_SDA, SPI_NSS | - | TIM2_CH1_ETR | TIM1_BKIN, TIM2_CH4 | TIM1_BKIN, TIM2_CH1_ETR, USART1_RX | TIM2_CH2 | SPI_NSS | - | TIM1_CH2N | - | TIM1_CH2N |
| PC2 | CMP1_N0, I2C_SCL, TIM1_BKIN, USART1_RTS | - | ADC_RETR, TIM1_BKIN | USART1_RTS | TIM1_ETR | - | - | - | TIM1_CH3N | - | TIM1_CH3N |
| PC3 | TIM1_CH3 | - | TIM1_CH3 | TIM1_CH1N, USART1_CTS | TIM1_CH1N | TIM2_CH3 | TIM1_CH3 | - | - | - | - |
| PC4 | ADC_IN2, MCO, TIM1_CH4 | - | TIM1_CH4 | I2C_SDA, SPI_NSS, TIM1_CH2N | TIM1_CH1 | - | USART2_TX | SPI_NSS | TIM1_CH1 | TIM1_CH1 | USART1_RX |
| PC5 | CMP1_P0, RST, SPI_SCK, TIM1_ETR | - | SPI_SCK | I2C_SCL, TIM1_ETR, TIM2_CH1_ETR | TIM1_CH3 | - | - | USART1_TX | TIM1_CH2 | TIM1_CH2 | - |
| PC6 | SPI_MOSI | - | SPI_MOSI, USART1_CTS | TIM1_CH1 | TIM1_CH3N, USART1_CTS | - | - | USART1_RX | TIM1_CH3 | TIM1_CH3 | - |
| PC7 | SPI_MISO | - | SPI_MISO, USART1_RTS | TIM1_CH2 | TIM1_CH2, TIM2_CH2, USART1_RTS | - | - | SPI_MISO, USART1_CTS | TIM1_CH4, USART1_CTS | TIM1_CH4 | - |
| PD0 | OPA_N1, TIM1_CH1N | - | I2C_SDA, TIM1_CH1N | USART1_TX | - | TIM1_CH3N | TIM1_CH3N | TIM1_CH3N | - | - | - |
| PD1 | ADC_IETR, OPA_P3, SWDIO, SWIO, TIM1_CH3N | - | I2C_SCL, TIM1_CH3N | TIM1_CH3N, USART1_RX | - | I2C_SDA, TIM1_CH4, USART1_TX | TIM1_CH4, USART1_RX, USART2_RX | - | - | - | - |
| PD2 | ADC_IN3, CMP1_P2, TIM1_CH1 | - | TIM1_CH1 | SPI_SCK, TIM2_CH3 | TIM1_CH2N, USART2_TX | - | - | - | - | USART1_CTS | - |
| PD3 | ADC_IN4, ADC_RETR, OPA_P2, TIM2_CH2, USART1_CTS | - | TIM2_CH2 | SPI_MOSI, TIM1_CH4 | USART2_RX | SPI_NSS | - | - | TIM2_CH1_ETR | USART1_RTS | - |
| PD4 | ADC_IN7, OPA_OUT0, TIM2_CH1_ETR | - | TIM1_ETR | - | TIM1_CH4 | SPI_SCK, TIM1_ETR | TIM1_ETR | TIM1_ETR | TIM2_CH2 | - | USART1_RTS |
| PD5 | ADC_IN5, CMP1_N1, USART1_TX | - | USART1_RX | - | TIM2_CH4 | SPI_MISO | - | - | - | - | USART1_CTS |
| PD6 | ADC_IN6, USART1_RX | - | USART1_TX | - | TIM2_CH3 | SPI_MOSI | - | - | - | - | - |
| PD7 | OPA_P1, TIM2_CH4 | - | TIM2_CH4 | - | - | USART1_CTS | USART1_CTS | - | - | - | - |

</details>

<details><summary><b>Remap selectors (AFIO)</b></summary>

| Series | Field | Register | Bits | Values | Reset |
|---|---|---|---|---|---|
| CH32M007 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32M007 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32M007 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32M007 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32M007 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32M007 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32M007 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32M007 | USART2_REMAP | PCFR1 | PCFR1:20;PCFR1:21;PCFR1:22 | 0;1;2;3;4;5;6 | 0 |
| CH32V002 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32V002 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32V002 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V002 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32V002 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32V002 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V002 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32V004 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32V004 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32V004 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V004 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32V004 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32V004 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V004 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32V005 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32V005 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32V005 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V005 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32V005 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32V005 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V005 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32V005 | USART2_REMAP | PCFR1 | PCFR1:20;PCFR1:21;PCFR1:22 | 0;1;2;3;4;5;6 | 0 |
| CH32V006 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32V006 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32V006 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V006 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32V006 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32V006 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V006 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32V006 | USART2_REMAP | PCFR1 | PCFR1:20;PCFR1:21;PCFR1:22 | 0;1;2;3;4;5;6 | 0 |
| CH32V007 | ADC_ETRGINJ_REMAP | PCFR1 | PCFR1:18 | 0;1 | 0 |
| CH32V007 | ADC_ETRGREG_REMAP | PCFR1 | PCFR1:19 | 0;1 | 0 |
| CH32V007 | I2C1_REMAP | PCFR1 | PCFR1:3;PCFR1:4;PCFR1:5 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V007 | SPI1_REMAP | PCFR1 | PCFR1:0;PCFR1:1;PCFR1:2 | 0;1;2;3;4;5;6 | 0 |
| CH32V007 | TIM1_REMAP | PCFR1 | PCFR1:10;PCFR1:11;PCFR1:12;PCFR1:13 | 0;1;2;3;4;5;6;7;8;9;12;13;14;15 | 0 |
| CH32V007 | TIM2_REMAP | PCFR1 | PCFR1:14;PCFR1:15;PCFR1:16 | 0;1;2;3;4;5;6;7 | 0 |
| CH32V007 | USART1_REMAP | PCFR1 | PCFR1:6;PCFR1:7;PCFR1:8;PCFR1:9 | 0;1;2;3;4;5;6;7;8;9 | 0 |
| CH32V007 | USART2_REMAP | PCFR1 | PCFR1:20;PCFR1:21;PCFR1:22 | 0;1;2;3;4;5;6 | 0 |

</details>

## Errata

- Only UNIID1 and UNIID2 (the low 64 bits) of the unique ID differ between chips; UNIID3 is not unique although the reference manual describes a 96-bit unique identifier. UNIID3 reads 0xFFFFFFFF on the measured V003, V006, X035 and L103 chips, and the same 0xE339E339 on a V203 and a V307. Use UNIID1|UNIID2 as the chip's unique value. *(applies: CH32L103, CH32V003, CH32V006, CH32V203, CH32V307, CH32X035)*

## EVT examples

78 routines in [EVT/EXAM](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM):

[ADC](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/ADC) 7 · [APPLICATION](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/APPLICATION) 5 · [DMA](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/DMA) 1 · [EXTI](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/EXTI) 1 · [FLASH](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/FLASH) 2 · [GPIO](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/GPIO) 1 · [GUI](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/GUI) 5 · [I2C](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/I2C) 6 · [IAP](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/IAP) 1 · [INT](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/INT) 2 · [IWDG](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/IWDG) 1 · [OPA](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/OPA) 6 · [PWR](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/PWR) 4 · [RCC](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/RCC) 2 · [SDI_Printf](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/SDI_Printf) 1 · [SPI](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/SPI) 5 · [SYSTICK](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/SYSTICK) 1 · [TIM](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/TIM) 13 · [TOUCHKEY](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/TOUCHKEY) 3 · [USART](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/USART) 8 · [USART_IAP](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/USART_IAP) 2 · [WWDG](https://github.com/ch32-riscv-ug/CH32V006/tree/main/EVT/EXAM/WWDG) 1

## Reference

### Address map

| Region | Base | Kind |
|---|---|---|
| PERIPH | `0x40000000` | bus |
| HBPERIPH | `0x40020000` | bus |
| FLASH | `0x00000000` | link-origin |
| RAM | `0x20000000` | link-origin |
| FLASH | `0x08000000` | memory |
| OB | `0x1ffff800` | memory |
| SRAM | `0x20000000` | memory |

`link-origin` is what the EVT linker scripts use; the `memory` row for FLASH is the address the device header states. Both windows are real -- CH32V307 answers at `0x08000000` and at `0x00000000`.

Peripheral base addresses are in [memory_map.csv](https://github.com/ch32-riscv-ug/ch32-device-data/blob/main/index/memory_map.csv); interrupt numbers in [interrupts.csv](https://github.com/ch32-riscv-ug/ch32-device-data/blob/main/index/interrupts.csv).

---
Data: [ch32-device-data](https://github.com/ch32-riscv-ug/ch32-device-data) (evidence/ and index/ -- each value carries its evidence and confidence there).
