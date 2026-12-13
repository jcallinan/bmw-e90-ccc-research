# Windows cable setup

The owner located a transparent K+DCAN USB interface marked INPA Compatible and a legacy INPA CD. No external selector switch is visible in the photos. FTDI-family enumeration and read-only D-CAN communication on COM3 are validated; chip authenticity and pin continuity remain unverified.

1. Leave OBD connector disconnected from vehicle. Run the inventory script before and after plugging USB in.
2. Compare COM ports and FTDI-related devices. VID_0403/PID_6001 is consistent with FTDI but does not authenticate the chip.
3. If necessary use Windows Update or the official [FTDI VCP driver](https://ftdichip.com/drivers/vcp-drivers/). Do not install the old disc's modified executables.
4. Download [Klemme15](https://github.com/Expos-AI/Klemme15/releases) and inspect its release instructions; try demo mode.
5. With cable disconnected at both ends, optionally verify pins 7/8 continuity if investigating K-line compatibility; no bridge is needed for the demonstrated D-CAN session. Check continuity using molded pin numbers and a multimeter. Near-zero resistance suggests a direct bridge. Do not modify or bridge vehicle pins. Confirm vehicle wiring first.
6. Record COM port, driver version, continuity and software version. D-CAN worked on this specific car; do not generalize to all early E90s. Do not interpret absent modules as failed hardware until transport is validated.
7. Follow tool ignition instructions and begin with read-only identification. No coding, resets or flashing.

## Legacy media
Disc filenames indicate INPA 5.02 and EDIABAS 6.47, including an archive marked Crack. Contents are unverified. Preserve privately if desired; do not execute modified binaries or publish archives.

## Run
From repository root in Windows PowerShell:
```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\scripts\Test-KDcan.ps1
```
Inspect the script first. If policy blocks it, do not bypass organizational policy.

## Record
Use [test template](cable-test-template.md). Do not publish serial numbers, VINs or unredacted logs.

## Driver reference
Known working enumeration (see [cable test 001](cable-test-001.md)):
- Package: FTDI CDM v2.12.36.20 WHQL Certified
- Source: <https://ftdichip.com/wp-content/uploads/2025/03/CDM-v2.12.36.20-WHQL-Certified.zip> (linked from the [FTDI VCP drivers page](https://ftdichip.com/drivers/vcp-drivers/))
- SHA-256 of zip as downloaded 2026-12-13: `E8EBF401D06994183694D78E5855ED5AB026BDFA8C3D4E4CCDE09EC238A0EAF1` (computed locally; FTDI does not publish a checksum, so this only detects changes since our download)
- `ftdibus.cat` signature: valid, Microsoft Windows Hardware Compatibility Publisher
- Windows Update installed the same version automatically; manual install was not required.

Manual install, if needed (elevated prompt, from extracted folder):
```powershell
pnputil /add-driver "<extracted folder>\*.inf" /install
```
Do not commit driver packages; `drivers/` is git-ignored.

## EDIABAS mode (Klemme15)
Klemme15's EDIABAS mode bundles EdiabasLib and only needs an `Ecu` folder of BMW module description files (`.prg`/`.grp`). It does not need BMW's EDIABAS runtime or INPA.

What we did (2026-12-13):
1. Kept the legacy media in the git-ignored `private/` folder.
2. Used 7-Zip to extract the English files from `SGBD_GRP`, `Sgbd_bmw`, `SGBD_DEF` and `SGBD_E90` (`.LZH` archives in the reference set's `Archive` folder) into `private/Ecu`, with the E90 set extracted last.
3. Enabled Garage → "Use my own BMW files (EDIABAS mode)" and pointed it at that folder. The report header shows `Backend: EDIABAS` when it is active.

No installer or executable from the legacy media was run. Do not publish BMW files.
