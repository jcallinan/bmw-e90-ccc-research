# LVDS cable inspection (CCC → CID)

**Status:** proposed procedure, not yet performed.
**Applies to:** pre-LCI E90 with CCC (2005–2008) and the 8.8-inch CID. It does **not** apply to CIC cars (2008+), which use a different, round 4-pin HSD video connector.
**Why:** the CID reports **A468 "No LVDS signal"** (active) while it is powered and communicating ([case study](case-study.md)). BMW service information for CCC cars lists A468 as an LVDS cable break or contact fault.

> This is a read-and-reseat inspection. Don't cut, repair or modify wiring, and don't flash or code anything. If you unplug the CCC, leave the MOST fibre-optic connector alone unless it's unavoidable, and never look into a fibre end.

## What you're looking for
- A **connector that isn't fully seated or locked** at either end. A half-seated plug can leave the screen powered but without video.
- **Bent, pushed-back or damaged pins** in either plug or socket.
- **Pinched, chafed or kinked cable**, especially right behind the CCC and at the CID end, where BMW has documented chafing and strain on similar cars.
- **Damaged shielding** or a cracked connector housing.
- Signs of **previous work**. The CCC was replaced or repaired in 2019–2020, so a plug may have been refitted badly.

## Connector facts

| Item | What we know | Confidence |
|---|---|---|
| CCC→CID connector | Rectangular **10-pin** LVDS plug with a metal shield and a locking clip | Forum and vendor sources; reasonable |
| CIC connector (for comparison) | Round 4-pin HSD | Forum sources; reasonable |
| Connector colour | Not documented | **Unconfirmed** |
| Cable part number | **61 12 6 935 686**, "Connecting line CCC / CID". A separate cable, not part of the main harness. A BMW dealer catalogue lists the 2006 325xi sedan in its fitment | Dealer catalogue; good. See [replacement cable](#replacement-cable) |
| Cable routing behind dash | Not documented | **Unconfirmed** |
| Screw types | BMW says "Torx" for the CID. A DIY guide says Phillips for the CCC; another says T10/T20 | **Unconfirmed**: have T10, T20, T25 and a Phillips #2 ready |

## Before you start
- **Tools:**
  - plastic trim tools
  - Torx T10/T20/T25 and Phillips #2 drivers
  - torch
  - magnifier or phone camera
  - a soft cloth to protect the dash and screen
  - an anti-static wrist strap, or touch bare metal often
- **Battery:** BMW's CCC procedure says to **disconnect the battery negative** before removing the CCC. The battery is in the boot. With the ignition off and the key out of range, disconnect the negative lead and wait a few minutes.
  - Expect side effects: clock reset, one-touch windows needing re-initialisation (hold each switch up for a few seconds after closing), and possibly a few new stored faults.
  - Charge the battery before you start (see [vehicle condition](vehicle-condition.md)).
- **ESD:** both BMW procedures require anti-static precautions.
- **Photos:** take your own photos before and after each step. They become the project's evidence. Remove location metadata before publishing anything.

## Step 1: CID end (easier, do this first)
Per BMW repair instruction RA 65 82 050:
1. Remove the **two screws** at the top of the display hood. The CID is held by two Torx-head screws in the centre of the instrument panel.
2. **Fold the monitor forward and out** carefully. Don't pull it straight up or force it.
3. Locate the plugs on the back. **Unlock** the LVDS plug's clip before pulling it.
4. Inspect the plug and socket with a torch and magnifier: pins straight and level, no corrosion or debris, shield intact, no damage to the clip.
5. Look along the cable as far as you can see: kinks, chafing on metal edges, tension at the plug.
6. **Reconnect firmly until the clip clicks.** Check there's no strain on the cable. Refit the CID, following BMW's note to route the cable correctly so it isn't trapped.

Illustrations: BMW figures R65 0572 (screws) and R65 0573 (rear plugs). See [references](#references-and-pictures).

## Quick check after Step 1
Reconnect the battery and turn the ignition on with the engine off. If the screen shows a picture, verify repeatable operation across ignition cycles and sleep before declaring success. Then run a Klemme15 quick test (read-only, no clearing): **A468 should change from "Active now" to "Stored"**. If it's still active, continue to Step 2.

## Step 2: CCC end
Per BMW repair instruction RA 65 83 (CCC removal) and the YOUCANIC DIY guide:
1. Battery negative disconnected.
2. Prise off the centre dash trim around the CCC front panel and unplug the hazard switch.
3. Remove the **climate control panel** (two screws) as BMW's procedure requires.
4. Remove the **four screws** at the corners of the CCC.
5. **Pull the CCC forward slightly.** Don't yank it, because the cables at the back are short.
6. Reach behind and find the LVDS plug. Unlock and disconnect it **only if needed** to inspect it. Leave the **MOST fibre-optic** and other plugs alone.
7. Inspect the plug, socket and the first part of the cable as in Step 1. Pay particular attention to any pinching where the cable bends behind the unit.
8. Reconnect firmly, check the clip, slide the CCC back without trapping cables, and refit everything.

Illustrations: BMW figure R65 0791 (CCC screws and direction of removal), plus YOUCANIC's step photos.

## Recording results
Add an entry to the case study and the photo log covering:
- condition of each connector and the cable
- what you reseated
- the screen result
- A468 status after a read-only scan

## If reseating doesn't fix it
1. **Swap in a known-good LVDS cable**, confirming the part number for a CCC car first. This is a low-cost substitution test; a negative result does not isolate the CCC from the CID.
2. If a new cable doesn't help, the leading suspect becomes the **CCC video output**. The spare CCC isn't a drop-in test: a replacement CCC needs coding, and the spare's compatibility is unverified. Plan it separately.
3. A compatible known-good CID or specialist receiver/output test can distinguish remaining faults.

## Controlled cable substitution

Owner recalls possibly reseating the cable years ago; no documented result exists. With ignition off and battery disconnected per BMW procedure, disconnect both ends of the old cable and connect a verified compatible replacement temporarily outside the original routing. Secure the cable and modules against shorts, pinching and moving parts; reconnect battery only after connections are secure. Test stationary, record display behavior and A468 without clearing faults. If restored, repeat ignition/sleep cycles before permanent routing. If unchanged, inspect CID receiver/backlight, CCC output and coding. A multimeter continuity test on an isolated cable using a verified pinout can detect opens/shorts but cannot certify high-speed signal integrity. Do not probe powered LVDS pins. No coding is required merely to substitute a passive equivalent cable.

## Replacement cable
Researched 2026-12-13. Prices change, so check them before buying.

| Option | Details | Price seen |
|---|---|---|
| **New genuine BMW (recommended)** | 61126935686 "Connecting line CCC / CID", [BMWPartsDeal](https://www.bmwpartsdeal.com/parts/bmw-connecting_line_ccc_cid-61126935686.html). Fitment lists the 2006 325xi E90. Also listed by [ECS](https://www.ecstuning.com/b-genuine-bmw-parts/connecting-line/61126935686/) and [Turner](https://www.turnermotorsport.com/p-138368-61126935686-genuine-bmw-part/) | about $51 (MSRP $63) |
| Used OEM pull | eBay listings labelled 6935686 from E90/E9x cars. Check the label in the seller's photos, because some sellers mix CCC cable numbers | about $20–45 (from search snippets, unconfirmed) |
| Aftermarket, last resort | PEMP 10-pin LVDS cable for "Professional CCC (2 DIN)". The length isn't stated, and it must be plugged in the orientation shown | about $20–49 (unconfirmed) |

**Don't buy:**
- CIC or NBT "LVDS" cables with round HSD/Fakra connectors (for example 61119185171). They don't fit the CCC's rectangular plug.
- The E70 X5/X6 cable (61129195760). It's a different, probably longer cable.
- E60 cables, unless their fitment is confirmed for the E90.

Additional catalogue cross-check (2026-12-13): [2006 325xi sedan wiring catalogue](https://www.bmwpartsdeal.com/parts-list/2006-bmw-325xi-sedan_e90/vehicle_electrical_system/various_additional_wiring_sets.html) lists 61126935686 at $50.52; [FCP Euro](https://www.fcpeuro.com/products/bmw-connecting-line-ccc-cid-61126935686) lists $65.99 and manual AWD sedan fitment. Confirm VIN and physical connectors before ordering. Purchase pending.

## References and pictures
The pictures are **links, not copies**. They belong to BMW AG, the sites that host them, or the people who posted them.

| What it shows | Link | Owner |
|---|---|---|
| BMW procedure: removing the CCC (steps, warnings) | [workshop-manuals.com RA CCC removal (330xi N52)](https://workshop-manuals.com/bmw/3_series_e90/330xi_n52_sal/2_repair_instructions/65__audio_navigation_and_information_system/83__car_communication_computer_(ccc)/1_ra__removing_and_installing_replacing_car_communication_computer/) | BMW AG, rehosted |
| Figure R65 0791: CCC screws and removal direction | [image](https://workshop-manuals.com/bmw/3_Series_E90/325xi_N53_SAL/page-1454001.png) | BMW AG, rehosted |
| BMW procedure: removing the CID | [workshop-manuals.com RA on-board monitor](https://workshop-manuals.com/bmw/3_series_e90/325xi_n53_sal/2_repair_instructions/65__audio_navigation_and_information_system/82__central_display_and_operating_unit/1_ra__removing_and_installing_(replacing)_on-board_monitor/) | BMW AG, rehosted |
| Figures R65 0572 / 0573: CID screws and rear plugs | [image](https://workshop-manuals.com/bmw/3_Series_E90/325xi_N53_SAL/page-1453001.png) (may be a generic figure) | BMW AG, rehosted |
| CCC front trim removal | [workshop-manuals.com RA front trim](https://workshop-manuals.com/bmw/3_series_e90/325xi_n53_sal/2_repair_instructions/65__audio_navigation_and_information_system/83__car_communication_computer_(ccc)/3_ra__removing_and_installing_replacing_front_trim_for_car_communication_computer/) | BMW AG, rehosted |
| DIY photos: trim, screws, CCC pulled out, rear cables | [YOUCANIC: BMW radio/iDrive replacement](https://www.youcanic.com/bmw-radio-idrive-replacement-ccc-cic/) | YOUCANIC |
| E90 CID mounting and system overview (training manual, pp. 53–56) | [BMW ST502 E90 Driver Info Systems (PDF)](https://ia801005.us.archive.org/11/items/BMWTechnicalTrainingDocuments/ST502%20E90%20Complete%20Vehicle/07_E90%20Driver%20Info%20Systems.pdf) | BMW AG, archived |
| CCC vs CIC LVDS connector discussion | [5series.net thread](https://5series.net/forums/e60-e61-parts-accessories-mods-22/lvds-cable-part-number-152581) | forum users |
| LVDS connector types (vendor guide; images may be renders) | [PEMP CCC LVDS cable guide](https://www.pempcar.com/fr/blogs/news/bmw-ccc-lvds-cable-guide) | PEMP |
| Forum threads likely to have owner photos (not verified) | [e90post: iDrive crash and replacement](https://www.e90post.com/beta/showthread/632355/idrive-crash-and-replacement-questions?p=14149690), [M3Post: CCC to CIC guide](https://www.m3post.com/forums/showthread.php?p=13141470) | forum users |

The workshop-manuals.com pages are listed under the 325xi N53 and 330xi N52 variants. The CCC and CID procedure is the same for the US 325xi N52, but check the steps against your car as you go.
