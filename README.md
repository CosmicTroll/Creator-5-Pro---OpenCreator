# CosmicHarbor — Flashforge Creator 5 Pro / OpenCreator Field Guide

A sanitized, battle-tested field guide, configuration reference, and template bundle for running **OpenCreator** (Kalico fork) on the **Flashforge Creator 5 Pro** 4-toolhead toolchanger.

Everything in this repository is grounded in real-world tuning, bench diagnostics, and long-print reliability testing—with zero filler, zero private network details, and clear guardrails around the sharp edges of a 228 MB MIPS32 controller.

---

## Hardware Snapshot

| Component | Spec / Detail |
| :--- | :--- |
| **Printer** | Flashforge Creator 5 Pro (4-toolhead toolchanger, `256 × 256 mm` bed) |
| **Firmware Stack** | Kalico fork + OpenCreator + Moonraker + Fluidd |
| **SoC / RAM** | MIPS32 controller, `228.1 MB` total RAM (`0` swap) |
| **AI Watcher** | `sep_ai` (`mobilenetv3_small_100` INT8 on X2600 RISC-V core, port `7180`) |
| **Network** | Wired Ethernet `100 Mbps` full duplex (`<PRINTER_IP>`) |
| **Stock Camera** | USB `05a3:9230`, max native `1280×720` MJPEG @ `30 fps` |
| **Chamber LED** | `[led chamber_led]` on `PB5` (`hardware_pwm: False`, `100 Hz` software PWM) |
| **Storage** | `/usr/data` (~`50 GB` free typical; watch log rotation) |

> **Placeholders used throughout this repo:**
> - `<PRINTER_IP>` — Your printer's wired Ethernet LAN IP
> - `<PC_IP>` — Host PC LAN IP (e.g., if running Spoolman)
> - `<KEYLIGHT_IP>` — Optional Elgato Key Light Air LAN IP

---

## Repository Structure

```text
cosmicharbor-creator5pro-field-guide/
├── README.md
├── CHANGELOG.md
├── LICENSE
├── .gitignore
├── config-templates/
│   └── moonraker-keylight.conf.example
├── docs/
│   ├── CAMERA_AND_LIGHTING.md
│   ├── FUN_FACTS.md
│   ├── HARDWARE_MODS.md
│   ├── MOTION_GUARD_AND_RELIABILITY.md
│   └── WARNINGS.md
├── filters/
│   └── ublock-buildroot-warning.txt
└── scripts/
    ├── 97-log-cleaner.sh
    └── toggle-keylight.ps1
```

---

## Quick-Start Pointers

1. **Read [`docs/WARNINGS.md`](docs/WARNINGS.md) first.** Skipping one bad `UPDATE` or `RECOVER` click in Fluidd saves hours of recovery on a 228 MB MIPS32 board.
2. **Dial in video and flicker-free lighting** with [`docs/CAMERA_AND_LIGHTING.md`](docs/CAMERA_AND_LIGHTING.md) — manual exposure (`120`) + `chamber_led = 1.0` removes rolling-shutter banding immediately.
3. **Avoid false stall & clog stops** using [`docs/MOTION_GUARD_AND_RELIABILITY.md`](docs/MOTION_GUARD_AND_RELIABILITY.md).
4. **Plan physical upgrades** with [`docs/HARDWARE_MODS.md`](docs/HARDWARE_MODS.md) (4-nozzle dock wiper bar, modular pop-in swatch chips, and stealth T3 Black PETG purge bin).
5. **Drop in the templates:**
   - `scripts/97-log-cleaner.sh` — Prunes rotated `*.log.20*` files older than 7 days on boot without touching active logs.
   - `scripts/toggle-keylight.ps1` — One-click Elgato Key Light Air HTTP toggle (PowerShell, replace `<KEYLIGHT_IP>`).
   - `config-templates/moonraker-keylight.conf.example` — Fluidd `[power ...]` blocks for Key Light presets.
   - `filters/ublock-buildroot-warning.txt` — Targeted cosmetic filter for the noisy buildroot Moonraker warning without hiding real Fluidd alerts.

---

## Credits

- **CosmicHarbor** — Field guide curation, Live Camera Tuner v6, motion guard & camera tuning, modular wiper swatch pocket concept, and documentation.
- **BabyBites** — Community tooling and Creator 5 Pro / OpenCreator mod inspiration.
- **MK Rev 2** — Purge bin architecture reference for the Creator 5 Pro lower corner shelf.
- **Justin Hassleshoot** — Creator 5 Pro hardware and workflow insights shared with the community.
- **OpenCreator community** — Kalico/OpenCreator integration, plugins, diagnostics, and shared knowledge.

---

## License

Released under the [MIT License](LICENSE). Copyright (c) 2026 CosmicHarbor.
