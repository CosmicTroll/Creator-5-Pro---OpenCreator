#!/bin/sh
# 97-log-cleaner.sh — Boot-time rotated log pruner for OpenCreator / Klipper
# Deletes rotated *.log.20* archive files older than 7 days.
# NEVER touches active log files (e.g., printer.log, klippy.log, moonraker.log, AFC.log).
#
# Place in your OpenCreator startup hooks directory and chmod +x.

LOG_DIR="/usr/data/printer_data/logs"
RETENTION_DAYS=7

if [ -d "$LOG_DIR" ]; then
    find "$LOG_DIR" -maxdepth 2 -type f -name "*.log.20*" -mtime +"$RETENTION_DAYS" -exec rm -f {} \;
fi

exit 0
