<p><a href="https://www.opensourcesdrlab.com"><img src="images/OpenSourceSDRLab-banner.jpg" alt="OpenSourceSDRLab" width="100%"></a></p>

# ADA107

Schematics, Vivado loopback test projects and documentation for the **OpenSourceSDRLab ADA107**, a high-speed AD/DA module with a 10-bit 50 MSPS ADC and a 10-bit 125 MSPS DAC for FPGA boards.

<p align="center">
  <img src="images/ADA107-main.jpg" alt="ADA107, top view" width="45%">
  <img src="images/ADA107-angle.jpg" alt="ADA107, angled view" width="45%">
</p>

## Product link

<https://opensourcesdrlab.com/products/fpga-development-board-with-high-speed-ad-da-module-ada107>

## About the board

- ADC: 3PEAK **3PA1030**, 10 bits, up to 50 MSPS, one channel on SMA (`AD-IN`), input range ±5 V
- DAC: 3PEAK **3PD5651E**, 10 bits, up to 125 MSPS, one channel on SMA (`DA-OUT`), output about ±4.3 V (board revision 1.0) or ±4.5 V (revision 2.0), with an LC low-pass filter
- Digital interface: 40-pin 2.54 mm header, 3.3 V logic, powered with +5 V and +3.3 V from the carrier
- Size: 66.04 mm × 57.99 mm
- Reference designs: Vivado 2021.1 (XC7A35T, XC7A100T) and 2022.2 (XC7Z010)

<p align="center">
  <img src="images/ADA107-dimensions.jpg" alt="ADA107 dimensions" width="45%">
</p>

## Quick start

1. Plug the module into the carrier's 40-pin header (check the pin assignment first) and connect `DA-OUT` to `AD-IN` with an SMA cable.
2. Program the FPGA with the prebuilt bitstream from the [Releases](../../releases) page.
3. View the DAC and ADC signals in the Vivado logic analyzer and change the output frequency with the VIO.

The full steps, pin table and electrical limits are in the **[Quick Start Guide](docs/Quick-Start-Guide.md)** ([PDF](docs/Quick-Start-Guide.pdf)).

> **Warning:** Do not apply more than ±5 V to `AD-IN`.

## Repository layout

| Path | Contents |
|---|---|
| `hardware/` | Board schematics (PDF), revisions 1.0 and 2.0 |
| `vivado/XC7A35T/`, `vivado/XC7A100T/`, `vivado/XC7Z010/` | Loopback test project for each device |
| `matlab/` | MATLAB script and the sine table it generates |
| `docs/` | Quick Start Guide (Markdown and PDF) |
| `images/` | Product photos and dimensions |

## Component datasheets

Chip datasheets are not included. Get them from the manufacturers:

| Part | Function | Manufacturer |
|---|---|---|
| 3PA1030, 3PD5651E | ADC, DAC | 3PEAK: <https://www.3peak.com> |
| SGM8301 (rev. 1.0), SGM8302 and SGM3204 (rev. 2.0) | operational amplifiers, voltage inverter | SGMICRO: <https://www.sg-micro.com> |
| MC34063A (rev. 1.0) | DC/DC converter | for example Texas Instruments: <https://www.ti.com/product/MC33063A> |
| TLV733 (rev. 2.0) | 1.0 V regulator | Texas Instruments: <https://www.ti.com/product/TLV733P> |

## Downloads (Releases)

Large files are attached to the [Releases](../../releases) page instead of being stored in the repository:

| File | Contents |
|---|---|
| `ADA107_XC7A35T_prebuilt_Vivado2021.1.zip` | Bitstream and debug probes for the XC7A35T |
| `ADA107_XC7A100T_prebuilt_Vivado2021.1.zip` | Bitstream and debug probes for the XC7A100T |
| `ADA107_XC7Z010_prebuilt_Vivado2022.2.zip` | Bitstream and debug probes for the XC7Z010 |
| `SHA256SUMS.txt` | SHA-256 checksums of the files above |

Check a download with `shasum -a 256 -c SHA256SUMS.txt` (macOS / Linux) or `certutil -hashfile <file> SHA256` (Windows).

## Licence

Files created by OpenSourceSDRLab are released under the [Apache License 2.0](LICENSE). The AMD/Xilinx IP cores remain under their own licences; see [NOTICE.md](NOTICE.md).

## Support

- Email: support@opensourcesdrlab.com
- Forum: <https://forum.opensourcesdrlab.com>
- Discord: <https://discord.gg/nnxY6DkmvT>
- Blog and user manuals: <https://blog.opensourcesdrlab.com>

---
<sub>© 2026 OpenSourceSDRLab. All rights reserved. · <a href="https://www.opensourcesdrlab.com">www.opensourcesdrlab.com</a></sub>
