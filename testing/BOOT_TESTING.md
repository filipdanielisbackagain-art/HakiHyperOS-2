# Boot testing plan

No boot test has been performed. This checklist is for a future, reviewed hardware milestone and is not an installation guide.

## Before any attempt

- [ ] Dedicated test device confirmed XT2135-2 and regional variant recorded.
- [ ] Exact stock firmware and a verified recovery/restore route are available.
- [ ] Bootloader and slot state recorded without changing them.
- [ ] Image hashes, sizes, headers, DTB/DTBO, vendor_boot, AVB metadata, fstab and dynamic partition metadata reviewed.
- [ ] No Xiaomi boot, vendor, kernel, modem, or firmware images are being used as target replacements.
- [ ] Test operator understands potential data loss and has a safe stop/recovery plan.

## Evidence to record

Record date, operator, device model/region, stock fingerprint, source commits, donor build/API, image SHA-256 hashes, exact reviewed action, boot stage reached, console/logcat/dmesg output, and outcome. Redact personal identifiers. Classify outcomes as not attempted, failed, partial, or passed with evidence.

Do not publish “bootable” based solely on a successful build or animation. Require repeatable entry to system UI and retain logs plus a test report.
