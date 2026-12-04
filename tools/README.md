# Read-only tools

The included helpers inspect metadata only; they do not flash, erase, unlock, remount, or alter a device.

## Requirements

- `collect_device_info.ps1`: PowerShell 5.1+ and optional Android Platform Tools (`adb`). USB debugging must already be enabled and authorized for shell data collection.
- `inspect_boot_image.py`: Python 3.9+; reads an Android boot image header and reports basic metadata. It does not unpack, modify, or validate the image cryptographically.

## Usage

```powershell
./tools/collect_device_info.ps1
./tools/collect_device_info.ps1 -OutputFile work/device-info.txt
python ./tools/inspect_boot_image.py path/to/boot.img
```

Device collection prints build properties and `/dev/block/by-name` listing when available. Output may contain identifiers; redact serials, IMEIs, account data, and paths before sharing. Capture exact partition metadata separately from bootloader fastboot read-only queries. No automatic ADB reboot or fastboot command is issued.
