# Research roadmap

| Status | Task | Acceptance criteria |
|---|---|---|
| Done | Locate existing K+DCAN cable | Found; FTDI VID/PID 0403/6001 on COM3 ([test 001](docs/cable-test-001.md)) |
| Done | Install Klemme15 | Installed 0.99.54, demo and vehicle scan work; release checksum not yet verified |
| Done | Document spare CCC | Record non-identifying hardware revisions |
| Done | Early E90 transport | D-CAN confirmed on this 2006 car ([case study](docs/case-study.md)) |
| Ready | CID power and LVDS | CID powered (14.2 V), reports "No LVDS signal"; inspect LVDS cable and connectors ([guide](docs/lvds-inspection.md)) |
| Done | CID job inventory (offline) | CID_90.PRG decoded: 46 jobs, display read and actuator jobs identified, do-not-run list recorded ([CID job research](docs/cid-job-research.md)) |
| Done | Read CID display status | Klemme15 EDIABAS readings 16:57: backlight PWM 997/20000 (dark ambient), 14.175 V, terminal R on ([results](docs/cid-job-research.md#readings-already-taken-2026-12-13-1657)) |
| Done | CID backlight check | Owner: screen lights up briefly at power-on, then goes dark. Backlight works; no actuator test needed |
| Done | CID start-up behaviour | Owner: even glow, no logo or image, then dark. No video reaches the CID even at start-up; suspects are cable/connectors and CCC video output |
| Research | EDIABAS mode | Working for CID and most modules. The quick test skips the CCC (0x63/0xA0/0x62), JBE and SMFA because they don't answer Klemme15's presence broadcast (confirmed in its source). `klemme15 job CCCA60 <JOB>` addresses them directly ([read-only plan](docs/cid-job-research.md#reading-the-ccc-directly-klemme15-command-line)) |
| Done | Review all Klemme15 results | Six quick tests, freeze frames and readings collected; E1CF corrected to a MOST registry fault; A468's mileage (247,072 km, a five-module event) is after this CCC was fitted (~239,800 km), so it doesn't date the video loss; two spontaneous head unit resets at 251,248 km ([results](docs/klemme15-results.md)) |
| Ready | Read CCC identity, stored VIN, audio coding, faults, info memory, gateway health | Owner charges the battery, then runs the read-only plan; output saved to `private/`; stored VIN compared with the car's; E1CF device address and mileage recorded |
| Planned | CCC test picture | Once the CCC-A is reachable: owner-approved plan for BMW's INPA test picture (`STEUERN_TESTBILD_FARBFLAECHE` 255;0;0), exit method confirmed first. A colour on the CID clears the cable and video hardware |
| Ready (after reseat) | Read CCC coding and compare with vehicle order (read-only). Priority raised: the screen has never worked with this CCC | CCC reached in EDIABAS mode; CCC identification, software version, coding data and stored VIN read; vehicle order (FA) read from CAS/FRM; offline comparison recorded; original coding backed up. No writes. |
| Planned | CCC coding (owner bought the unit online, so it is not coded to this car) | Reviewed plan: NCS Expert with E89 coding data from 2010 or later (the owner's INPA package has none; [details](docs/cid-job-research.md#coding-the-ccc-whats-on-disk-checked-2026-12-13)) or a specialist/remote coder; charger connected, engine off; backup first; owner performs any write |
| Ready (after CCC test picture) | Substitute LVDS cable | Verify 61126935686 against VIN and connectors; test temporary routing; record screen and A468 before/after. Deferred behind the CCC checks unless the CCC can't be reached soon |
| Planned | CCC video output | If cable and coding check out: specialist test/repair of CCC video output, or compatible known-good CCC |
| Planned | Bench harness | Reviewed pinout, fused supply, current limit |
| Planned | AI diagnostic analysis | Offline, read-only analysis of sanitized logs |
| Planned | Restore display | Stable 8.8-inch display and audio |
| Planned | Verify sleep | Measure standby current after sleep |
| Planned | Digital audio | Confirm compatible MOST interface |

Pending: verify release checksum; select project license with maintainer; document actual diagnostic cable photos.

No firmware flashing until hardware, recovery plan and stabilized supply are validated.
