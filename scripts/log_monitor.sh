#!/usr/bin/env bash
# Read-only scanner. Usage: ./log_monitor.sh /var/log/messages
set -Eeuo pipefail
LOG_FILE="${1:-/var/log/messages}"
PATTERN='\b(error|fail(ed|ure)?|critical|emerg(ency)?|panic)\b'

if [[ ! -e "$LOG_FILE" ]]; then
  echo "ERROR: Log file does not exist: $LOG_FILE" >&2
  echo "Usage: $0 /path/to/logfile" >&2
  exit 2
fi
if [[ ! -r "$LOG_FILE" ]]; then
  echo "ERROR: Cannot read $LOG_FILE. Check permissions; sudo may be required." >&2
  exit 2
fi

echo "Scanning: $LOG_FILE"
if grep -Ein "$PATTERN" "$LOG_FILE" | tail -n 100; then
  echo "Showing up to the last 100 matching lines."
else
  rc=$?
  if [[ $rc -eq 1 ]]; then echo "No matching entries found."; else exit "$rc"; fi
fi
