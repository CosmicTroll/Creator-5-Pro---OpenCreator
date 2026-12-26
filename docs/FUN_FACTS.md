# Fun Facts & Under-the-Hood Notes

Quick technical trivia discovered while profiling and tuning the Flashforge Creator 5 Pro / OpenCreator stack.

---

- **Plenty of RAM headroom when tuned cleanly:**
  All 6 core daemons running simultaneously — `Fluidd`, `Moonraker`, `sep_ai`, `camera-tuner`, `ustreamer`, and `oc-notifier` — left **`114.8 MB` available out of `228.1 MB` total RAM** (`50%` headroom, `0` swap).

- **`/dev/video2` is NOT a second camera:**
  It is **`felix-vdec`**, the SoC's hardware video decoder device node.

- **On-board AI runs quantized INT8 on RISC-V:**
  `sep_ai` runs quantized **`mobilenetv3_small_100` (INT8)** on the **X2600 RISC-V core**. Cleaner manual exposure, flicker-free `1.0` chamber LED lighting, and a matte stealth black purge bucket directly reduce false-positive detections.

- **Log growth is real (~`20 MB/day`):**
  Observed **`122.8 MB` accumulated in just 6 days** from rotated `printer.log.*` and `AFC.log.*` files. Use [`../scripts/97-log-cleaner.sh`](../scripts/97-log-cleaner.sh) to prune rotated archives older than 7 days on boot.

- **MIPS32 `PyYAML` pure-Python workaround:**
  Installing `oc-notifier` from source can hit a Cython OOM kill on 228 MB RAM. Using a pure-Python `PyYAML` build avoids compilation spikes completely.

- **Mirror-perspective camera quirk:**
  The front-left angled enclosure camera makes the far **back-right corner** look ambiguously left/rear-ish in screenshots. Always verify exact **X/Y coordinates** before flipping or mirroring a CAD part.
