# Contributing

## Reports and changes

- Use the matching GitHub issue template for bugs, compatibility findings, hardware tests, and build failures.
- Include exact model/region, source revision, firmware fingerprint, donor build/API, steps, and redacted evidence.
- Cite the source file/revision for researched claims. Mark assumptions and missing information explicitly.
- Keep changes focused, document why device configuration changes are needed, and avoid committing generated images or private device captures.

## Proprietary material and safety

Do not upload copyrighted donor or stock firmware, extracted vendor binaries, modem data, calibration data, or personal identifiers. Record local extraction provenance and hashes where appropriate. Review every command that interacts with a phone; project scripts are read-only and must remain non-destructive.

## Compatibility claims

Do not describe the ROM as bootable or functional without reproducible test evidence. A successful build, static analysis, or emulator run does not establish Moto G60 hardware compatibility. Update `testing/TEST_RESULTS.md` with the exact evidence and limits of each claim.
