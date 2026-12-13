# CCC/CID diagnostic utility: phase 1

The active A468 no-LVDS fault and stored A46D reset fault justify investigating display status and supported display tests before buying parts. The working audio path must be preserved.

## Offline discovery

Disconnect the diagnostic cable. Locate the local CID_90.PRG file (often under C:\EDIABAS\ECU). Run from the repository root:

```powershell
powershell.exe -NoProfile -File .\scripts\Get-CidJobCandidates.ps1 -PrgPath "C:\EDIABAS\ECU\CID_90.PRG"
```

The script computes a hash and searches plaintext strings. It is not a PRG parser; encoded strings may not appear and hits may not be jobs. Do not publish the PRG. Use a trusted, licensed PRG-aware viewer such as Tool32 offline to inspect job names, arguments and results. Do not double-click jobs or execute them during discovery. Record screenshots of job metadata only, redacting identifiers.

## Candidate research categories

- Read display status, brightness, supply and LVDS state.
- Investigate whether a documented temporary backlight or test-pattern function exists.
- Investigate whether a documented CID reset exists.
- Read CCC configuration once supported communication is established.

No actual actuator job or arguments have been verified. Do not guess job names, arguments or raw frames. A manual CCC reboot using the two eject buttons and volume knob is a separate experiment; record screen and audio behavior before and after.

## Phase 2 acceptance criteria

Implement a C# EdiabasLib client only after inspecting the actual library version/API and PRG metadata. Default to offline inventory and read-only jobs; allowlist exact verified jobs and arguments. No arbitrary job execution, coding, flashing, or automatic resets. Any temporary actuator test requires explicit operator confirmation, stationary vehicle, stable voltage, documented stop conditions and a post-test scan.

## Current limitations

The PRG is not available to the repository reviewer. No live commands or Windows tests have been performed by this utility. Klemme15 UI availability of the proposed tests is unverified.
