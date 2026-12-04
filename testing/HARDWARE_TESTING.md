# Hardware testing plan

No HyperOS port hardware tests have been run. Test each item on a known stock baseline first, then compare under the port. Record test procedure, result, logs, and observed regressions.

| Component | Checks |
| --- | --- |
| Display / touch | Resolution, refresh modes, brightness, color, touch edges/multitouch, sleep/wake |
| Camera | Front/rear sensors, focus, flash, video, camera switch, image orientation |
| Cellular | SIM detection, registration, incoming/outgoing calls, SMS, data, IMS/VoLTE where supported |
| Wi-Fi / Bluetooth / GPS | Join/access point, throughput, audio pairing, location fix and stability |
| Audio | Earpiece, speaker, microphones, wired headset, recording, call routing |
| Sensors | Proximity, accelerometer, gyroscope, compass, ambient light; compare physical inventory |
| Fingerprint / NFC | Detect only if present on the unit; enroll/read and verify expected behavior |
| Power | Charging, battery reporting, suspend/resume, idle drain, thermal behavior |
| Storage / encryption | Reboot, userdata mount, encryption status and recovery compatibility |

Do not include IMEI, serial number, calibration data, or private recordings in public reports.
