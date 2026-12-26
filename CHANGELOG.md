# Changelog

All notable verified tuning milestones, hardware mods, camera/lighting refinements, maintenance scripts, and reliability wins documented for the Flashforge Creator 5 Pro / OpenCreator setup.

---

## Camera & Lighting

- **Stock camera ceiling confirmed:** USB module `05a3:9230` tops out at `1280×720` MJPEG @ `30 fps` (`1920×1080` unavailable; hardware JPEG quality slider unsupported).
- **Live Camera Tuner v6 deployed (`:7188`):** Zero-dependency Python 3.13 web utility with `1×–4×` digital zoom/pan, editable `localStorage` presets, A/B compare, PNG crop export, framing grid, and Key Light Air proxy controls.
- **Boot profile locked (`camera_controls.json`):** `60 Hz (2)`, `Brightness 127`, `Contrast 33`, `Saturation 55`, `Hue 0`, `Gamma 130`, `Sharpness 4`, `Backlight Comp 1`, `Manual Exposure 120`, `Auto WB ON`. Manual exposure eliminated rail blowout and auto-exposure brightness pumping.
- **Chamber LED flicker eliminated:** Identified `[led chamber_led]` on `PB5` as `100 Hz` software PWM (`hardware_pwm: False`). Running at `1.0` (`100%` DC) removes rolling-shutter banding; removed legacy `0.12` dimmed commands from `PRINT_START`.
- **Elgato Key Light Air integrated (`:9123`):** Added plain HTTP API integration for both Moonraker/Fluidd `[power]` buttons (`config-templates/moonraker-keylight.conf.example`) and desktop PowerShell toggle (`scripts/toggle-keylight.ps1`).
- **Glare reduction:** Replaced glossy white purge bin concept with stealth T3 Black PETG to stop lens glare and cut `sep_ai` false positives.

## Motion Guard & Reliability

- **Tuned `[mclib stepper_x] stall_threshold`:** Verified direction (**higher = less sensitive**; stock default `24000.000`). Normal moves cleared at `2.316–2.326`; `2.300` caused false warnings on sharp moves/tool swaps. Recommended `2.6` for clean headroom with `action: warn`, `stall_axes: x, z` (`stepper_y` excluded after dipping to `0.000` on fast reversals).
- **Documented `E0163` false-clog signature:** Confirmed that audible extruder-wheel spinning without extrusion after a hotend swap indicates upstream PTFE binding/kink, loose tension, or stripped filament—not a nozzle clog. Reseating the PTFE tube cleared it immediately.
- **Verified `PAUSE` / `RESUME` safety:** Relative extrusion (`M83`) tracks position reliably across manual moves; `idle_timeout` verified at `36000 s`.
- **Established repeatable bed-mesh baseline:** Documented localized front-left edge curl (`+0.34 mm` peak, `~0.286 mm` range at `80°C`) as a normal baseline when center mesh is flat.
- **Fixed timelapse park position:** Replaced `smart_park` (toolhead shroud blocks camera lens) with `back_right` (`X=240, Y=240`).

## Hardware Mods

- **4-nozzle dock wiper bar (`162 × 48 × 9 mm`, `50 mm` centers):** Verified asymmetric stepped tabs (Tab #1 `2.0 mm` lower than Tabs #2/#3), `~18.3 × 11.89 mm` decks for trimmed A1 Mini pads (`4–5` ribs), `0.35 mm` CA-glue moat + crosshatch.
- **Modular pop-in swatch pockets:** Added `2.60 × 8.60 × 1.20 mm` deep pockets (`2.30 mm` solid PETG backing, `2.40 mm` pry notch) accepting `8.36 × 2.36 × 1.30 mm` chips (`0.12 mm`/side clearance) for effortless filament-order swaps (CMYW/CMYK).
- **Confirmed NO-GO clearance zone:** Ruled out underside marquee rail beneath the wiper bar arms (`3.5 mm` arms ride directly over Z-axis linear rods and lead screw).
- **Purge bin refinement (MK Rev 2 reference):** Confirmed upward-facing magnet pockets on the lower corner shelf and stealth T3 Black PETG body (`89.0 × 61.5 × 41.25 mm`, `0.20 mm`, support-free) with foil-lined chute (never CA glue; never PLA near `120°C` parked nozzles).
- **Single-plate OrcaSlicer workflow:** Documented running bucket, wiper bar, clips, and swatch chips together at `0.20 mm` with per-object settings and `Default` support interface to save a tool change.

## Maintenance & System Health

- **Added `scripts/97-log-cleaner.sh`:** Boot-time script pruning `*.log.20*` archives older than 7 days to curb `~20 MB/day` log growth (`122.8 MB` observed in 6 days) while leaving active logs untouched.
- **Added `filters/ublock-buildroot-warning.txt`:** Targeted cosmetic rule replacing unsafe global `.v-alert.warning` CSS suppression.
- **Documented MIPS32 update/recovery guardrails:** Documented why Moonraker `UPDATE`, `RECOVER` on Kalico/`mdns`, and base `[update_manager]` lines 35–40 must be avoided.
- **Documented `oc-notifier` pure-Python `PyYAML` workaround:** Avoids Cython OOM during installation on 228 MB RAM.
- **Verified daemon RAM budget:** All 6 daemons (`Fluidd`, `Moonraker`, `sep_ai`, `camera-tuner`, `ustreamer`, `oc-notifier`) coexist cleanly with `114.8 MB` available of `228.1 MB` (`50%` headroom, `0` swap).
