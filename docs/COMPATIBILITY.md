# Compatibility status

**Overall: UNKNOWN — no HyperOS 2 image has been built or tested on Moto G60.** This matrix is a research tracker, not a compatibility claim.

| Area | Status | Evidence needed / main risk |
| --- | --- | --- |
| Product identity | Partial | Confirm `XT2135-2`, region, and properties from the physical unit |
| AOSP device configuration | Partial | Public hanoip LineageOS 20 configuration exists; port and stock matching unreviewed |
| Kernel | Partial | Public 4.14.326 source branch; exact installed kernel and required modules unverified |
| Boot image / DTB / DTBO | Unknown | Community config says header v3 and DTB in boot; inspect exact stock images and bootloader behavior |
| Vendor / HAL | Unknown | Need stock extraction locally, manifests, VINTF, VNDK, proprietary file versions |
| HyperOS framework | Unknown | Donor release, Android base, framework jars/APKs, services, and dependencies not selected |
| Dynamic partitions | Partial | Community build config declares `super` dynamic group; verify physical metadata and available space |
| AVB / verified boot | Unknown | Need target chain, rollback indices, signing expectations, and unlock state |
| SELinux | Unknown | Source trees contain sepolicy, but no HyperOS integration or enforcing boot evidence |
| Display / touch | Unknown | Panel and touch variants and bring-up need hardware tests |
| Camera | Unknown | Sensor variants, camera provider, calibration, and image pipeline need tests |
| Radio / SIM / calls / data | Unknown | Modem, RIL/IMS and regional behavior need tests |
| Wi-Fi / Bluetooth / GPS / NFC | Unknown | HAL, firmware and hardware test results missing; NFC availability may vary by market |
| Audio / sensors / fingerprint | Unknown | Codec, amplifier, sensor and biometric paths need inventory and functional checks |
| Power / charging / thermal | Unknown | Runtime and suspend behavior untested |
| Encryption / userdata | Unknown | FBE, metadata encryption, recovery and data migration untested |

## Donor baseline rule

HyperOS 2 builds use different Android bases across product/release lines. Xiaomi's own material documents HyperOS 2 on both Android 14 and Android 15 products; for example, Xiaomi identifies Xiaomi 15 as HyperOS 2 (Android 15). Read the exact donor Android version from its package/build metadata. Do not infer the base from “HyperOS 2”. The target's supplied stock baseline is Android 12/API 31, so framework/vendor compatibility is a major open question. See [Xiaomi's Xiaomi 15 FAQ](https://www.mi.com/global/support/faq/details/KA-536414/) and [Xiaomi Community's Android 14/15 discussion](https://new.c.mi.com/pk/post/64715).

## Evidence policy

Update a row only with dated test records, exact image/source identifiers, commands, results, and logs. A build completing is not proof of boot. A boot screen is not proof of hardware function. See [test results](../testing/TEST_RESULTS.md).
