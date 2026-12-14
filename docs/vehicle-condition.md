# Vehicle condition snapshot (E90-001)

**Date:** 2026-12-13
**Vehicle:** 2006 BMW 325xi (E90), N52 engine, xDrive, CCC Professional with 8.8-inch CID, Logic7
**Method:** six read-only scans with Klemme15 0.99.54 over a K+DCAN cable: four in native mode (one kept only in Klemme15's history), two in EDIABAS mode. All results: [Klemme15 results](klemme15-results.md). Scans covered ignition on with the engine off, and the engine running at idle. Supporting detail is in the [case study](case-study.md).
**Limits:** no faults were cleared and nothing was written. No physical inspection, test drive or electrical measurement has been done yet. Each module's fault memory may hold faults from years ago. "Stored" means logged at some point, not necessarily present now. Background ("shadow/info") entries are listed only where they add context. The VIN, mileage and registration date are withheld.

## Overall
The car starts, idles smoothly, charges normally and has normal temperatures. Most faults are stored history consistent with a past low-voltage event. **Six faults are active now**:
- the display/video fault this project is about
- the steering lock
- stability control calibration
- the transfer case oil wear counter
- the rain/light sensor
- the AUC (air quality) sensor

Two **safety items** need physical checks before the car is driven normally: the tyres and the rear brakes.

## Summary by system

| System | Status | Key evidence |
|---|---|---|
| Tyres / wheels | **Check now** | Red "Flat tyre" warning showing; DSC C998 active (wheel tolerance calibration) |
| Brakes | **Check soon** | DSC 5F13 stored: rear pads at wear limit |
| Steering lock (ELV) | **Watch** | CAS A114 went from stored to **active** during the session; A116 stored |
| Display / iDrive (project) | **Fault** | CID A468 active: "No LVDS signal"; screen black |
| Audio / MOST | Good | Logic7 amplifier fault-free, MOST light at full power, FM/CD audio works |
| Charging | Good | 14.3–14.9 V running; alternator responding |
| Battery | **Unknown** | Past low-voltage event logged; high charge demand at idle; parked current not yet measured |
| Engine | Runs well; **watch** | Warm idle 663 rpm, coolant 190 °F; camshaft timing faults stored; fuel trims about −8 % |
| Transfer case (xDrive) | **Service due** | VGSG 54C6 active: transfer case oil wear |
| Body / comfort | Minor faults | Rain/light sensor and AUC sensor active; Comfort Access antenna stored |
| Telematics | Not functional | Expected, see below |

## Details

### Safety
- **Tyres.** The red flat tyre warning (Check Control 63) shows on the dash, and DSC C998 is active. The flat tyre monitor uses wheel speed, so a tyre change, a pressure difference or an unreset system can all trigger it. **Check all four pressures cold against the door-jamb placard.** If pressures are correct, inspect for damage and verify the monitor type and initialization procedure before resetting. That's a normal owner function on these cars, but it hasn't been done yet.
- **Rear brakes.** The DSC has logged the rear pad wear sensor at its limit (5F13). Inspect the pads and rotors. Replace the wear sensor along with the pads.
- **Steering lock (ELV).** CAS A114 reports a communication or line fault to the electric steering lock. It became active during this session. A failed ELV is a well-known E90 problem and can stop the car from starting. Arrange diagnosis of the active fault; if a "steering lock" message or a no-start appears, the ELV is the first suspect. Older history includes a "steering lock engaged" message and A116 (ELV abort).

### Infotainment (this project's focus)
- **CID (display), CID_90:** powered at 14.2 V, warm (board 43 °C), communicating, and reporting **A468 "No LVDS signal"** (active). A46D (stored) records a CID fault caused by the head unit resetting. The screen is completely black.
- **CCC (head unit):** a 2010-built replacement unit, likely from the 2019–2020 repair history. It reports only one stored fault, E1CF. Klemme15 labelled it "instrument cluster sender failure"; the CCC's own file calls it a MOST registry fault ("central registry is faulty"). It doesn't log a video fault. It hasn't been reached in EDIABAS mode yet.
- **Audio:** Logic7 amplifier is fault-free, MOST ring light at full power, and FM/CD play. The tested audio path works; complete MOST health is not established.
- **Assessment:** the problem is most likely in the **LVDS video link** (cable or connectors) or the **CCC's video output**, as initial test priorities; CID receiver and backlight faults remain possible. Next step: [LVDS inspection](lvds-inspection.md).

### Electrical and battery
- **Charging is healthy:**
  - battery 14.3 V (DME) and 14.9 V (battery sensor)
  - alternator target 15.1 V
  - battery warning light goes out after start
- **The battery has a history of going low:**
  - Klemme15 groups CAS A0B2, EKPS 62A8 (terminal 30 break) and FZD 9444 (undervoltage) as one past low-voltage event. The freeze frames show two: FZD 9444 at 137,392 km, and CAS A0B2 with EKPS 62A8 (11.5 V) at 251,576 km.
  - The cluster history includes "Charge the battery" at today's odometer reading, so the battery went low recently.
  - At idle the alternator delivered 37 A with a raised target voltage, consistent with a depleted or cold battery taking charge.
- **Not yet known:** whether the battery is weak, or whether something stays awake and drains it after the car is locked. The head unit is a candidate (A46D, history of reboots). It needs a parked-current measurement with a clamp meter (Klemme15's Battery drain finder covers the procedure). Battery age and capacity haven't been recorded.

### Engine (N52, DME MSV70)
- Idles smoothly; temperatures normal (coolant 190 °F, oil warming normally).
- **2A98 / 2A99 stored:** intake and exhaust camshaft position relative to the crankshaft outside the expected range. On the N52 these usually relate to the VANOS system: solenoids, oil level and condition, or timing. Not active now.
- **Fuel trim adaptation about −8 % on both banks:** the DME is consistently removing fuel, meaning the engine runs slightly rich before correction. It isn't a fault yet. Worth mentioning at the next service together with the camshaft codes.
- Engine oil level and service history haven't been checked as part of this project.

### Drivetrain (xDrive)
- **VGSG 54C6 active: "oil wear".** This is the transfer case's internal oil wear counter. It's commonly addressed with a transfer case fluid change followed by a counter reset, which is a service function and a write, so it hasn't been done. Klemme15 reads the transfer case as functional: "2 clutch ready for use", no error detected.

### Body and comfort
- **FZD A670 (active):** rain/light/condensation sensor at the mirror. Automatic wipers and headlights may not work properly. The FRM has a related background entry (rain/light sensor signal implausible).
- **JBE A6CF (active):** AUC sensor (automatic air recirculation). Minor.
- **PGS A08C / A097 (stored):** Comfort Access antenna fault and wake-up timeouts. Check whether keyless entry works on every door.
- **Lights:** the footwell module has background entries for several left-side lamps and the right low beam. These may be old bulb failures or from the low-voltage event. **Do a walk-around light check** (indicators, brake lights including the third light, reversing and tail lights, low beams).
- Washer fluid low (Check Control 164).

### Telematics
- The telephone/telematics module logs network and communication faults, and the cluster showed "Emergency call system failed". Original BMW Assist used 2G mobile networks, which have since shut down, so this is expected and not a repair item.

### Modules that didn't answer
About 27 of the 45 modules Klemme15 probes didn't answer. Most aren't fitted to this car (adaptive cruise, active steering, convertible top, satellite radio and others). Some answered in one scan but not another (CID with engine off, KOMBI, ZBE, and the CCC parts in EDIABAS mode). **Don't treat a missing answer as a failed module.**

## Recommended actions (priority order)
1. **Tyre pressures** and a visual check of the tyres. Reset the flat tyre monitor if the pressures are correct.
2. **Rear brake pads and wear sensor.**
3. **Recharge the battery fully** with an appropriate charger before further tests. Record battery age and capacity from its label.
4. **Walk-around light check.**
5. **LVDS cable and connector inspection** (project next step).
6. **Parked-current test** with a clamp meter, to rule a drain in or out.
7. At the next service: transfer case fluid, VANOS and camshaft codes, fuel trims, rain/light sensor.
8. Monitor the ELV (steering lock). Plan for it if no-start symptoms appear.

All findings come from scan data and are hypotheses until physically confirmed.
