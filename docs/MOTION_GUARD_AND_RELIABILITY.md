# Motion Guard & Print Reliability

Field notes on false-positive warnings, filament-sensor false clogs, safe pause/resume handling, bed mesh baselines, and camera-friendly timelapse parking on the Flashforge Creator 5 Pro.

---

## 1. `[mclib stepper_x] stall_threshold` Calibration

- **Direction gotcha:** **Higher value = LESS sensitive** (stock default is `24000.000`). Lowering the threshold makes stall detection trip more aggressively.
- **Observed dry-run results:**
  - Normal moves cleared at **`2.316–2.326`**.
  - Setting **`2.300`** triggered false warnings on sharp direction changes and tool swaps.
  - **`2.6`** is recommended for clean headroom without nuisance alerts.
- **Recommended `c5_motion_guard` posture:**
  - `action: warn` (avoid mid-print hard aborts during threshold tuning)
  - `stall_axes: x, z`
  - Exclude **`stepper_y`** — observed dipping to `0.000` on fast Y-axis reversals.

> **Reminder:** Never restart Moonraker or reload motion configs mid-print. Save changes and apply them after the active job completes.

---

## 2. `E0163` False-Clog Diagnosis

**Symptom:** `"filament present, wheel stopped moving"` (`E0163`), especially right after a fresh hotend swap.

**Diagnostic clue:** If you can hear the extruder drive wheel spinning/clicking with no filament advancing, check **upstream before assuming a nozzle clog**:
1. **Upstream PTFE tube binding or tight kink**
2. **Loose extruder tension arm**
3. **Stripped filament bite marks**

In verified field testing, releasing and reseating the upstream PTFE tube cleared `E0163` immediately without touching or disassembling the nozzle.

---

## 3. Safe `PAUSE` / Manual Moves / `RESUME`

- Relative extrusion (`M83`) tracks toolhead extrusion state cleanly across pauses and manual jogs.
- With `idle_timeout` set to **`36000 s` (10 hours)**, paused jobs stay safely resident for troubleshooting, filament recovery, or overnight inspection without losing steppers or bed state prematurely.

---

## 4. Bed Mesh Baseline Note

- A localized **front-left edge curl** (peak **`+0.34 mm`**, total range **`~0.286 mm`** at `80°C` bed temp) can be a completely normal, repeatable baseline on this platform.
- As long as the center build zone stays flat and the bed mesh is freshly probed at print temperature, do not treat that repeatable corner lift as debris or a new mechanical fault.

---

## 5. Timelapse Park Position (`smart_park` Pitfall)

- **`smart_park`** moves the toolhead shroud directly in front of the enclosure camera lens, obstructing timelapse frames.
- **Recommended park position:** **`back_right` (`X=240, Y=240`)** — keeps the nozzle and shroud tucked clear of the camera sightline for clean frame-by-frame captures.
