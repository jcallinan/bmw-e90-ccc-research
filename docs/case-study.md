# Case E90-001

## Owner-reported history
- Original CCC failed completely: no audio at all from the speakers.
- Several donor units were bought; none of them worked. The original unit was sent to a repair service in Romania in 2020 and was never returned.
- The current CCC (the 2010 unit) was the first to bring audio back. **The screen has never shown a picture with this unit** (owner, 2026-12-13).
- Historical rebooting and battery drain.
- Current donor plays FM and CD reliably through Logic7.
- Original 8.8-inch display lights with an even glow at power-up (no logo or image), then goes dark.

## Hypotheses
CID internal failure, interrupted power/control, LVDS fault, donor coding mismatch or CCC video subsystem failure. Working audio does not establish working video.

## Results

Every Klemme15 result from 13 December is collected in [Klemme15 results](klemme15-results.md): all six quick tests, freeze-frame data, and a fault timeline by mileage. That document corrects three points below.

### Scan 001 — 2026-12-13, Klemme15 0.99.54 native mode, read-only
Cable and setup: [cable test 001](cable-test-001.md). Full reports kept privately (contain VIN); not published.

| | Engine off (ignition on) | Engine running |
|---|---|---|
| Transport | D-CAN | D-CAN |
| Modules answering | 15 / 45 | 18 / 45 |
| CID (0x73) | No answer | Answered, 2 faults |
| Head unit (0x63) | Answered, 1 fault | Answered, 1 fault |
| Supply (DME, KL15 / KL87) | not read | 13.7 V / 14.5 V |

**Installed module identification** (Klemme15 notes these addresses are "pending validation on this model"):
- Head unit (CCC) 0x63: part 9239231, HW 00, CI 13, manufactured 2010-06-11.
- CCC application processor (CCCA) 0xA0: part 9239246, manufactured 2010-06-11.
- CID 0x73: part 9114361, HW 14, CI 00, manufactured 2005-09-19 (likely original to the car).
- Logic7 amplifier 0x37: part 9181745, no faults.
- ASK 0x3F and MOSTGW 0x62 did not answer in either scan despite working audio; likely a native-mode limitation, not a finding.

The installed head unit is not the documented spare (6 974 917) and its 2010 date postdates the car, consistent with the 2019 replacement or 2020 repair unit.

**Display-related faults:**

| Module | Code | Status | Meaning (BMW text via Klemme15) |
|---|---|---|---|
| CID | A468 | **Active** | Error in the video signal (*Fehler im Videosignal*). Module variant likely CID_90; on CID_87 the same code means external cable break. |
| CID | A46D | Stored | CID malfunction caused by head unit reset. |
| Head unit | E1CF | Stored | Shown as "KOMBI sender failure", a text from a different radio module. CCC_60's own text: **"Central registry is faulty"**, a MOST network fault: the devices found on the ring don't match the CCC's coded target configuration ([details](klemme15-results.md#ccc-what-it-logged)). |

Observation at time of scan: CID screen blank with engine running and A468 active.

**Other findings (context, not CCC):**
- Klemme15 groups CAS A0B2, EKPS and FZD supply faults as one past low-voltage event. The freeze frames show two events: the FZD entry is at 137,392 km, and the CAS and EKPS entries are at 251,576 km. The cluster's "Charge the battery" message is at today's odometer reading. Consistent with reported battery drain.
- Charging normal with engine running; battery warning lamp extinguished after start.
- DME readings at idle (16:04, ambient ~46 °F, oil ~117 °F): battery voltage 14.34 V; IBS-measured battery voltage 14.87 V (IBS responding); alternator target 15.1 V; alternator current 37 A. High target and current suggest a cold and/or depleted battery being recharged. The ~0.5 V difference between IBS and DME values is noted but unexplained (may be sampling, not a wiring drop). No state-of-charge or parked-current values available in native mode.
- Active: FZD A670 (rain/light sensor), JBE A6CF (AUC sensor), DSC C998 (wheel tolerance calibration), VGSG 54C6 (transfer case oil wear). Check Control: flat tyre (red), stability control, washer fluid, CC 77 (not identified; only the washer fluid message and the red tyre warning symbol were visible on the dash).
- Stored: DME 2A98/2A99 (camshaft position vs crankshaft), rear brake pad wear limit. DME lambda multiplicative adaptation about −8% both banks.
- Module presence varied between reads (CID absent engine-off; KOMBI and ZBE absent on a later re-read). Do not treat absence as failure.
- No faults cleared.

### Scan 002 — 2026-12-13, Klemme15 0.99.54 EDIABAS mode, read-only, engine running
Module description files: English SGBD/group files extracted from the owner's legacy EDIABAS 6.x reference set (April 2006) with 7-Zip into a private `Ecu` folder. No programs from that media were installed or run. Files are not published.

- Backend confirmed as EDIABAS (COM3). 15/45 then 16/45 modules answered, with exact variants and software versions.
- **CID: variant CID_90, part 9114361, HW 14, SW 0.17.231.** BMW text for A468 from CID_90: **"No LVDS signal"** (active). A46D: "Function error CID due to reset of head unit" (stored).
- **CID readings:** 12 V supply 14.18 V; circuit board 43 °C; backlight sensor 38 °C; backlight PWM 997; external (cluster) photo sensor 1, internal photo sensor 0.
- **Owner observation at the same time:** screen completely black in darkness, no visible backlight glow. The owner has previously seen a brief white flash at power-up.
- **Logic7 amplifier (AMP_60):** no faults; MOST light level "full luminous power"; 36 °C. This supports working audio delivery to the amplifier, not proof of complete MOST network health.
- **Head unit, CCCA, MOSTGW, ASK:** not queried in EDIABAS mode. Corrected 2026-12-13 after re-reading both EDIABAS reports: every module marked "no response" failed in under 10 ms, and none failed after actually waiting. That includes modules that are certainly fitted and answered in native mode (JBE, SMFA, all three CCC modules). The roof module (FZD) was skipped at 16:55 and answered at 17:01. Klemme15 appears to choose which modules to query before the scan; the CCC was never sent a request. This is a tool behaviour, not a CCC finding. It isn't the unverified-address flag (JBE and SMFA are marked verified), a head unit reset (that couldn't produce a sub-millisecond failure), or missing group files (CID answered without `D_0073.GRP`; JBE was skipped with `D_0000.GRP` present). Details: [CID job research](cid-job-research.md#why-the-ccc-didnt-answer-in-ediabas-mode).
- CAS A114 (ELV, steering lock communication) changed from stored to **active**. Not CCC-related, but a known E90 no-start risk.
- Also present in a native-mode scan at 16:49: MOSTGW answered (part 9239242, manufactured 2010-06-11, no faults).
- No faults cleared.

### Interpretation (hypothesis, not diagnosis)
The CID is powered, warm, communicating and reports **no LVDS signal** from the head unit, while the head unit logs no video fault and its audio path works. This establishes that the CID is not completely unresponsive; prioritize the **LVDS link (cable/connectors) or the CCC video output**.

Resolved (owner, 2026-12-13): at power-up the screen very obviously lights with an even glow, **no logo or image**, then goes dark. The backlight works, and the CID switches it off itself when no video arrives. PWM 997 is the brightness setting, not a measure of light output. No video reaches the CID at any point, even at start-up, so the suspects are the LVDS cable and connectors, or the CCC video output (including its coding or software).

A46D supports the reported head unit resets.

**Weighting after the owner's history (2026-12-13).** The screen has never worked with the current CCC, and the video cable was unplugged and refitted for each unit tried.
- **The CCC itself is now the leading suspect:** this unit's video output, or its coding or software. It is a 2010-built unit of unknown origin, fitted to a 2006 car, and the first unit that worked even for audio.
- **Connector seating or pins are a close second.** The plugs have been disturbed several times, and this is cheap to check.
- **A failed cable is the least likely.** It's a passive part that was untouched apart from the plugging. This assumes the screen worked with the original CCC before it died; to confirm.

The CID logged A468 at 247,072 km, against about 252,500 km now. Faults in five unrelated modules were all recorded within 24 km of that mileage, so it marks one shared electrical event. The owner confirms the memories weren't cleared and the car wasn't laid up then. This CCC was fitted at about 149,000 miles (about 239,800 km, owner estimate), roughly 7,300 km before that event, and it has never shown a picture. So the mileage doesn't date the video loss, and the event is unexplained. A468 has been active since, with its counter at the maximum of 255. Its freeze frame hasn't updated since 247,072 km.

The supply interruption at 251,576 km was a battery disconnect (owner). The CID's two head unit resets at 251,248 km came about 330 km earlier, so they were spontaneous, which matches the reboot history ([timeline](klemme15-results.md#fault-timeline-ediabas-freeze-frames)).

The CCC-A test picture and a read of the CCC's coding (stored VIN, `C_FG_LESEN`) are now the most informative next tests. Both need a way to address the CCC files directly.

Owner update: both LVDS ends may have been reseated years ago, but this is unverified. A new compatible cable is being considered as a controlled substitution; no purchase or test has occurred yet.

## Next steps
1. Inspect the LVDS cable and both connectors (CCC and CID) following [LVDS inspection](lvds-inspection.md), ignition off, battery handling per BMW procedure: seating, bent pins, corrosion, cable damage behind the dash.
2. Before buying a cable, try to reach the CCC directly (step 3): read its stored VIN and coding, then run the test picture under an approved plan. Then, if still needed, test with a known-good LVDS cable. The spare CCC isn't a useful comparison, since the owner reports the earlier donor units didn't work at all.
3. Get CCC readings in EDIABAS mode. Klemme15 skips 0x63/0xA0/0x62 before sending anything, so this needs a way to address `CCC_60`, `CCCA60` and `CCCG60` directly. The CCC-A can show BMW's red/green/blue/white/black test picture (`STEUERN_TESTBILD_FARBFLAECHE`). If the colour appears, the cable and the video hardware are fine, which would make a cable purchase unnecessary. See [CID job research](cid-job-research.md#ccc-module-files).
4. Repeat scan on a fully charged battery to check whether CID absence engine-off is repeatable.
5. Obtain a meter; measure parked current (roadmap "Verify sleep").
6. Outside CCC scope: check tyre pressures (flat tyre warning), rear brake pads, and monitor ELV (A114 active).

## Success criteria
Stable display, reliable factory audio, verified sleep behavior and reproducible documentation.
