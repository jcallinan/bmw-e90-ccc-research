# CCC/CID diagnostic utility: phase 1

**Status:** offline job inventory done for CID_90 (2026-12-13). Nothing has been sent to the car by this work.
**Why:** the CID reports active A468 "No LVDS signal" and stored A46D "Function error CID due to reset of head unit" ([case study](case-study.md)). Before buying parts, we wanted to know which display tests the CID itself supports. The working audio path must be preserved.

## Offline inventory

PRG files store their job descriptions XOR-encoded (key 0xF7, the scheme EdiabasLib decodes), so a plain-text search finds almost nothing. The first version of the script (commit 64c55fa) returned only `CID_90`. [Get-CidJobCandidates.ps1](../scripts/Get-CidJobCandidates.ps1) now decodes the file in memory and lists every job with its arguments and a risk label. It only reads a local file and never opens a COM port, so the cable can stay connected.

```powershell
# All jobs, with a heuristic risk label
powershell.exe -NoProfile -File .\scripts\Get-CidJobCandidates.ps1 -PrgPath .\private\Ecu\CID_90.PRG
# Every argument and result for selected jobs
powershell.exe -NoProfile -File .\scripts\Get-CidJobCandidates.ps1 -PrgPath .\private\Ecu\CID_90.PRG -Job STATUS_DISPLAY,STEUERN_HELLIGKEIT
```

The PRG files are in the private `Ecu` folder described in [Windows cable setup](windows-cable-setup.md#ediabas-mode-klemme15), not in `C:\EDIABAS`. You don't need to search the whole drive. Don't publish PRG files. The risk labels come from job names and comments; they are a starting point for review, not permission to run a job.

## CID_90 result

File: `CID_90.PRG`, January 2006 reference set. SHA-256 `C9A3C736DA7C419018B5C7ADE00E468DDE7589F5AF91F4D8923C93F334C5CEC2`. It contains 46 jobs: standard identification, fault memory, flashing and session jobs, plus these display-specific ones:

| Job | Arguments | What it does (from the PRG's own description) | Class |
|---|---|---|---|
| `STATUS_DISPLAY` | none | Reads backlight brightness PWM (`STAT_PWM`, 0–20000), LCD temperature, the instrument cluster and internal light sensors, backlight and board temperatures, and supply voltage (`STAT_12V`) | Read |
| `STATUS_ADC` | none | Subset of the above: internal light sensor, temperatures, supply voltage | Read |
| `STATUS_KLEMME_R` | none | Reads terminal R (accessory) status, on or off | Read |
| `STEUERN_HELLIGKEIT` | `PWM_VALUE` int, 0–20000 | Sets the backlight brightness PWM directly | Actuator |
| `STEUERN_LCD_POWER` | `PARAMETER` = `ON` or `OFF` | Switches the LCD panel's power supply | Actuator |
| `STEUERGERAETE_RESET` | none | Resets the CID (KWP2000 ECUReset) | Do not run |

Findings:

- **No LCD test pattern job exists.** The CID can't draw an image on its own, so it can't show a picture without the CCC's video signal.
- **There is no live LVDS status value.** LVDS state is only visible as the A468 fault (`FS_LESEN`).
- **Neither actuator job has a matching "return control" job.** How the CID leaves a forced brightness or LCD power state (timeout, end of diagnostic session, ignition cycle) is unverified.
- **`RESET_RETRY_COUNTER` is misleading.** Its description starts "read physical hardware number", but on some hardware numbers it then writes ECU memory (`$3D WriteMemoryByAddress`). It must stay on the do-not-run list.
- **Other jobs never to run on this project:** `FS_LOESCHEN` and `IS_LOESCHEN` (they destroy the A468/A46D evidence), all `FLASH_*`, `AUTHENTISIERUNG_*`, `*_SCHREIBEN`, `SPEICHER_SCHREIBEN`, `DIAGNOSE_MODE`, `DIAGNOSEPROTOKOLL_SETZEN`, `NORMALER_DATENVERKEHR`, `SLEEP_MODE`, `ENERGIESPARMODE` (production, transport and workshop modes), `STEUERGERAETE_RESET`.

## Readings already taken (2026-12-13 16:57)

Klemme15's Readings page (EDIABAS mode) had already run `STATUS_KLEMME_R`, `STATUS_DISPLAY` and `STATUS_ADC` on the CID during Scan 002. The values are only in a private screenshot (`screenshots-2026-12-13/24.png`), not in the saved JSON or Markdown reports. At that time the screen was reported completely black, with A468 active.

| Result | Value | Reading |
|---|---|---|
| Terminal R | 1 | Accessory power on |
| `STAT_PWM` (backlight brightness, 0–20000) | **997** | The CID is asking for about 5% brightness. That's non-zero, so it isn't switching the backlight off |
| External (cluster) / internal light sensor | 1 / 0 | Dark: dusk in December. That explains the low brightness setting |
| Backlight temperature (`STAT_TEMPROEHRE`, "Röhre" = tube) | 38 °C | Backlight is a fluorescent tube (CCFL) type |
| Board temperature | 43 °C | |
| Supply (`STAT_12V`) | 14.175 V | Healthy |
| LCD temperature (raw AD) | 242 | Unscaled |

The A468 and A46D freeze frames also carry a "current LCD lighting time" counter: 14,347,389 s at 247,072 km (A468) and 14,765,033 s at 251,248 km (A46D). That is about 116 hours more in 4,176 km, so the counter kept running after A468 was first logged. It probably counts time the display is meant to be lit, not light actually emitted, so it is supporting evidence only.

**Owner observation (2026-12-13):** the screen very obviously lights up for a moment when it powers on, then goes dark again. **The backlight and its driver work.** The CID switches the light off on its own shortly afterwards, presumably because it detects no video (A468). `STAT_PWM` still reads 997 while it's dark, so that value is the brightness setting, not proof the light is on. A forced-brightness test would tell us nothing new.

Still unknown: whether that brief flash shows a picture (BMW logo or any image) or only an even glow. If a picture appears, video reaches the CID at start-up and is then lost, so suspect the CCC dropping video or resetting (A46D) or an intermittent contact. If it's only an even glow, no video arrives at all, so suspect the cable, the connectors or the CCC video output.

The same script lists 85 jobs in `CCC_60.PRG`. That inventory hasn't been reviewed yet, and the CCC still doesn't answer in EDIABAS mode.

## Review of the proposed diagnostic workbench

These are the features from the proposed C# "CCC/CID Diagnostic Workbench", checked against the inventory:

| Proposed feature | Supporting job | Verdict |
|---|---|---|
| Read CID status | `STATUS_DISPLAY`, `STATUS_ADC`, `STATUS_KLEMME_R` | **Already available** in Klemme15's Readings page; results above |
| Activate display backlight | `STEUERN_HELLIGKEIT` | Possible later, under a written test plan (below) |
| Generate LCD test pattern | none | **Drop.** No such job |
| Restart CID | `STEUERGERAETE_RESET` | **Drop.** It adds a reset event and gives no information about the cause |
| Monitor LVDS signal status | none; A468 via `FS_LESEN` | Use the fault memory reading instead |
| Read CCC configuration | in `CCC_60` / `CCCA60` / `CCCG60` | Blocked until the CCC answers in EDIABAS mode (see [roadmap](../ROADMAP.md)) |

**What a backlight test can and can't show.** A468 already shows that the CID is powered, communicating and listening for video. If forcing the backlight on works, the backlight and its driver are fine. That is useful, but it doesn't separate a bad cable from a bad CCC video output, so it can't replace the cable substitution test. If it fails, there is a second fault in the CID.

## Decision (2026-12-13)

1. **Don't build the GUI workbench, and don't write new code for now.** Five of its seven features either have no supporting job or aren't needed, and Klemme15 already reads the status jobs.
2. **No backlight actuation.** The owner has seen the backlight come on (see above), so `STEUERN_HELLIGKEIT` and `STEUERN_LCD_POWER` are not needed and stay unused.
3. **Next session on the car: film the start-up, no commands sent.** Record the screen with a phone from ignition on until it goes dark, and note whether the flash shows a picture or only a glow. Note how long it stays lit, and whether the radio audio stops or restarts at the same moment (which would suggest a head unit reset).
4. **Don't let this hold up the cable test.** The 61126935686 cable (about $51) is still the deciding test between the cable and the CCC ([LVDS inspection](lvds-inspection.md#replacement-cable)). Reseat the connectors first, as planned.

## Limitations

- The job descriptions come from a January 2006 PRG. A CID with software 0.17.231 might behave differently from what they say.
- The risk labels in the script are heuristics. Everything above was checked by reading each job's description, not by running it.
- Klemme15's ability to run individual jobs with arguments, and the EdiabasLib API, haven't been checked.
- Whether the start-up flash shows a picture hasn't been recorded.
- A manual CCC reboot (holding both eject buttons and the volume knob) is a separate experiment. Record screen and audio behavior before and after.
