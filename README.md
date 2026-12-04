# HakiHyperOS-2

An experimental Android ROM porting project investigating whether Xiaomi HyperOS 2 can be adapted for the Motorola Moto G60 (`XT2135-2`, `hanoip`). The goal is a genuine device port with Motorola-specific boot, kernel, vendor, firmware, and hardware integration. This repository is preparation and research only; it does not contain a ROM image.

## Goals

- Establish a source-based hanoip device configuration and preserve the device's boot chain and hardware support.
- Evaluate a legally obtained HyperOS 2 donor build and its Android framework/vendor requirements.
- Develop, document, and validate a port through staged testing. No boot or functionality claim is made without recorded test evidence.

## Target device

| Item | Information |
| --- | --- |
| Device | Motorola Moto G60 |
| Model | XT2135-2 |
| Codename | hanoip |
| SoC / GPU | Qualcomm Snapdragon 732G / Adreno 618 |
| RAM | 6 GB (project target configuration; verify on device) |
| Stock firmware | S2RIS32.32-20-9-9-2-3 (provided project baseline) |
| Stock Android | Android 12, API 31 (provided project baseline; confirm with `ro.build.version.sdk`) |

See [device information](docs/DEVICE_INFORMATION.md) for confidence levels and sources.

## Status

**Milestone 1: repository preparation and compatibility research.** No HyperOS port has been built or boot-tested. Compatibility is **UNKNOWN / NOT ESTABLISHED**. See [compatibility](docs/COMPATIBILITY.md), [known issues](docs/KNOWN_ISSUES.md), and [roadmap](docs/ROADMAP.md).

## Repository map

| Path | Purpose |
| --- | --- |
| `docs/` | Project, device, donor, and porting research |
| `device/motorola/hanoip/` | Device-specific notes and future source configuration |
| `kernel/`, `vendor/`, `firmware/`, `hardware/` | Provenance and integration notes; no proprietary images/blobs are included |
| `tools/` | Read-only information collection and metadata inspection helpers |
| `build/` | Build preparation notes; no build implementation yet |
| `testing/` | Test procedures and evidence records |
| `.github/ISSUE_TEMPLATE/` | Bug, compatibility, hardware, and build issue forms |

## Development requirements

Initial research requires Git, Python 3, PowerShell 7 or Windows PowerShell, and optionally Android Platform Tools (`adb`). Later ROM work will require a compatible Linux build host, substantial free storage/RAM, Android build dependencies, repo, and legally obtained source/donor materials. See [porting guide](docs/PORTING_GUIDE.md) before attempting builds or device work.

## Contributing

Use the issue templates and include device model, exact firmware/build identifiers, commands, logs, and test conditions. Keep proprietary firmware and extracted copyrighted blobs out of Git. Cite upstream source revisions, record unknowns honestly, and never describe a test as successful unless its evidence is attached. See [contribution guidance](CONTRIBUTING.md) and the [roadmap](docs/ROADMAP.md).

## Disclaimer

This is an independent, experimental community project. Xiaomi, HyperOS, Motorola, and Moto G60 are trademarks of their respective owners; this project is not affiliated with or endorsed by them. ROM porting can cause data loss or render a device unusable. Documentation and scripts here do not flash, erase, or modify a device. Users are responsible for understanding applicable licenses and device risks.

## License

Project-authored material is provided under the Apache License 2.0 in `LICENSE`. Third-party names, source repositories, and specifications remain subject to their own terms. No proprietary firmware or vendor binary is licensed or redistributed here.
