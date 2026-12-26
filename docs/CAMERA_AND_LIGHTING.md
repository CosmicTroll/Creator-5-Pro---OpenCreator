# Camera & Lighting

Verified tuning guide for the stock Flashforge Creator 5 Pro camera, chamber LED flicker elimination, glare control, and optional Elgato Key Light Air integration.

---

## 1. Stock Camera Hardware Limits

- **USB ID:** `05a3:9230`
- **Maximum native resolution:** `1280×720` MJPEG @ `30 fps`
- **Unavailable / unsupported:**
  - `1920×1080` is not supported by the sensor/firmware.
  - Hardware JPEG quality adjustment is unsupported.

Configure Fluidd's `[webcam Default]` to point directly at your wired Ethernet interface for lowest latency and zero Wi-Fi jitter:

```text
Stream URL:   http://<PRINTER_IP>:8080/stream?dual_final_frames=1&advance_headers=1
Snapshot URL: http://<PRINTER_IP>:8080/snapshot
```

---

## 2. Live Camera Tuner v6 (`:7188`)

A lightweight, **zero-dependency Python 3.13** web interface for dialing in UVC camera controls live and persisting them across reboots via `camera_controls.json`.

**Key features:**
- `1×–4×` client-side digital zoom and pan
- Editable presets stored in browser `localStorage`
- Live A/B comparison view
- Framing grid overlay & PNG crop export
- Built-in **Key Light Air** proxy panel (On/Off, brightness, color temperature, and presets via plain HTTP)

---

## 3. Winning Boot Profile (`camera_controls.json`)

| Control | Value | Notes |
| :--- | :--- | :--- |
| **Power Line Frequency** | `60 Hz (2)` | Matches North American 60 Hz lighting |
| **Brightness** | `127` | Balanced midtones without washing out black parts |
| **Contrast** | `33` | Clean separation on textured beds & matte PETG |
| **Saturation** | `55` | Natural filament color accuracy |
| **Hue** | `0` | Neutral |
| **Gamma** | `130` | Opens shadow detail inside the enclosure |
| **Sharpness** | `4` | Sweet spot (`0` looks soft; `7` introduces noisy halos) |
| **Backlight Comp** | `1` | Keeps dark prints readable against bright rails |
| **Exposure Mode / Value** | **Manual `120`** | Beats Auto Exposure, which blows out metallic rails & pumps brightness |
| **White Balance** | **Auto WB ON** | Tracks mixed chamber LED + external fill light cleanly |

---

## 4. Chamber LED Flicker Root Cause & Fix

- **Root cause:** `[led chamber_led]` on pin `PB5` runs with `hardware_pwm: False` — meaning **100 Hz software PWM**. At partial duty cycles, the camera's rolling shutter catches harsh dark banding across frames.
- **Fix:** Run the chamber LED at **`1.0` (100% DC)** to eliminate PWM flicker completely.
- **Legacy `PRINT_START` gotcha:** Check your `PRINT_START` macro for old dimmed LED commands (e.g., `0.12`) that drop brightness mid-startup and immediately bring back rolling-shutter banding. Lock `chamber_led` to `1.0` in `PRINT_START`.

---

## 5. Glare Control & Purge Bin Color

- **Glossy white purge buckets** bounce chamber and fill light directly back into the lens, causing glare and degrading print-monitoring contrast.
- **Stealth T3 Black PETG** (with an optional single-swap accent rim) photographs cleanly and keeps the lens exposure balanced for the build plate.

---

## 6. Elgato Key Light Air HTTP API (`:9123`)

Elgato Key Light Air exposes a simple local **plain HTTP API** on port `9123` — no cloud account or router changes required.

- **Endpoint:** `http://<KEYLIGHT_IP>:9123/elgato/lights`
- **Payload shape:**
  ```json
  {
    "numberOfLights": 1,
    "lights": [
      {
        "on": 1,
        "brightness": 50,
        "temperature": 213
      }
    ]
  }
  ```
  - `brightness`: `3` to `100` (percent)
  - `temperature`: mired value `143` (`7000K` cool daylight) to `344` (`2900K` warm)

Ready-to-use templates included in this repo:
- Moonraker / Fluidd `[power]` buttons: [`../config-templates/moonraker-keylight.conf.example`](../config-templates/moonraker-keylight.conf.example)
- Windows PowerShell one-click toggle: [`../scripts/toggle-keylight.ps1`](../scripts/toggle-keylight.ps1)
