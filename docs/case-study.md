# Case E90-001

## Owner-reported history
- Original CCC failed; multiple donor units were tried.
- Replacement purchased in 2019; repair service ordered in 2020, completion unverified.
- Historical rebooting and battery drain.
- Current donor plays FM and CD reliably through Logic7.
- Original 8.8-inch display briefly flashes white then goes dark.

## Hypotheses
CID internal failure, interrupted power/control, LVDS fault, donor coding mismatch or CCC video subsystem failure. Working audio does not establish working video.

## Results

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
| Head unit | E1CF | Stored | KOMBI sender failure. |

Observation at time of scan: CID screen blank with engine running and A468 active.

**Other findings (context, not CCC):**
- Klemme15 groups CAS A0B2, EKPS and FZD supply faults as one past low-voltage event; cluster history includes "Charge the battery". Consistent with reported battery drain.
- Charging normal with engine running; battery warning lamp extinguished after start.
- DME readings at idle (16:04, ambient ~46 °F, oil ~117 °F): battery voltage 14.34 V; IBS-measured battery voltage 14.87 V (IBS responding); alternator target 15.1 V; alternator current 37 A. High target and current suggest a cold and/or depleted battery being recharged. The ~0.5 V difference between IBS and DME values is noted but unexplained (may be sampling, not a wiring drop). No state-of-charge or parked-current values available in native mode.
- Active: FZD A670 (rain/light sensor), JBE A6CF (AUC sensor), DSC C998 (wheel tolerance calibration), VGSG 54C6 (transfer case oil wear). Check Control: flat tyre (red), stability control, washer fluid, CC 77 (not identified; only the washer fluid message and the red tyre warning symbol were visible on the dash).
- Stored: DME 2A98/2A99 (camshaft position vs crankshaft), rear brake pad wear limit. DME lambda multiplicative adaptation about −8% both banks.
- Module presence varied between reads (CID absent engine-off; KOMBI and ZBE absent on a later re-read). Do not treat absence as failure.
- No faults cleared.

### Interpretation (hypothesis, not diagnosis)
The CID is powered, communicating and actively reporting a bad or missing video input, while the head unit logs no video fault. This weakens "CID dead" and points toward the **LVDS link (cable/connectors) or the CCC video output**. CID input-stage failure is not excluded. A46D supports reported head unit resets.

## Next steps
1. Inspect LVDS cable and both connectors (CCC and CID) with ignition off, per vehicle-specific procedure.
2. Set up Klemme15 EDIABAS mode for CCC/CID readings and fuller fault memory (native mode only offers DME readings).
3. Repeat scan on a fully charged battery to check whether CID absence engine-off is repeatable.
4. Obtain a meter; measure parked current (roadmap "Verify sleep").

## Success criteria
Stable display, reliable factory audio, verified sleep behavior and reproducible documentation.
