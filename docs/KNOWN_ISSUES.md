# Known issues and open questions

No port exists yet, so runtime defects cannot be reported. The items below are research and engineering risks, not confirmed failures.

1. **Android framework/vendor gap:** target stock is reported Android 12/API 31; donor Android base and its VNDK/interface expectations are not chosen.
2. **Old source references:** the public hanoip/SM6150 trees are community ROM sources and archived or branch-specific. Their age and configuration may not match the user's exact stock build.
3. **Kernel mismatch risk:** a 4.14.326 source branch is available, but the exact shipped kernel, modules, config, firmware ABI, and stock branch are not yet established.
4. **Boot metadata unknown:** boot image header, ramdisk contents, actual vendor_boot presence/content, DTBO, AVB chain, and slot behavior need capture from the target.
5. **Partition layout incomplete:** a dynamic `super` build configuration exists, but physical GPT/by-name layout, group metadata, free space, and snapshot behavior need on-device verification.
6. **Hardware variants:** camera, display/touch, fingerprint, NFC, RF and sensor components may differ by market or unit.
7. **Xiaomi dependencies:** proprietary framework components may expect Xiaomi-specific daemons, device services, policies, resources, or cloud/account services.
8. **Licensing:** donor firmware and extracted vendor files may not be redistributable. Do not commit them.

Track findings in GitHub issues with safe, redacted logs. Mark unverified items explicitly rather than infer behavior from another hanoip variant.
