[CmdletBinding()]
param(
    [Parameter()]
    [string] $OutputFile
)

$ErrorActionPreference = 'Stop'

function Invoke-AdbReadOnly {
    param([string[]] $AdbArguments)
    $result = & adb @AdbArguments 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "adb $($AdbArguments -join ' ') failed: $($result -join [Environment]::NewLine)"
    }
    return ($result -join [Environment]::NewLine)
}

try {
    $adbCommand = Get-Command adb -ErrorAction SilentlyContinue
    if (-not $adbCommand) {
        throw 'adb was not found. Install Android Platform Tools and add adb to PATH.'
    }

    $deviceLines = @(& adb devices 2>&1)
    if ($LASTEXITCODE -ne 0) {
        throw "Unable to query adb devices: $($deviceLines -join [Environment]::NewLine)"
    }
    $connected = @($deviceLines | Where-Object { $_ -match '^\S+\s+device$' })
    if ($connected.Count -eq 0) {
        throw 'No authorized adb device found. Connect a device and authorize this computer; this script does not enable debugging.'
    }
    if ($connected.Count -ne 1) {
        throw 'More than one adb device is connected. Disconnect extras and rerun to avoid collecting from the wrong device.'
    }

    $properties = @(
        'ro.product.model', 'ro.product.device', 'ro.product.name',
        'ro.product.vendor.device', 'ro.build.fingerprint',
        'ro.build.version.release', 'ro.build.version.sdk',
        'ro.build.version.security_patch', 'ro.boot.hardware',
        'ro.boot.slot_suffix', 'ro.boot.dynamic_partitions',
        'ro.boot.verifiedbootstate', 'ro.boot.vbmeta.device_state',
        'ro.hardware', 'ro.board.platform'
    )

    $report = [System.Collections.Generic.List[string]]::new()
    $report.Add('# Read-only Android device information')
    $report.Add("Collected: $([DateTime]::UtcNow.ToString('yyyy-MM-dd HH:mm:ss')) UTC")
    $report.Add('Device identifiers are intentionally omitted. Review/redact build fingerprint details before sharing.')
    $report.Add('')
    $report.Add('## Properties')
    foreach ($property in $properties) {
        $value = Invoke-AdbReadOnly -AdbArguments @('shell', 'getprop', $property)
        $report.Add("$property=$value")
    }

    $report.Add('')
    $report.Add('## Memory')
    $report.Add((Invoke-AdbReadOnly -AdbArguments @('shell', 'cat', '/proc/meminfo') | Select-String '^MemTotal:'))
    $report.Add('')
    $report.Add('## By-name block links (read-only listing)')
    $report.Add((Invoke-AdbReadOnly -AdbArguments @('shell', 'ls', '-l', '/dev/block/by-name')))
    $report.Add('')
    $report.Add('No reboot, fastboot, write, erase, unlock, or flash command was issued.')

    $text = $report -join [Environment]::NewLine
    if ([string]::IsNullOrWhiteSpace($OutputFile)) {
        Write-Output $text
    }
    else {
        $resolvedOutput = [System.IO.Path]::GetFullPath($OutputFile)
        $parent = [System.IO.Path]::GetDirectoryName($resolvedOutput)
        if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
            throw "Output directory does not exist: $parent"
        }
        Set-Content -LiteralPath $resolvedOutput -Value $text -Encoding utf8
        Write-Output "Wrote device report to $resolvedOutput"
    }
}
catch {
    [Console]::Error.WriteLine("Device information collection failed: $_")
    exit 1
}
