# Project overview

## Purpose

HakiHyperOS-2 is an experimental effort to investigate and develop a real Xiaomi HyperOS 2 port for the Motorola Moto G60 (`XT2135-2`, `hanoip`). A launcher, theme, mockup, repackaged donor image, or unrelated Android build is outside the project definition.

## Present state

The repository is at the preparation and research milestone. Public hanoip source references exist, but this repository does not yet contain a maintained target device tree, a matched kernel/vendor implementation, a selected donor baseline, a build, or boot-test evidence. Therefore bootability and all hardware compatibility are unknown.

## Engineering principles

1. Keep the Motorola bootloader, DTB/DTBO, kernel, init/fstab, vendor stack, and firmware coherent with hanoip.
2. Select a donor by Android base, ABI, framework interfaces, security policy, and Qualcomm platform compatibility, not appearance or product name alone.
3. Use only material the project is authorized to access and redistribute; keep proprietary firmware and extracted blobs out of this repository.
4. Make changes in small stages and retain recovery paths and test evidence.

## Source references

- [hanoip device tree (LineageOS 20 branch)](https://github.com/motorola-sm6150-devs/device_motorola_hanoip/tree/lineage-20)
- [SM6150 common tree](https://github.com/moto-common/android_device_motorola_sm6150-common)
- [Motorola SM6150 kernel source (LineageOS 20 branch)](https://github.com/motorola-sm6150-devs/kernel_motorola_sm6150/tree/lineage-20)
- [Motorola kernel release for RRIS31.Q1-42-51-12-4](https://github.com/MotorolaMobilityLLC/kernel-msm/releases/tag/RRIS31.Q1-42-51-12-4)

These are references, not vendored source dependencies. The cited hanoip and common trees are old/archived community trees and need review before reuse.
