# Hardware Mods & Printable Upgrades

Dimensioned notes for the 4-nozzle dock wiper bar, modular pop-in toolhead swatch chips, stealth purge bin, and single-plate OrcaSlicer workflow.

---

## 1. 4-Nozzle Dock Wiper Bar

- **Overall footprint:** `162 × 48 × 9 mm` (`50 mm` toolhead centers)
- **Asymmetric stepped mounting tabs:** Tab #1 sits **`2.0 mm` lower** than Tabs #2 and #3.
- **Wiper pad decks:** `~18.3 × 11.89 mm` per station
  - Trim standard `27.5 mm` Bambu Lab A1 Mini silicone wiper pads down to **`~18 mm` (`4–5` ribs)**.
  - Include a **`0.35 mm` CA-glue moat** plus crosshatch texture for strong silicone-to-PETG retention.
- **Camera-angle orientation check:**
  - Rear mounting tabs sit on **`+Y`**.
  - Wiper arms extend forward **`-Y`** toward the enclosure camera, matching left-to-right **1:1** in the live feed.
- **NO-GO clearance zone:**
  - Do **not** design an underside marquee rail beneath the wiper bar arms. The `3.5 mm` arms ride directly over the **Z-axis linear rods and lead screw**.

### Modular Pop-In Swatch Pockets

Each station can hold a snap-in color indicator chip so you can reorder spools (e.g., CMYW vs. CMYK) without reprinting the entire bar:

| Feature | Dimension |
| :--- | :--- |
| **Pocket cavity** | `2.60 × 8.60 × 1.20 mm` deep |
| **Solid PETG floor beneath pocket** | `2.30 mm` |
| **Pry notch** | `2.40 mm` |
| **Matching swatch chip** | `8.36 × 2.36 × 1.30 mm` |
| **Nominal clearance** | `0.12 mm` per side |

---

## 2. Stealth Purge Bin (MK Rev 2 Reference)

- **Orientation & magnet pockets:** Magnet pockets face **upward** on the lower shelf beneath the bed corner so side bezels sit tucked away out of camera view.
- **Recommended practical build:**
  - Clean **stealth T3 Black PETG** bucket (optionally with a single-swap accent rim)
  - Dimensions: **`89.0 × 61.5 × 41.25 mm`**
  - Layer height: **`0.20 mm`**, **support-free**
  - Ledge sized for an A1 Mini silicone wiper pad
- **Heat-safety rules (critical):**
  - Print the body in **PETG** or **ASA** — never PLA near `120°C` parked nozzles.
  - Line the hot purge chute with **kitchen aluminum foil** or **HVAC foil tape** — never super glue (CA softens at `80–100°C` vs. `230–250°C` molten PETG).

---

## 3. Shared Single-Plate OrcaSlicer Tip

You can print the purge bucket, 4-nozzle wiper bar, clips, and swatch chips together on **one `0.20 mm` plate**:
- Set infill and support toggles **per object** rather than globally.
- Set support interface filament to **`Default`** so OrcaSlicer reuses the active layer filament and avoids an unnecessary tool change.
