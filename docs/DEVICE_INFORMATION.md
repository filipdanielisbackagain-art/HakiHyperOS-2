# Device information

Confidence labels distinguish supplied project baseline from public source-tree evidence and device-side facts still to collect.

| Property | Current value | Evidence / confidence |
| --- | --- | --- |
| Commercial device | Motorola Moto G60 | User-provided target; corroborated by device-tree description |
| Model | XT2135-2 | User-provided; verify from device `ro.product.*` and bootloader label |
| Codename | `hanoip` | Public device tree and Motorola target source |
| SoC | Snapdragon 732G, Qualcomm SM7150 family | User-provided; the source tree labels its platform `sm6150` / `sdmsteppe`; resolve naming precisely from device properties and silicon documentation |
| GPU | Adreno 618 | User-provided; common public specifications agree; verify from `ro.hardware.egl` / graphics stack |
| Display mode configured in community tree | 1080 × 2460, density 440 | `device.mk` / `BoardConfig.mk` build settings; verify physical panel variant and current modes on this unit |
| RAM | 6 GB | User-provided model configuration; verify `MemTotal` on this physical unit |
| Stock build | `S2RIS32.32-20-9-9-2-3` | User-provided; capture full Motorola build fingerprint and region with read-only `getprop` |
| Stock Android | Android 12 / API 31 | User-provided baseline; verify `ro.build.version.release` and `ro.build.version.sdk` |
| Public device tree | Available: `motorola-sm6150-devs/device_motorola_hanoip`, `lineage-20` | Repository describes Moto G40 Fusion/G60; public tree is not a HyperOS port |
| Common tree | Available: `moto-common/android_device_motorola_sm6150-common` | Lists hanoip among supported devices; tree is archived |
| Kernel source | Public community branch reports Linux 4.14.326 in its `Makefile` | `kernel_motorola_sm6150`, `lineage-20`; branch-specific source fact, not confirmed installed kernel. Motorola also published source release `RRIS31.Q1-42-51-12-4` for Android 11 |
| Device tree build boot header | Version 3, DTB included in boot image, separate DTBO | Values from community `BoardConfig.mk`, not verified from this phone's stock image |
| Dynamic partitions | Configured by the referenced device tree: `super` with `product`, `system`, `system_ext`, `vendor` in `mot_dynamic_partitions` | Source config evidence. Confirm physical `super` metadata and current slot on the actual device |
| A/B behavior | Device tree config enables A/B OTA and virtual A/B OTA | Source config evidence; confirm bootloader slots and snapshot state on device |
| Vendor boot | Device tree declares a 64 MiB `vendor_boot` image partition | Source build configuration only. Inspect actual partition table and stock image before planning |
| Physical partition sizes / names | **NEEDS VERIFICATION** | Capture `/dev/block/by-name` links and `fastboot getvar all`; protect serial numbers before sharing |
| Bootloader unlock state / AVB keys | **NEEDS VERIFICATION** | Do not unlock or alter verified-boot settings during this research milestone |
| Panel, touch controller, camera sensors, fingerprint, NFC, Wi-Fi/BT, audio codec/amplifiers, modem variants | **NEEDS VERIFICATION per unit/region** | Inventory via device properties, kernel logs, sysfs, HAL manifests, and stock vendor metadata |

## Evidence sources

- [hanoip BoardConfig.mk](https://github.com/motorola-sm6150-devs/device_motorola_hanoip/blob/lineage-20/BoardConfig.mk) — platform/build configuration, boot header, partition sizes, dynamic partition group, AVB/sepolicy settings.
- [hanoip device.mk](https://github.com/motorola-sm6150-devs/device_motorola_hanoip/blob/lineage-20/device.mk) — A/B and virtual A/B configuration, API targets, dynamic partitions, vendor interface declarations.
- [SM6150 common tree](https://github.com/moto-common/android_device_motorola_sm6150-common) — identifies hanoip as a supported device; archived.
- [Kernel Makefile](https://github.com/motorola-sm6150-devs/kernel_motorola_sm6150/blob/lineage-20/Makefile) — source branch version 4.14.326.
- [Qualcomm Snapdragon 732G specifications](https://www.qualcomm.com/smartphones/products/7-series/snapdragon-732g-mobile-platform) — platform family, Adreno 618, and reference platform capabilities; not proof that each option is present/enabled on this Motorola device.
- [Motorola kernel release](https://github.com/MotorolaMobilityLLC/kernel-msm/releases/tag/RRIS31.Q1-42-51-12-4) — release notes label this source drop Android 11; it does not establish the supplied Android 12 build's exact kernel revision.
- [AOSP partition overview](https://source.android.com/docs/core/architecture/partitions) — general Android partition concepts; not device-specific evidence.

## Next collection

Run `tools/collect_device_info.ps1` with an authorized USB-debugging connection, then manually capture bootloader `getvar` output and inspect the stock boot, vendor_boot, dtbo, vbmeta, and super metadata from a legally obtained package. Redact serials, IMEIs, and other personal identifiers before committing reports.
