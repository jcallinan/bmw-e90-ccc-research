# Windows cable setup

The owner located a transparent K+DCAN USB interface marked INPA Compatible and a legacy INPA CD. No external selector switch is visible in the photos. Chipset and pin configuration remain unverified.

1. Leave OBD connector disconnected from vehicle. Run the inventory script before and after plugging USB in.
2. Compare COM ports and FTDI-related devices. VID_0403/PID_6001 is consistent with FTDI but does not authenticate the chip.
3. If necessary use Windows Update or the official [FTDI VCP driver](https://ftdichip.com/drivers/vcp-drivers/). Do not install the old disc's modified executables.
4. Download [Klemme15](https://github.com/Expos-AI/Klemme15/releases) and inspect its release instructions; try demo mode.
5. With cable disconnected at both ends, verify pins 7/8 continuity using molded pin numbers and a multimeter. Near-zero resistance suggests a direct bridge. Do not modify or bridge vehicle pins. Confirm vehicle wiring first.
6. Record COM port, driver version, continuity and software version. Early E90 transport support is unverified. Do not interpret absent modules as failed hardware until transport is validated.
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
