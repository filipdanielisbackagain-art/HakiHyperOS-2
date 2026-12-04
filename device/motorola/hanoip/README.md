# Motorola Moto G60 (`hanoip`)

This directory is reserved for project-maintained device configuration. No fake product makefile or incomplete implementation is included.

## Current source references

- [Community hanoip device tree, LineageOS 20 branch](https://github.com/motorola-sm6150-devs/device_motorola_hanoip/tree/lineage-20)
- [Shared Motorola SM6150 tree](https://github.com/moto-common/android_device_motorola_sm6150-common) — archived
- [Motorola SM6150 kernel source](https://github.com/motorola-sm6150-devs/kernel_motorola_sm6150/tree/lineage-20), reported version 4.14.326 in that branch

These need exact-revision, license, and stock-build compatibility review. Do not copy proprietary files or commit donor images here. The project target is XT2135-2; verify model/region-specific differences against the physical device.

## Required before device-tree implementation

- Exact stock fingerprint and API level; kernel release/config.
- By-name partition map, active slot, `super` metadata, boot/DTBO/vendor_boot/vbmeta metadata.
- VINTF manifests, HAL/service inventory, init/fstab, firmware/module versions.
- Hardware component inventory and property variations.
- Chosen Android build baseline and donor compatibility report.

See [device information](../../../docs/DEVICE_INFORMATION.md) and [porting guide](../../../docs/PORTING_GUIDE.md).
