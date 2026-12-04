# Roadmap

## Milestone 1 — Repository preparation and device research

- [x] Establish project identity, scope, status, and safe contribution rules.
- [x] Record public device tree, common tree, kernel, boot configuration, and dynamic partition evidence.
- [x] Create read-only inspection tools and issue templates.
- [ ] Capture and review target-specific hardware/partition/boot metadata.

## Milestone 2 — Source and donor audit

- [ ] Pin exact hanoip/common/kernel revisions and establish their licenses and relevance to stock.
- [ ] Obtain a legally accessible HyperOS 2 donor package; record exact product, region, Android base/API, checksum, boot and partition metadata.
- [ ] Extract metadata locally and map Xiaomi framework/vendor dependencies without redistributing proprietary files.
- [ ] Produce a signed-off compatibility matrix before adaptation.

## Milestone 3 — Device configuration and first build

- [ ] Set up a reproducible Linux build environment and pinned Android source baseline.
- [ ] Port device configuration, kernel integration, vendor extraction workflow, firmware packaging, and sepolicy from verified sources.
- [ ] Build images without installing them; inspect image layout, AVB, partition sizing, VINTF and logs.

## Milestone 4 — Controlled boot and hardware validation

- [ ] Prepare a tested stock restore path and dedicated test hardware.
- [ ] Attempt first boot only after image review and informed maintainer review.
- [ ] Record boot stages and test every hardware item using the checklists.
- [ ] Publish no compatibility claims beyond the evidence collected.

No milestone beyond the first has been completed. Do not treat roadmap checkboxes as evidence of ROM functionality.
