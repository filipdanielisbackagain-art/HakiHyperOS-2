# Kernel source

No kernel source is vendored in this repository. A public [Motorola SM6150 community source tree](https://github.com/motorola-sm6150-devs/kernel_motorola_sm6150/tree/lineage-20) reports Linux **4.14.326** in its branch Makefile. Motorola's [RRIS31.Q1-42-51-12-4 source release](https://github.com/MotorolaMobilityLLC/kernel-msm/releases/tag/RRIS31.Q1-42-51-12-4) is labeled for Android 11. Neither proves the exact source/config for the supplied Android 12 S2RIS32.32-20-9-9-2-3 build.

Before use, match source tag, defconfig, compiler/toolchain, kernel modules, DTB/DTBO, firmware interfaces and license notices to the target. Preserve Motorola hardware support. Never substitute a Xiaomi donor kernel or flash it onto hanoip.
