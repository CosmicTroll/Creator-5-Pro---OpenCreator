# Field Guide Update Notes

Updates following maintainer feedback from the OpenCreator community:

- **Motion Guard (`c5_motion_guard`):** Off by default in OpenCreator. Notes in this repo cover optional manual tuning for users who choose to enable it (higher `stall_threshold` = less sensitive; keep `action: warn`).
- **Buildroot warning:** Not shown when the Moonraker modules are properly installed. The included uBlock filter (`filters/ublock-buildroot-warning.txt`) is strictly an optional fallback.
- **Standalone Camera Tuner Plugin:** The live V4L2 camera tuner source code, install/uninstall scripts, and catalog PR notes live in their own standalone repository: https://github.com/CosmicTroll/opencreator-camera-tuner-plugin
