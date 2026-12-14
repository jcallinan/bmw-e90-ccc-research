# Klemme15 results, 13 December 2026 (E90-001)

All Klemme15 data from the first diagnostic session, in one place: six quick tests, the readings pages, and the freeze-frame data stored with each fault.

Nothing was cleared and nothing was written. The reports and screenshots contain the VIN and stay in `private/`. The fault texts marked "EDIABAS" come from each module's own BMW description file. Native-mode texts are Klemme15's best guess at the module type, and one of them turned out to be wrong (E1CF, below).

The CCC (head unit) hasn't been read in EDIABAS mode yet. That's the [read-only plan](cid-job-research.md#read-only-plan-owner-runs-it).

## Sessions

| Time | Mode | Engine | Modules answering | Saved report | Notes |
|---|---|---|---|---|---|
| 15:47 | Native (D-CAN) | Off, ignition on | 15 / 45 | Yes | Full VIN read |
| 15:52 | Native | Running | 18 / 45 | Yes | Odometer 252,504 km; dash messages and cluster warning history; VIN not read |
| 16:04 | Native readings | Running | — | Screenshots | Engine (DME) battery, alternator, fuel trim and temperature values |
| 16:47 | Native | Running | not recorded | **No** (Klemme15 history only) | 14.6 V; CID A468/A46D present |
| 16:49 | Native | Running | 15 / 45 | Yes | 14.7 V; the only scan where the MOST gateway answered |
| 16:55 | EDIABAS | Running | 15 / 45 | Yes | Module variants and software versions; freeze frames |
| 16:57 | EDIABAS readings | Running | — | Screenshots | CID display status; amplifier, iDrive controller, transfer case and CAS values |
| 17:01 | EDIABAS | Running | 16 / 45 | Yes | Same as 16:55; roof module (FZD) also answered |

## Which modules answered

`F` answered with faults, `OK` answered with none, `Err` began answering but the fault read got no reply within about 2 s, `·` no answer. For 16:47 only Klemme15's history is available: `A` means the module's part number was recorded, and `·` there means only that it wasn't.

| Module | Address | 15:47 | 15:52 | 16:47 | 16:49 | 16:55 | 17:01 |
|---|---|---|---|---|---|---|---|
| **CCC host** | 0x63 | F | F | · | F | · | · |
| **CCC-A (application unit)** | 0xA0 | OK | OK | A | OK | · | · |
| **CCC gateway (MOSTGW)** | 0x62 | Err | Err | · | OK | · | · |
| **CID (display)** | 0x73 | Err | F | A | F | F | F |
| **Logic7 amplifier** | 0x37 | OK | OK | A | OK | OK | OK |
| iDrive controller (ZBE) | 0x67 | OK | OK | A | OK | OK | OK |
| Engine (DME) | 0x12 | F | F | A | F | F | F |
| Stability control (DSC) | 0x29 | F | F | A | · | F | F |
| Airbag (ACSM) | 0x01 | OK | OK | · | OK | OK | OK |
| Car access system (CAS) | 0x40 | F | F | · | F | F | F |
| Instrument cluster (KOMBI) | 0x60 | Err | F | · | Err | F | F |
| Footwell module (FRM) | 0x72 | OK | OK | A | OK | OK | OK |
| Junction box (JBE) | 0x00 | F | F | A | Err | · | · |
| Climate control (IHKA) | 0x78 | OK | OK | · | Err | OK | OK |
| Fuel pump (EKPS) | 0x17 | Err | OK | A | OK | OK | OK |
| Roof module (FZD) | 0x56 | F | F | A | Err | · | F |
| Transfer case (VGSG) | 0x19 | F | F | · | Err | F | F |
| Comfort access (PGS) | 0x27 | F | Err | A | F | F | F |
| Telephone (TEL) | 0x36 | Err | Err | · | OK | OK | OK |
| Driver seat (SMFA) | 0x6D | Err | OK | A | OK | · | · |
| Cruise control (LDM) | 0x1C | OK | OK | A | OK | OK | OK |

The other 24 addresses never answered. Most of those modules aren't fitted to this car.

- **Native mode:** fitted modules came and went between scans. For example, the DSC didn't answer at 16:49 and the CID didn't answer with the engine off. A missing answer isn't a failed module.
- **EDIABAS mode:** the CCC, JBE and SMFA were never asked. Klemme15 queries only modules that answer its opening broadcast ([details](cid-job-research.md#why-the-ccc-didnt-answer-in-ediabas-mode)).
- **The CCC host answered in three of the four native scans.** The CCC-A answered in all four. The gateway answered only at 16:49.

## Display chain

### Identification

| Module | Part | HW | SW | Coding index | Made | Variant / supplier |
|---|---|---|---|---|---|---|
| CCC host 0x63 | 9239231 | 00 | not read | 0x13 | 2010-06-11 | native only |
| CCC-A 0xA0 | 9239246 | 00 | not read | 0x00 | 2010-06-11 | native only |
| CCC gateway 0x62 | 9239242 | 00 | not read | 0x00 | 2010-06-11 | native only |
| CID 0x73 | 9114361 | 14 | 0.17.231 | 0 | 2005-09-19 | CID_90, Alpine |
| Logic7 amplifier 0x37 | 9181745 | D6 | 0.9.114 | 3 | 2005-09-16 | AMP_60, Harman Kardon |
| iDrive controller 0x67 | 9122027 | 04 | 0.18.33 | 0 | 2005-03-18 | ZBEH87, Alps |

All three CCC modules return extra identification bytes after the date:
- They share the same four-byte value (`A7 92 52 19`). With the shared build date, that fits one physical unit.
- They contain what look like further part numbers: 9169165 for the host, 9169167 for the CCC-A and 9169166 for the gateway.
- They end in text strings: `0202G500202G50F54RA`, `02026C002026C0F54AA` and `0202G400202G40F540A`.

What these bytes mean is unconfirmed. `IDENT` in EDIABAS mode should decode them.

### CID: what it logged

| Code | State | EDIABAS text | Freeze frame |
|---|---|---|---|
| A468 | **Active** | No LVDS signal | 247,072 km; occurrence counter 255 (its maximum); outside 18.5 °C; LCD 27 °C; highest LCD temperature ever 97 °C; LCD lighting time 14,347,389 s |
| A46D | Stored | Function error CID due to reset of head unit | 251,248 km; 2 occurrences; outside 16 °C; LCD 19 °C; highest LCD temperature ever 97 °C; LCD lighting time 14,765,033 s |

**What the CID didn't log.** CID_90's own fault list has these, and none were present:
- A469 "internal electronics problem"
- A46A "overtemperature switch-off"
- A46B "voltage supply not correct"
- A46C "energy saving mode active"
- E5C4/E5C7 K-CAN errors

The CID also reported no info-memory entries. Its info memory would hold 9383 "CCFL open lamp detection" (backlight lamp), 9382 "EEPROM checksum error" and two temperature-sensor faults. Klemme15 reported info entries for eight other modules in the same scans, so the CID's info memory is most likely empty rather than unread.

**CID readings, 16:57 (EDIABAS, engine running):**
- Terminal R: 1
- Backlight PWM: 997
- LCD temperature, raw AD value: 242
- Light sensors: external (cluster) 1, internal 0
- Backlight temperature: 38 °C
- Circuit board temperature: 43 °C
- Supply: 14.175 V

**Lighting-time counter.** Between the two freeze frames it advanced 417,644 s (116 h) over 4,176 km, an average of 36 km/h. That is ordinary driving time. The screen shows no picture, so the counter probably measures time the CID is switched on, not light it emits.

**Highest LCD temperature (97 °C).** This is a lifetime peak, probably sun load. No overtemperature fault is stored.

**Conclusion:** as far as its own diagnostics can tell, the CID is healthy. Its one complaint is that no LVDS video arrives.

### CCC: what it logged

**Host (0x63): one stored fault, E1CF, in every scan where it answered.** Its status byte is 0x20 (stored, not present now). Native mode returns no freeze frame.

**Correction: E1CF isn't a "KOMBI sender failure".** Klemme15 took that text from RAD1, a different radio module ("most likely"). The CCC's own files describe it differently:
- **CCC_60:** "Central registry is faulty (Error_Registry_New)"
- **CCCG60 (gateway), same fault as E18F:** "central Registry does not match with debit configuration"

"Debit configuration" is a literal translation of *Sollkonfiguration*, the target configuration. This is a MOST network fault. The CCC is the ring's master. It keeps a registry of the devices it finds on the ring, and compares it with the set of devices it expects. That expected set comes from the CCC's coding.

So this fault fits a CCC coded for a car with different MOST equipment. It could also be a one-off entry from a unit being swapped. It doesn't by itself explain the missing video.

E1CF's freeze frame includes a "diagnostic address", which names the device involved, and a mileage. `CCC_60 FS_LESEN` in the read-only plan will return both.

**The host's fault list also includes A3D6/A3D8, "no CAN-connection to LVDS".** These are the host's check on its own LVDS output chip, and neither is stored. It is weak evidence that the host can still reach that chip. It doesn't show that video leaves the unit.

**CCC-A (0xA0): no faults in four scans.** The CCC-A's fault list covers navigation (GPS, gyro, speed signal), online services and voice control. It has no graphics or video-output entries. A clean CCC-A fault memory says nothing about the picture.

**Gateway (0x62):** answered once, with no faults. Not yet read in EDIABAS mode.

### Amplifier and MOST ring (16:57)

- **Logic7 amplifier (AMP_60):**
  - no faults
  - 36 °C
  - MOST light level "full luminous power"
  - wake-up status "ECU has woken up"
  - ability to wake: off
- **Telephone module info memory:** MOST communication entries, all at 134,360–166,472 km. These are history, and older than the current CCC record:
  - 930A "input light switches off suddenly": 232 times
  - 930B "device does not respond although partner exists": 255 times
  - 9310 "receiver did not accept message": 64 times
  - 9308 "device received reset": 69 times

## Fault timeline (EDIABAS freeze frames)

The freeze frames give the mileage at which each fault was recorded. Entries showing 524,280 km (FRM, ZBE) are a placeholder for "no valid mileage" and are left out.

| Mileage (km) | Module and code | What |
|---|---|---|
| 134,360–166,472 | TEL info | MOST communication entries (above) |
| 137,392 | FZD 9444 info | Undervoltage |
| 226,064–228,264 | LDM info | Cluster message, CPU, shut down by brake module |
| 228,320–242,584 | CAS info | Transponder, steering lock, wake-up sources |
| **247,072** | **CID A468**, DSC 5F13, DSC C998, VGSG 54C6 | No LVDS signal; rear pad wear; wheel tolerance; transfer case oil wear |
| **247,096** | CAS A114, FZD A670 | Steering lock communication; condensation sensor |
| 247,608 | KOMBI A554 | Telephone alive message missing |
| 248,384 | PGS A08C | Comfort access antennas (22 times) |
| **251,248** | **CID A46D** | Head unit reset seen by the CID (2 times) |
| 251,312 | PGS A097 | Comfort access wake-up, no response |
| **251,576** | CAS A0B2, EKPS 62A8, DSC 5EBA, DSC 94BB | Battery disconnect (owner): CAS supply fault; terminal 30 interrupted (11.5 V); steering angle sensor lost its centre |
| 251,832 | CAS A116 | Steering lock abort |
| 252,192 | DME 2A99, 2A98 | Camshaft/crankshaft correlation, cold engine (oil 15 °C) |
| 252,216–252,488 | Cluster | Flat tyre warning, 37 times |
| ~252,500 (current) | Cluster | Charge the battery, key battery low, steering lock, emergency call failed |

Reading the timeline:
- **247,072 km: one event hit five unrelated modules, cause unknown.** Six faults (CID, DSC, transfer case, CAS, roof module) were all recorded within 24 km of each other. The owner confirms the fault memories weren't cleared and the car wasn't laid up around then (2026-12-13). That leaves two readings:
  - **Something electrical happened at 247,072 km** that the owner may not have noticed: a flat battery, jump start or battery work, perhaps fitting this CCC. A468 may then have started at that point. That would fit "the screen has never worked with this unit", if this CCC was fitted around then.
  - **These modules store the latest occurrence, not the first.** In that case the mileage says nothing about when the fault started.

  The owner estimates this CCC was fitted at about 149,000 miles (about 239,800 km). That's roughly 7,300 km **before** 247,072 km, and the screen has never worked with this unit. So "No LVDS signal" was very likely occurring before 247,072 km, which rules out the first reading for the CID. **The mileage doesn't date the video loss.** The CID's freeze frame isn't refreshed on every occurrence either. A468 is active at every start, yet its frame still shows 247,072 km, not today's mileage. The frame may stop updating once the counter reaches 255. The shared event at 247,072 km remains unexplained, and it isn't needed to explain the display fault.
- **251,576 km: battery disconnect (owner confirmed).** It explains the CAS supply fault, the fuel pump's terminal 30 break, and the steering angle sensor losing its centre.
- **251,248 km: the head unit reset twice on its own.** These resets are about 330 km before the battery disconnect, so the disconnect doesn't explain them. They fit the reported history of head unit reboots. The CCC's own info memory (`CCC_60 IS_LESEN`, now in the read-only plan) should list its resets with mileages.
- **Klemme15's "past low-voltage event" mixes two eras.** The FZD undervoltage entry is at 137,392 km. The CAS and fuel pump supply entries are at 251,576 km.
- **The battery warnings are recent.** "Charge the battery" and "key battery low" were logged at about 156,899 mi, which is today's odometer reading. They may date from this session's engine-off scan. Charge the battery before the next session.
- **Fault states that changed during the session:**
  - CAS A114 went from stored (15:47, 15:52) to active (16:49 onward).
  - FZD A670 went from active (15:47, 15:52) to stored (17:01).
- **Klemme15's "Health over time" notes at 16:49 are artifacts.** It reported "5 gone, 3 new", but the "gone" faults belong to modules that didn't answer that scan (DSC, JBE, FZD), and the "new" ones belong to modules missing from the 16:47 scan. Nothing was cleared.

## All faults read

Main fault memory only. Background (info) entries are summarized above or in [vehicle condition](vehicle-condition.md).

| Module | Code | State | Text | Mileage | Count |
|---|---|---|---|---|---|
| CID | A468 | Active | No LVDS signal | 247,072 | 255 |
| CID | A46D | Stored | Function error CID due to reset of head unit | 251,248 | 2 |
| CCC host | E1CF | Stored | Central registry faulty / doesn't match target configuration (MOST) | not read | — |
| DME | 2A99 | Stored | Crankshaft – exhaust camshaft correlation (P1553) | 252,192 | 2 |
| DME | 2A98 | Stored | Crankshaft – intake camshaft correlation (P1554) | 252,192 | 1 |
| DSC | C998 | Active | Wheel tolerance comparison below −5 % | 247,072 | 255 |
| DSC | 5F13 | Stored | Rear brake pad wear limit | 247,072 | 1 |
| DSC | 5EBA | Stored | Steering angle signal invalid, centre unknown | 251,576 | 3 |
| DSC | 94BB | Stored | Steering angle sensor comparator dropout | 251,576 | 2 |
| CAS | A114 | Active (from 16:49) | Steering lock communication error | 247,096 | 255 |
| CAS | A0B2 | Stored | CAS supply fault | 251,576 | 2 |
| CAS | A116 | Stored | Steering lock abort | 251,832 | 4 |
| KOMBI | A554 | Stored | Telephone alive message | 247,608 | — |
| FZD | A670 | Active → stored | Condensation (misting) sensor | 247,096 | 3 |
| VGSG | 54C6 | Active | Transfer case oil wear | 247,072 | 255 |
| PGS | A08C | Stored | Comfort access antennas | 248,384 | 22 |
| PGS | A097 | Stored | Comfort access wake-up, no response | 251,312 | 1 |
| JBE | A6CF | Active | AUC (air quality) sensor | native only | — |

## What this changes

- **Unchanged:** the CID is healthy and receives no video. The suspects remain the CCC's video output (including its coding and software), the connectors, and the cable.
- **New:** the CCC's only fault is a MOST configuration mismatch. The CCC compares the ring against a coded device list, so this makes the coding read more valuable. The read-only plan already reads the stored VIN, the coding index, the fault memory and the gateway's MOST configuration. It now also reads the info memory of all three CCC modules (`IS_LESEN`). CCC_60's info memory can show head unit resets and MOST light events, with mileages.
- **New:** the CCC-A's clean fault memory doesn't clear its video output. Its fault list has no video entries.
- **New:** the head unit reset twice by itself at 251,248 km, not during battery work. That's a second sign of CCC instability, alongside the reboot history.
- **Corrected:**
  - E1CF isn't a cluster fault.
  - The "single low-voltage event" is two events far apart. The later one was a battery disconnect.
  - A468's mileage marks an event shared with four other modules, not the start of the video loss. This CCC was fitted about 7,300 km earlier.

## Owner answers and open questions

1. Fault memories cleared, or car laid up, around 247,000 km? **No** (owner, 2026-12-13).
2. What happened around 251,200–251,600 km? **Battery disconnect** (owner, 2026-12-13). It accounts for the 251,576 km entries, but not the head unit resets at 251,248 km.
3. When was the current CCC fitted? **Maybe about 149,000 miles (about 239,800 km)** (owner estimate, 2026-12-13), before the 247,072 km event.
4. Open: did the screen ever work with the original CCC?

## Limitations

- **Native-mode fault texts:** they use Klemme15's guess at the module variant. E1CF shows the guess can be wrong. EDIABAS texts come from the module's own file, but the CCC hasn't been read that way yet.
- **Freeze-frame mileage:** it isn't confirmed whether each module stores the first or the latest occurrence.
- **Screenshot values:** the readings at 16:04 and 16:57 were transcribed from screenshots.
- **The 16:47 scan:** it survives only as a one-line entry in Klemme15's history file.
