# Hardware inventory

## Vehicle
2006 BMW 325xi E90; owner-reported CCC Professional, 8.8-inch CID and Logic7 MOST audio.

## Installed CCC
Head unit part 9239231 (CI 13, manufactured 2010-06-11); application processor (0xA0) part 9239246; MOST/CAN gateway (0x62) part 9239242, same date. All three are parts of one CCC unit. Read by Klemme15 on 2026-12-13 (native mode). Not the spare below. CID part 9114361 (2005).

## Spare CCC
Photograph transcription (verify against physical label): BMW 65 83 6 974 917; Siemens VDO A2C53117103; HW 9.2; June 2005 markings; rear 20 A fuse. Donor provenance unconfirmed. Serial numbers withheld. The owner reports that none of the donor units bought before the current one worked (no audio). This spare is presumably one of them; to confirm.

## Diagnostic cable
Located 2026-12-13: transparent K+DCAN USB marked "INPA Compatible", FTDI VID/PID 0403/6001 (FT232R-family, authenticity unverified), no visible selector switch. Validated for read-only D-CAN communication with this car ([test 001](cable-test-001.md)). See [cable guide](https://ohptools.com/pages/dcan) for example photos and protocol guidance.

## Additional equipment
Needed, not yet owned: digital multimeter and low-current DC clamp meter (required for CID power and sleep-current tests). Also listed (ownership not yet confirmed): trim tools, Torx drivers, fused current-limited bench supply. For vehicle coding/programming use an appropriate stabilized automotive support supply and approved interface; exact requirements depend on procedure.
