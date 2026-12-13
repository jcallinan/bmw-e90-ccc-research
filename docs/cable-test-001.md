# Cable test record 001
- Date: 2026-12-13
- Windows version: Windows 11 Home 10.0.26300
- Cable label: transparent K+DCAN USB, marked "INPA Compatible"; USB device name "D-CAN"
- COM port before/after: none (Code 28, no driver) / COM3
- USB VID/PID (no serial): 0403/6001
- Driver version: FTDI CDM 2.12.36.20, installed automatically via Windows Update. Same package downloaded manually for reference; see [driver reference](windows-cable-setup.md#driver-reference)
- Pins 7/8 continuity (unpowered): not tested (no meter). Not required for this vehicle: it communicates over D-CAN.
- Klemme15 version: 0.99.54 (pre-release); demo car opens. Release checksum: not yet verified
- Transport selected: COM3; Klemme15 "Check cable" passed. Vehicle backend: Klemme15 native (D-CAN)
- Vehicle identification result: E9x 325xi identified; VIN read (withheld)
- Modules responding: 15/45 ignition on, engine off; 18/45 engine running
- Observations: Before driver install the device enumerated with Problem Code 28. USB serial string is a generic value typical of clone FT232R chips; chip authenticity unverified, but data transfer works with CDM 2.12.36.20. Results in [case study](case-study.md#scan-001--2026-12-13-klemme15-09954-native-mode-read-only).
- Next action: Verify Klemme15 release checksum; EDIABAS mode subsequently worked for CID, but CCC access remains unresolved.

Status: **validated for read-only D-CAN communication.** No writes performed. No faults cleared.
