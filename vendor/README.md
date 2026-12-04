# Vendor components

No vendor image or proprietary blob is included. The public hanoip build configuration references Motorola proprietary file manifests, but their contents and exact match to the target's S2RIS32.32-20-9-9-2-3 firmware must be checked locally.

Extract only from firmware/device material the project is authorized to use. Keep proprietary binaries out of Git unless explicit redistribution rights are documented. Record local source build, hashes, extraction tool/version, and licensing; publish manifests and hashes only where allowed.

HyperOS framework files do not replace the target's Qualcomm/Motorola vendor stack by default. Assess VINTF, VNDK, ABI, linker namespaces, HALs, permissions, init services, sepolicy and firmware dependencies first.
