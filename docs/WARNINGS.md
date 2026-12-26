# Warnings, Hard "DO NOT" Rules & Gotchas

Read this before clicking `UPDATE`, `RECOVER`, editing configs mid-print, or designing physical mods around the Flashforge Creator 5 Pro / OpenCreator stack.

---

## 1. Software, Updates & Recovery

- **DO NOT click `UPDATE` on Moonraker** when `build: update dependencies to latest versions` appears.
  - On a **228 MB MIPS32** controller with zero swap, rebuilding dependencies can trigger OOM kills or break Moonraker outright.
  - Do not chase unnecessary public-internet `Host`/`CORS` checks on a trusted local LAN.
- **DO NOT click `RECOVER` on `klipper` or `oc-plugin-opencreator-mdns`.**
  - `klipper` here is a **Kalico fork** tailored to the Creator 5 Pro.
  - `oc-plugin-opencreator-mdns` uses `bin/mdns-service.sh`; running stock git recovery can break service startup or revert vendor integration.
- **Keep base `[update_manager]` lines 35–40 commented out.**
  - Leaving those lines active caused Moonraker dropouts and slow restarts.
- **DO NOT hide all `.v-alert.warning` elements via Fluidd custom CSS.**
  - Global CSS suppression hides genuine printer, heater, and motion warnings alongside cosmetic buildroot banners.
  - Use the targeted cosmetic filter in [`../filters/ublock-buildroot-warning.txt`](../filters/ublock-buildroot-warning.txt) instead.
- **DO NOT try to disable `wlan0` via a startup script.**
  - The built-in watchdog immediately respawns `wpa_supplicant`.

---

## 2. Runtime & SSH Safety

- **NEVER restart Moonraker or edit park/macro configs mid-print.**
  - Save pending changes to disk (`SAVE_CONFIG` or config file edit only when safe) and restart after the print completes.
- **NEVER run slow recursive `grep -rn` across the entire `/usr/data/opencreator/` tree.**
  - On the MIPS32 filesystem this ties up I/O and CPU unnecessarily. Always scope searches to the specific plugin or config subdirectory.

---

## 3. Materials, Heat & Physical Mod Clearances

- **NEVER use super glue (CA) as a hot purge-chute liner.**
  - Cyanoacrylate softens around `80–100°C`, far below molten PETG (`230–250°C`).
  - Line hot purge chutes with **kitchen aluminum foil** or **HVAC foil tape** instead.
- **NEVER print a purge bin body in PLA** near `120°C` parked nozzles.
  - Use **PETG** or **ASA** for heat resistance.
- **NO-GO underside marquee rail beneath the 4-nozzle dock wiper bar arms.**
  - The `3.5 mm` wiper arms ride directly over the **Z-axis linear rods and lead screw** — adding an underside rail will collide mechanically.

---

## 4. Slicer & File Format Gotchas

- **3MF XML escaping gotcha:**
  - An unescaped `&` inside `<metadata name="Description">` causes OrcaSlicer to fail with:
    > `"The file does not contain any geometry data."`
  - Always escape `&` as `&amp;` when editing or generating `.3mf` metadata XML.
- **DO NOT add `purge/flush volume` tuning advice for this printer.**
  - The Flashforge Creator 5 Pro is a **4-toolhead toolchanger** (independent toolheads, not a single-nozzle AMS/MMU filament switcher). There are no filament flush/purge-volume tables to tune between tools.
