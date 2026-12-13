# Research roadmap

| Status | Task | Acceptance criteria |
|---|---|---|
| Done | Locate existing K+DCAN cable | Found; FTDI VID/PID 0403/6001 on COM3 ([test 001](docs/cable-test-001.md)) |
| Ready | Install Klemme15 | Installed 0.99.54, demo and vehicle scan work; release checksum not yet verified |
| Ready | Document spare CCC | Record non-identifying hardware revisions |
| Done | Early E90 transport | D-CAN confirmed on this 2006 car ([case study](docs/case-study.md)) |
| Research | Read vehicle order and CCC coding | Preserve original read-only backups |
| Ready | CID power and LVDS | CID powered (14.2 V), reports "No LVDS signal"; inspect LVDS cable and connectors |
| Research | EDIABAS mode | Working for CID and most modules; CCC (0x63/0xA0/0x62) not yet reached |
| Planned | Bench harness | Reviewed pinout, fused supply, current limit |
| Planned | AI diagnostic analysis | Offline, read-only analysis of sanitized logs |
| Planned | Restore display | Stable 8.8-inch display and audio |
| Planned | Verify sleep | Measure standby current after sleep |
| Planned | Digital audio | Confirm compatible MOST interface |

No firmware flashing until hardware, recovery plan and stabilized supply are validated.
