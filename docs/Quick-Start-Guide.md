---
title: ADA107 Quick Start Guide
product: ADA107
doc_id: OSSDRLAB-ADA107-QSG
version: 1.0
date: 2026-11-28
repo: https://github.com/OpenSourceSDRLab/ADA107
---

<!-- ossl:header -->
<p><a href="https://www.opensourcesdrlab.com"><img src="../images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# ADA107 Quick Start Guide

| Product | Document | Version | Date |
|---|---|---|---|
| ADA107 | OSSDRLAB-ADA107-QSG | 1.0 | 2026-11-28 |
<!-- /ossl:header -->

## 1. Overview

The ADA107 is a high-speed data converter module for FPGA boards. It carries one 10-bit ADC (3PEAK 3PA1030, up to 50 MSPS) and one 10-bit DAC (3PEAK 3PD5651E, up to 125 MSPS), with SMA connectors for the analog input and output and a 40-pin 2.54 mm header with 3.3 V logic.

This guide describes the connectors and runs the sine-wave loopback test: the FPGA generates a sine wave on the DAC, a cable feeds it back into the ADC, and both signals are viewed with the Vivado logic analyzer (ILA).

## 2. What you need

| Item | Notes |
|---|---|
| ADA107 module | |
| FPGA carrier board | with a 40-pin header that matches section 3, and an XC7A35T-FGG484, XC7A100T-FGG484 or XC7Z010-CLG400 device for the ready-made projects |
| SMA cable | male to male, to connect DA-OUT to AD-IN |
| JTAG programmer and board power supply | as required by the carrier |
| Oscilloscope | optional, to view the DAC output |
| Prebuilt files | `ADA107_<device>_prebuilt_Vivado<version>.zip` from the [Releases](../../../releases) page |
| Vivado Design Suite | 2021.1 (Artix-7 projects) or 2022.2 (Zynq-7010 project), from AMD: <https://www.xilinx.com/support/download.html> |
| MATLAB | optional, only to regenerate the sine table |

## 3. Connectors and electrical limits

| Connector | Function |
|---|---|
| J1 | 40-pin 2.54 mm digital interface (3.3 V LVTTL) and power |
| J2 `DA-OUT` | DAC analog output (SMA) |
| J3 `AD-IN` | ADC analog input (SMA) |

| Parameter | Board revision 1.0 | Board revision 2.0 |
|---|---|---|
| ADC input range | -5 V to +5 V | -5 V to +5 V |
| ADC input to converter | about 0 V to 2 V (Vin/5 + 1 V) | about 0.1 V to 1.9 V (0.18 x Vin + 1 V) |
| DAC output range | about -4.3 V to +4.3 V | about -4.5 V to +4.5 V |

The values are the design values given in the schematics. Component tolerances change the real range slightly.

> **Warning:** Do not apply more than ±5 V to `AD-IN`. A higher voltage can damage the module.

> **Warning:** The header supplies the module: +5 V on J1 pin 11, +3.3 V on pin 29, ground on pins 12 and 30. Check that your carrier has the same assignment before you plug the module in, and plug it in with the power off.

### J1 pin assignment and FPGA constraints

The DAC signals, `ADC_CLK` and `ADC_OE` are FPGA outputs; the ADC data is an FPGA input. Pins not in the table: 11 is +5 V, 29 is +3.3 V, 12 and 30 are ground, 38 is `ADC_OVR` (over-range flag from the ADC, high when the input is out of range; not used by the reference design), and all others are not connected.

**DAC data and clock**

| J1 pin | Module signal | HDL port | XC7A35T / XC7A100T pin | XC7Z010 pin |
|---|---|---|---|---|
| 1 | DAC_CLK | `da_clk` | F13 | H15 |
| 3 | DAC_D9 | `da_data[9]` | E13 | F16 |
| 4 | DAC_D8 | `da_data[8]` | E14 | F17 |
| 5 | DAC_D7 | `da_data[7]` | D14 | E17 |
| 6 | DAC_D6 | `da_data[6]` | D15 | D18 |
| 7 | DAC_D5 | `da_data[5]` | E16 | E18 |
| 8 | DAC_D4 | `da_data[4]` | D16 | E19 |
| 9 | DAC_D3 | `da_data[3]` | D17 | G17 |
| 10 | DAC_D2 | `da_data[2]` | C17 | G18 |
| 13 | DAC_D1 | `da_data[1]` | C13 | H16 |
| 14 | DAC_D0 | `da_data[0]` | B13 | H17 |

<div style="page-break-before: always"></div>

**ADC data**

| J1 pin | Module signal | HDL port | XC7A35T / XC7A100T pin | XC7Z010 pin |
|---|---|---|---|---|
| 25 | ADC_D1 | `ad_data[1]` | A18 | G19 |
| 26 | ADC_D0 | `ad_data[0]` | A19 | G20 |
| 27 | ADC_D3 | `ad_data[3]` | B17 | J20 |
| 28 | ADC_D2 | `ad_data[2]` | B18 | H20 |
| 31 | ADC_D5 | `ad_data[5]` | B20 | K16 |
| 32 | ADC_D4 | `ad_data[4]` | A20 | J16 |
| 33 | ADC_D7 | `ad_data[7]` | F19 | K19 |
| 34 | ADC_D6 | `ad_data[6]` | F20 | J19 |
| 35 | ADC_D9 | `ad_data[9]` | E19 | L16 |
| 36 | ADC_D8 | `ad_data[8]` | D19 | L17 |

**ADC control, board clock and reset**

| J1 pin | Module signal | HDL port | XC7A35T / XC7A100T pin | XC7Z010 pin |
|---|---|---|---|---|
| 39 | ADC_CLK | `ad_clk` | F18 | L19 |
| 40 | ADC_OE | `ad_oe` | E18 | L20 |
| - | board 50 MHz clock | `clk` | J19 | N18 |
| - | board reset (active low) | `rst_n` | L18 | P14 |

The FPGA pin columns apply to the carriers the reference projects were written for. For any other carrier, edit `adda_pin.xdc` to match its schematic.

## 4. Sine-wave loopback test

1. With the power off, plug the module into the carrier's 40-pin header, checking that pin 1 matches pin 1.
2. Connect `DA-OUT` (J2) to `AD-IN` (J3) with the SMA cable. Connect the JTAG programmer and power on the board.
3. Download the prebuilt zip for your device from the [Releases](../../../releases) page and unpack it.
4. In Vivado open **Hardware Manager**, connect to the target and program the device with `adda_test.bit`, selecting `adda_test.ltx` as the debug probes file.
5. Open the ILA that captures `da_data` (instance `ila_da`). Set the radix of the signal to **Unsigned Decimal**, set the waveform style to **Analog**, then run the trigger. A sine wave appears.
6. Do the same with the ILA that captures `ad_data` (instance `ila_ad_180deg`). The captured wave is the DAC signal read back by the ADC.

> **Note:** On board revision 1.0 the DAC output stage inverts the code: code 0 gives the most positive output voltage and code 1023 the most negative. The ADC wave can therefore appear inverted compared with `da_data`.

### Changing the output frequency

The sine table holds one period in 512 samples and is read with a 125 MHz clock. The VIO output `da_step` is the address increment per clock, so

*f*(out) = `da_step` × 125 MHz / 512

| `da_step` | Output frequency |
|---|---|
| 1 (value after programming) | about 244 kHz |
| 2 | about 488 kHz |
| 5 | about 1.22 MHz |

Open the VIO dashboard in Hardware Manager and change `da_step` (4 bits, 0 to 15). The value 0 stops the table and gives a constant output.

## 5. Reference design in this repository

| Folder | Device | Vivado |
|---|---|---|
| `vivado/XC7A35T/ada_loop_test/` | xc7a35tfgg484-2 | 2021.1 |
| `vivado/XC7A100T/ada_loop_test_100t/` | xc7a100tfgg484-2 | 2021.1 |
| `vivado/XC7Z010/ada_loop_test/` | xc7z010clg400-2 (programmable logic only) | 2022.2 |
| `matlab/` | MATLAB script and sine table (`.coe`) | |

All three projects use the same top level, `adda_test.v`:

| Block | Function |
|---|---|
| `clock_adda` (Clocking Wizard) | from the 50 MHz board clock: 125 MHz DAC clock, 50 MHz ADC clock, and a 50 MHz clock shifted by 180° |
| `rom_sin_wave` (Block Memory) | 512 × 10-bit sine table |
| `vio_da_step` (VIO) | sets `da_step` |
| `ila_da` (ILA) | captures `da_data` on the DAC clock, 8192 samples |
| `ila_ad_180deg` (ILA) | captures `ad_data` on the 180° clock, 8192 samples |

The ADC output is enabled by holding `ADC_OE` low. The ADC data is sampled on the 180° clock so that it is read away from the edge at which it changes.

To rebuild: open the `.xpr` file in the matching Vivado version, regenerate the IP output products if asked, run **Generate Bitstream**, then program the board as in section 4.

> **Note:** The prebuilt files and these projects are provided as reference designs. If you use a newer Vivado version, upgrade the IP cores first (**Report IP Status**).

## 6. Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>
- Blog and user manuals: <https://blog.opensourcesdrlab.com>

<!-- ossl:footer -->
---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
<!-- /ossl:footer -->
