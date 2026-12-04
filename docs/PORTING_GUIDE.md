# Porting guide

This guide describes a research sequence. It is not a flash recipe and does not authorize use of firmware you do not own or have permission to access.

## 1. Freeze the target baseline

Record exact model/region, full firmware fingerprint, Android release/API, bootloader state, slot information, partition table, boot/DTBO/vendor_boot/vbmeta metadata, and current kernel release. Keep a recoverable stock package and verify its integrity offline. Never publish private device identifiers.

## 2. Audit existing hanoip sources

Review the archived [hanoip device tree](https://github.com/motorola-sm6150-devs/device_motorola_hanoip/tree/lineage-20), its [SM6150 common tree](https://github.com/moto-common/android_device_motorola_sm6150-common), kernel branch, proprietary file manifests, firmware modules, init, fstab, boot control, AVB, and SELinux policy. Establish licenses, source revisions, and whether each component matches stock S2RIS32.32-20-9-9-2-3. Do not copy binaries into this repository.

## 3. Select and characterize a donor

Obtain a HyperOS 2 package through an authorized source. Record its exact Xiaomi product, region, release, Android base/API, security patch, architecture, partitioning, boot image header, vendor interface/VNDK levels, kernel/GKI state, AVB, and SELinux policy. HyperOS 2 is not a single Android base: evaluate the particular release. A donor based on Android 15 cannot be assumed from its name alone.

## 4. Build a compatibility matrix

Compare donor framework with hanoip's Motorola vendor/HAL stack. Resolve framework-vendor interface compatibility, VNDK and linker namespaces, init/fstab expectations, device-specific services, permissions, properties, sepolicy, partition sizes, first-stage mount, boot image format, kernel modules, firmware ABI, and AVB. Xiaomi services may depend on Xiaomi hardware, proprietary daemons, permissions, account/network services, and device-specific framework extensions. Identify dependencies individually; do not assume they work on Qualcomm SM7150.

## 5. Adapt in controlled layers

Keep the Motorola boot chain, DTB/DTBO, kernel, vendor, and firmware as the starting hardware baseline. Adapt system/framework and product components only after interface review. Rebuild device configuration and sepolicy from source. Never flash Xiaomi boot, vendor, modem, firmware, or kernel images onto hanoip as a shortcut.

## 6. Validate offline, then on hardware

Run build and image metadata checks first. Review image sizes, fstab, init, AVB chain, dynamic partition metadata, kernel modules, and SELinux labels. Follow the [boot testing](../testing/BOOT_TESTING.md) and [hardware testing](../testing/HARDWARE_TESTING.md) plans. Use an experienced maintainer, known recovery path, and spare test device before any experimental installation. The scripts in this repository are read-only and never flash.

## Donor analysis checklist

- [ ] Exact HyperOS 2 build, source, region, checksum, and usage/redistribution rights recorded.
- [ ] Android base/API and security patch confirmed from package metadata.
- [ ] Framework, vendor interface, VNDK, ABI, and HAL compatibility assessed.
- [ ] Donor and target boot header / ramdisk / DTB / DTBO formats compared.
- [ ] SELinux policy and init service/property dependencies reviewed.
- [ ] Xiaomi-specific apps/services and dependencies inventoried.
- [ ] Qualcomm vendor stack, firmware, kernel modules, and proprietary interfaces matched.
- [ ] Dynamic partition group sizes and AVB chain assessed against physical hanoip layout.
- [ ] No donor boot/vendor/kernel/modem/firmware image is blindly reused.

## References

- [AOSP partitions](https://source.android.com/docs/core/architecture/partitions)
- [AOSP dynamic partitions](https://source.android.com/docs/core/ota/dynamic_partitions/implement)
- [AOSP vendor boot partitions](https://source.android.com/docs/core/architecture/partitions/vendor-boot-partitions)
- [AOSP SELinux](https://source.android.com/docs/security/features/selinux)
- [AOSP Treble/VNDK overview](https://source.android.com/docs/core/architecture/vndk)
