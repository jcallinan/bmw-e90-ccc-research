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

The A468 and A46D freeze frames also carry a "current LCD lighting time" counter: 14,347,389 s at 247,072 km (A468) and 14,765,033 s at 251,248 km (A46D). That is about 116 hours more in 4,176 km, so the counter kept running after A468 was recorded. It probably counts time the display is meant to be lit, not light actually emitted, so it is supporting evidence only.

**Owner observation (2026-12-13):** the screen very obviously lights up for a moment when it powers on, then goes dark again. **The backlight and its driver work.** The CID switches the light off on its own shortly afterwards, presumably because it detects no video (A468). `STAT_PWM` still reads 997 while it's dark, so that value is the brightness setting, not proof the light is on. A forced-brightness test would tell us nothing new.

The flash is **an even glow with no BMW logo or other image** (owner, 2026-12-13). No video reaches the CID at any point, not even at start-up. That leaves three suspects: the LVDS cable and its connectors, the CCC's video output, and (less likely) the CID's video receiver. The CID side looks healthy: it is powered, communicating, its backlight works, and it correctly reports the missing signal. A fault that lost video only after start-up would have pointed to the CCC resetting; this one doesn't.

## CCC module files

The CCC appears on the diagnostic bus as three modules, and each has its own file. All three answered in native mode as parts of the same 2010 unit.

| Address | Module | File (SHA-256 prefix) | Jobs | Part answering |
|---|---|---|---|---|
| 0x63 | CCC host (radio, drives, buttons) | `CCC_60.PRG` (`985B942D…`) | 85 | 9239231 |
| 0xA0 | CCC-A application unit (navigation and the screen image) | `CCCA60.PRG` (`7F7651DD…`) | 94 | 9239246 |
| 0x62 | CCC gateway (MOST/CAN, power board, fan) | `CCCG60.PRG` (`01BEFE17…`) | 105 | 9239242 |

**The CCC can draw its own test picture.** `CCCA60` has `STEUERN_TESTBILD_FARBFLAECHE` (arguments: red, green, blue) and `STEUERN_TESTBILD_SPEZIAL` (a test picture number). The PRG documents them badly (purpose "?"). BMW's own INPA test screen for the CCC-A, though, has a "display test picture" menu using the first job. Its keys F1–F5 send `255;0;0` (red), `0;255;0` (green), `0;0;255` (blue), `255;255;255` (white) and `0;0;0` (black). That menu also has a reset key; there is no separate "stop" job, so how the picture ends (CCC reset, ignition cycle or timeout) is unverified. The job uses `$2E WriteDataByCommonIdentifier`, so the script labels it do-not-run until a plan is approved.

What the test picture could show:
- **The colour appears on the CID:** the CCC's video output, the cable and the CID all work. The fault is in the CCC's normal display path: software, coding, or the application unit not starting its graphics. A new cable wouldn't help.
- **Nothing changes:** the cable and the CCC output are still both suspects, so the cable test is still needed.

**Read-only jobs worth having once the CCC is reachable** (none read yet):
- **Coding:** `C_FG_LESEN`, `C_CI_LESEN`, `C_C_LESEN` in all three files (stored VIN, coding index, coding data). This supports the roadmap's coding comparison.
- **Fault memory:** `FS_LESEN`, `IS_LESEN` on all three. Native mode read the host's faults: E1CF only, which CCC_60 describes as a MOST registry fault ("central registry is faulty"), not the "KOMBI sender failure" Klemme15 showed. The CCC-A reported none.
- **CCC-A:** `STATUS_AKTIVE_APPLIKATION` (which application is running), `STATUS_AUDIO`, `STATUS_MIXER`.
- **Gateway:** `STATUS_ALL_ADC_VALUES` (internal 1.5 / 1.8 / 3.3 / 5 / 8 V supplies and supply voltage), `STATUS_LUEFTER` (fan speed), `STATUS_PWB_TEMP` and `STATUS_FOT_TEMP` (power board and fibre-optic temperatures), `STATUS_MOST_CONFIG`, `STATUS_GATEWAY_MOST_DEVICES`, `STATUS_EXT_ILLUMINATION`.
- **Host:** `STATUS_DVD_TEMPERATURE`, `STATUS_DRIVE_CD`, `STATUS_DRIVE_DVD`.

**Never run on this project:**
- **Coding, flashing and resets:** all `C_*_SCHREIBEN` / `C_*_AUFTRAG` (coding writes), `SET_ENDE_CODIERUNG`, `SET_LOGISTIC_NR`, the `REQUEST_REMOTE_*` flash jobs, `GENERATE_FIB`, `SET_END_SWL`, `START_HIP_SW_LOADING`, `STEUERN_INTERNAL_RESET`, `STEUERN_RESET_CCC`, `STEUERN_RESET_HIP`, `STEUERN_BOOTMODE_HOST`, `STEUERN_RAD_ON`, `STEUERN_ZENTRALE_REGISTRY_SOLLKONFIGURATION` (overwrites the MOST default registry), `STEUERN_ABILITY_TO_WAKE`, `STEUERN_MOST_3DB`.
- **Stored data:** `SCHREIBEN_*` (address book, personal data, phone numbers).
- **Simulated sensors:** `STEUERN_PWB_TEMP` and `STEUERN_FOT_TEMP` (fake temperature readings), and `STEUERN_LUEFTER`.
- **Self-tests:** `SELBSTTEST_*` and `SYSTEMTEST_*`. They're routines, not reads, and test number values above 0 are development-only.

### Why the CCC "didn't answer" in EDIABAS mode

It was never asked. In both EDIABAS scans (16:55 and 17:01), every module that failed was marked "no response" in under 10 ms, and no module failed after actually waiting for an answer. A real non-answer takes 0.3–2 s, as native mode shows. The same instant failure hit modules that are certainly fitted and answered in native mode: the junction box (JBE), the driver seat module (SMFA), and all three CCC modules. The roof module (FZD) failed instantly at 16:55 and answered normally at 17:01. So Klemme15 appears to choose the modules it will query before the scan and skip the rest. This says nothing about the CCC's health. Klemme15 keeps no log that shows the reason.

The screenshots (all 29 reviewed 2026-12-13) agree with this. In EDIABAS mode the Readings page lists 15 modules with no head unit, JBE, FZD or seat module, and gives no reason. The Readings page runs one BMW job per row (Read, Watch, Auto-refresh), but only for modules in that list, so it can't reach the CCC. The Tests, Service, Coding and Expert pages haven't been opened or photographed. Check them for a way to pick an SGBD such as `CCCA60` directly before writing any code.

**Cause confirmed from Klemme15's source code** (2026-12-13, `src/Klemme15.Ediabas/EdiabasBackend.cs` and `src/Klemme15.Core/VehicleScanner.cs` on GitHub). Before a quick test in EDIABAS mode, Klemme15 sends one broadcast asking which modules are fitted. It then asks only the modules that answered: `if (_present is { } present && !present.Contains(ecu.Address) && !ecu.IsEngine) return null;`, which the scanner records as "no response". The CCC modules, JBE and SMFA didn't answer that broadcast, so they were never asked individually.

The reference set has no `D_0063.GRP` or `D_0062.GRP` (both reference sets on disk lack them). `D_MMI`, `D_CCC`, `D_MOSTGW` and `D_00A0` are present. Missing group files don't explain the pattern: the CID answered although `D_0073.GRP` is also missing, and the JBE was skipped although `D_0000.GRP` and `D_ZGM.GRP` are present.

## Reading the CCC directly (Klemme15 command line)

Klemme15's command-line tool (`cli\klemme15.exe` in the release zip) can run one named job from a named module file: `klemme15 job <sgbd> <job> [args] --ediabas <Ecu folder> --port COM3`. This doesn't go through the quick test's module list, so it should reach the CCC (unverified until tried). Arguments after the job name are joined with `;`.

**Safety:** the `job` command blocks only flashing, keys/immobiliser, mileage writes and key-module (CAS) writes. It does **not** block coding writes, actuator jobs or fault clearing, and it doesn't ask for confirmation (source: `src/Klemme15.Core/JobPolicy.cs`). Even listing jobs connects to the cable. Run only the commands below, copied exactly.

### Read-only plan (owner runs it)

Conditions: car stationary, parking brake on, outdoors or garage door open, **engine running** (keeps the supply near 14 V; the battery has a low-voltage history). Close the Klemme15 app first, since it holds the COM port. Run in Windows PowerShell.

```powershell
$k15 = "$env:USERPROFILE\Downloads\Klemme15-v0.99.54-win-x64\Klemme15-v0.99.54-win-x64\cli\klemme15.exe"
$ecu = "C:\gh\bmw-e90-ccc-research\private\Ecu"
$out = "C:\gh\bmw-e90-ccc-research\private\ccc-read-$(Get-Date -Format yyyyMMdd-HHmm).txt"
$jobs = @(
  'CCC_60 IDENT', 'CCCA60 IDENT', 'CCCG60 IDENT',                    # reachable? software versions
  'CCC_60 C_FG_LESEN', 'CCCA60 C_FG_LESEN', 'CCCG60 C_FG_LESEN',     # VIN stored in each part (7 characters)
  'CCC_60 C_CI_LESEN', 'CCCA60 C_CI_LESEN', 'CCCG60 C_CI_LESEN',     # coding index
  'CCC_60 FS_LESEN', 'CCCA60 FS_LESEN', 'CCCG60 FS_LESEN',           # fault memory (read only)
  'CCC_60 IS_LESEN', 'CCCA60 IS_LESEN', 'CCCG60 IS_LESEN',           # info memory (read only)
  'CCCA60 STATUS_AKTIVE_APPLIKATION', 'CCCA60 STATUS_LESEN_SYSTEM_AUDIO',
  'CCCG60 STATUS_ALL_ADC_VALUES', 'CCCG60 STATUS_LUEFTER', 'CCCG60 STATUS_PWB_TEMP',
  'CCCG60 STATUS_FOT_TEMP', 'CCCG60 STATUS_MOST_CONFIG', 'CCCG60 STATUS_GATEWAY_MOST_DEVICES'
)
foreach ($j in $jobs) {
  "===== $j" | Tee-Object -FilePath $out -Append
  $sgbd, $name = $j -split ' '
  & $k15 job $sgbd $name --ediabas $ecu --port COM3 2>&1 | Tee-Object -FilePath $out -Append
}
```

The output file is in `private/` because it contains the VIN. What to look at:
- **`C_FG_LESEN`:** compare each part's 7 characters with the last 7 of the car's VIN (shown in Klemme15's scan report). Another car's VIN means the unit was never coded to this car. Blank or default values mean it was never coded at all.
- **`STATUS_LESEN_SYSTEM_AUDIO`:** should say Logic7 / Top-HiFi for this car.
- **`STATUS_AKTIVE_APPLIKATION`:** shows whether the application unit is running an application at all.
- **`STATUS_ALL_ADC_VALUES`, `STATUS_LUEFTER` and the temperatures:** health of the CCC's internal supplies, fan and power board.
- **`CCC_60 FS_LESEN`:** the mileage and "diagnostic address" (which MOST device) for E1CF, the host's MOST registry fault ([results](klemme15-results.md#ccc-what-it-logged)).
- **`FS_LESEN` on CCC-A and the gateway:** any internal faults. The CCC-A's fault list has no video entries, so a clean result doesn't clear the picture.
- **`IS_LESEN`:** head unit resets ("device received reset"), MOST light events and their mileages. Compare with the CID's A46D (two head unit resets at 251,248 km).

`C_C_LESEN` (full coding data) needs a binary request buffer that NCS Expert builds. Leave the coding backup to NCS Expert.

### Test picture (draft plan, not approved)

Command, to be run only after the read-only results are reviewed and this plan is approved: `& $k15 job CCCA60 STEUERN_TESTBILD_FARBFLAECHE 255 0 0 --ediabas $ecu --port COM3` (red, the same values BMW's INPA uses).
- **Before:** car stationary, engine running (or battery on a charger). Phone video of the screen running. Read `CID_90 FS_LESEN` first and note A468.
- **Run once.** If `JOB_STATUS` isn't `OKAY`, stop; don't retry with other values.
- **Way out:** no stop job exists. Turn the ignition off, lock the car and let it sleep (at least 15 minutes) before trying again. Don't use the reset jobs.
- **After:** read `CID_90 FS_LESEN` and the CCC fault memories again (read only). Record whether a red screen appeared, and whether audio was affected.

### What others have found (online search, 2026-12-13)

- **Klemme15 docs and source** (GitHub, Expos-AI/Klemme15): explain the broadcast-based skip and the `job` command above. No issue has been filed about the CCC.
- **EdiabasLib** (uholeschak/ediabaslib) offers the same capability in its console tool `EdiabasTest.exe` (`-s <sgbd> -j "JOB#args#results" -p COM3 --ifh=STD:OBD`). It's not needed, since Klemme15 already wraps EdiabasLib.
- **Forums on used CCCs** (BimmerPost/E90Post; threads refuse automated reading, so this is from search summaries only):
  - A used CCC has to be coded to the car, in five parts (CGATE, CHOST, CAUD, CTUNE, CAPPL), using NCS Expert.
  - One owner reported no screen, sound or lights from a used unit until it was coded.
  - FSC (navigation unlock) codes tied to the donor's VIN block navigation.
  - No thread found confirms a fix for exactly "audio works, no picture". FSC reports describe a blocked navigation message, which implies a working screen, so a VIN mismatch alone may not explain a fully black screen. Our inference, not a finding.
- **Part 9239231:** no public listing found, so the unit's intended model and fitment can't be confirmed online. Check it in a BMW parts catalogue (ETK) or with a dealer.
- **Test picture:** no public report found of anyone using `STEUERN_TESTBILD_FARBFLAECHE`. The only evidence is BMW's INPA script.

## Coding the CCC: what's on disk (checked 2026-12-13)

The owner bought this CCC online, so it is not coded to this car. It's probably coded to its donor car, or blank if it's a remanufactured unit. The read-only plan's `C_FG_LESEN` will show which. Klemme15 can't code it: it limits coding to comfort modules and doesn't do VIN or vehicle-order coding. The usual tool is NCS Expert, coding the CCC parts (forum-reported: CAPPL, CHOST, CGATE, CAUD, CTUNE) from the car's vehicle order.

What the owner's INPA package contains (`private/INPA`, archives listed offline, nothing installed or run):
- **NCS Expert program:** yes. `03_Step_3/Archive/NCS_CFG.LZH`, build dated 2005-06-29.
- **Coding data:** **none.** `NCS_RUN.LZH` holds an empty `NCSEXPER\DATEN` folder (one `EMPTY.TXT`). No archive has an `E89` (E8x/E9x family) data set.
- **Coding programs (`cabi_prg.LZH`, April 2006, 297 files):** many modules, but none for the CCC parts. `E89X.PRG` (the chassis file NCS uses for this family) is in `SGBD_E90.LZH`.
- **`01_Step1/NFS`:** a 2003 installer, older than the E90.

**Conclusion:** the CCC can't be coded with what's on disk. Coding needs E89 coding data new enough to recognise a 2010-built unit, so data from 2010 or later. It probably also needs a newer NCS Expert than this 2005 build. Exact versions depend on the unit's software versions from the read-only plan (`IDENT`). The alternatives are a mobile coder, a remote coding service using the owner's cable, or a shop with ISTA. Any coding is a write: owner-run, engine off with a battery charger connected, backup first, under a written plan. An AI never sends it.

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

1. **Don't build the GUI workbench.** Five of its seven features either have no supporting job or aren't needed, and Klemme15 already reads the CID status jobs. No custom program is needed to reach the CCC: Klemme15's `job` command does it ([read-only plan](#read-only-plan-owner-runs-it)).
2. **No backlight actuation.** The owner has seen the backlight come on (see above), so `STEUERN_HELLIGKEIT` and `STEUERN_LCD_POWER` are not needed and stay unused.
3. **Revised 2026-12-13: the screen has never worked with the current CCC** (see [case study](case-study.md#interpretation-hypothesis-not-diagnosis)). That makes the CCC the leading suspect and the cable the least likely, so the order changes:
   1. **Reseat and inspect both connectors** ([LVDS inspection](lvds-inspection.md)). It's free, and the plugs have been disturbed several times.
   2. **Run the [read-only plan](#read-only-plan-owner-runs-it)** with Klemme15's `job` command: the stored VIN and coding index, the coded audio system, faults, and gateway health.
   3. **Run BMW's test picture, under an owner-approved plan.** A colour on the screen means the cable and video hardware are fine and the problem is the CCC's coding or software. No picture leaves the cable and the CCC output both possible.
   4. **Substitute the 61126935686 cable** if the test picture shows nothing, or if the CCC can't be reached reasonably soon. It's cheap, but it's now less likely to be the fix.

## Limitations

- The job descriptions come from a January 2006 PRG. A CID with software 0.17.231 might behave differently from what they say.
- The risk labels in the script are heuristics. Everything above was checked by reading each job's description, not by running it.
- Klemme15's ability to run individual jobs with arguments, and the EdiabasLib API, haven't been checked.
- A manual CCC reboot (holding both eject buttons and the volume knob) is a separate experiment. Record screen and audio behavior before and after.
