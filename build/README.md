# Build preparation

No build scripts or ROM target are provided yet. First pin and audit the Android source branch, hanoip/common/kernel revisions, proprietary extraction provenance, and exact HyperOS donor baseline. Use a Linux build host and follow the upstream Android build requirements for the selected release.

Before attempting a build, document disk/RAM requirements, toolchain versions, source manifests, local-only proprietary inputs, reproducibility steps, and output image/partition mapping. Keep generated images and local blobs out of Git. A successful build alone does not demonstrate that the ROM boots.
