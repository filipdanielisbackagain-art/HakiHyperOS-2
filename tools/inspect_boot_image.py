#!/usr/bin/env python3
"""Read and report basic Android boot image header metadata; never modifies input."""

from __future__ import annotations

import argparse
import os
import struct
import sys

BOOT_MAGIC = b"ANDROID!"


def read_u32(data: bytes, offset: int) -> int:
    if len(data) < offset + 4:
        raise ValueError("boot image header is truncated")
    return struct.unpack_from("<I", data, offset)[0]


def inspect(path: str) -> list[str]:
    try:
        size = os.path.getsize(path)
        with open(path, "rb") as image:
            header = image.read(4096)
    except OSError as exc:
        raise ValueError(f"cannot read input: {exc}") from exc

    if len(header) < 44 or header[:8] != BOOT_MAGIC:
        raise ValueError("input does not start with a complete ANDROID! boot image header")

    version = read_u32(header, 40)
    lines = [f"File size: {size} bytes", f"Header version: {version}"]
    if version <= 2:
        kernel_size = read_u32(header, 8)
        ramdisk_size = read_u32(header, 12)
        second_size = read_u32(header, 16)
        page_size = read_u32(header, 36)
        lines += [
            f"Kernel size: {kernel_size} bytes",
            f"Ramdisk size: {ramdisk_size} bytes",
            f"Second stage size: {second_size} bytes",
            f"Page size: {page_size} bytes",
        ]
        if version >= 1:
            lines.append(f"Recovery DTBO size: {read_u32(header, 1632)} bytes")
        if version >= 2:
            lines.append(f"DTB size: {read_u32(header, 1648)} bytes")
    elif version in (3, 4):
        lines += [
            f"Kernel size: {read_u32(header, 8)} bytes",
            f"Ramdisk size: {read_u32(header, 12)} bytes",
            f"Header size: {read_u32(header, 20)} bytes",
        ]
    else:
        lines.append("Header layout: unsupported version; only basic magic/version was read")
    lines.append("Read-only inspection; no extraction, validation, or modification was performed.")
    return lines


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("image", help="path to an Android boot image file")
    args = parser.parse_args()
    try:
        print("\n".join(inspect(args.image)))
    except ValueError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
