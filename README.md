# BMW E90 CCC Research & Restoration

A public, community-driven research project dedicated to understanding, diagnosing, repairing, preserving and modernizing the BMW Car Communication Computer (CCC) and its iDrive infotainment architecture.

Originating from restoration efforts on a 2006 BMW 325xi (E90), this project aims to reduce unnecessary replacement costs and electronic waste.

**Preserve. Understand. Repair. Innovate.**

<p>
  <a href="assets/photos/car-photos/2026-10-exterior-front-three-quarter.jpg"><img src="assets/photos/car-photos/thumbs/2026-10-exterior-front-three-quarter.jpg" width="32%" alt="The case-study 2006 325xi, front three-quarter view"></a>
  <a href="assets/photos/car-photos/2022-09-exterior-front.jpg"><img src="assets/photos/car-photos/thumbs/2022-09-exterior-front.jpg" width="32%" alt="Front view"></a>
  <a href="assets/photos/car-photos/2025-05-interior-driver-side.jpg"><img src="assets/photos/car-photos/thumbs/2025-05-interior-driver-side.jpg" width="32%" alt="Interior, driver side, with the CID hood at the top of the dash"></a>
</p>

*The case-study car. Click a photo for full size, or see the [photo gallery](docs/gallery.md).*

## Research objectives
- Document CCC hardware and common reboot, display and sleep failures.
- Develop reproducible, affordable bench-testing environments.
- Research K-CAN, MOST fiber optics and LVDS display communication.
- Investigate coding, firmware recovery and AI-assisted diagnostics.
- Preserve the original 8.8-inch display format and Logic7 audio while exploring modern smartphone integration.

## Case study: current status
A replacement CCC plays FM and CDs through Logic7 reliably, but the original 8.8-inch display flashes white once and then stays black. Historical rebooting and battery drain were reported.

Read-only scans (December 2026) show:
- The display (CID) is powered and communicating, and actively reports **"No LVDS signal"** from the head unit.
- The CCC logs no video fault, and FM/CD playback and amplifier communication work.
- This points to the **LVDS cable/connectors or the CCC video output** as initial test priorities; CID receiver/backlight faults remain possible.

Next step: reseat both ends and substitute a verified compatible cable if needed. [LVDS cable inspection](docs/lvds-inspection.md). These are working hypotheses, not a confirmed diagnosis. See the [case study](docs/case-study.md) and the [vehicle condition snapshot](docs/vehicle-condition.md).

## Project resources
- [Roadmap](ROADMAP.md)
- [Hardware inventory](docs/hardware.md)
- [Diagnostic workflow](docs/diagnostics.md)
- [Bench testing](docs/bench-testing.md)
- [Case study](docs/case-study.md)
- [Vehicle condition snapshot](docs/vehicle-condition.md)
- [LVDS cable inspection](docs/lvds-inspection.md)
- [Photo gallery](docs/gallery.md) and [spare CCC photos](docs/ccc-photo-gallery.md)
- [Contributing](CONTRIBUTING.md)
- [Safety](SAFETY.md)

## Community
Owners, technicians, software developers and electronics researchers are welcome to contribute anonymized logs, original photographs, reproducible tests and repair experience. Please distinguish observations from hypotheses.

This independent project is not affiliated with or endorsed by BMW AG. No repair or software compatibility is guaranteed.
