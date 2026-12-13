# Diagnostic workflow

1. Verify battery condition, cable identity and actual vehicle transport. Early E90s may require K-line; do not assume D-CAN from model year alone.
2. Download [Klemme15](https://github.com/Expos-AI/Klemme15/releases), verify checksums and try demo mode. Native D-CAN communication and EDIABAS CID access were demonstrated on this car; coverage is incomplete and CCC EDIABAS access remains unresolved.
3. Follow tool ignition-state instructions. Start with read-only full scan.
4. Record CCC subsystem identification, CID response, voltage and fault memory; save before clearing.
5. After physical LVDS inspection and substitution, read factory vehicle order from CAS/FRM and donor coding using appropriate BMW tools. Compare offline before any write.
6. Check CID fuse, power, ground and LVDS against vehicle-specific wiring.
7. Substitute a verified compatible LVDS cable, then test a known-good compatible display if required.
8. Investigate sleep current separately with ignition off.

## References
- [Klemme15](https://github.com/Expos-AI/Klemme15) (GPL-3.0)
- [EdiabasLib](https://github.com/uholeschak/ediabaslib) (GPL-3.0)
- [BMW TechInfo](https://bmwtechinfo.bmwgroup.com/)
- [FTDI drivers](https://ftdichip.com/drivers/vcp-drivers/)

Klemme15 is not a firmware flashing tool. CCC coding support is not established.
