#!/usr/bin/env bash
# Read-only Linux host health report.
set -Eeuo pipefail
section() { printf '\n===== %s =====\n' "$1"; }
have() { command -v "$1" >/dev/null 2>&1; }

section "HOST"
printf 'Hostname: %s\n' "$(hostname 2>/dev/null || echo unknown)"
printf 'Date: %s\n' "$(date)"
printf 'Uptime: '
uptime -p 2>/dev/null || uptime

section "LOAD AVERAGE"
if [[ -r /proc/loadavg ]]; then
  awk '{printf "1m: %s | 5m: %s | 15m: %s\n", $1, $2, $3}' /proc/loadavg
else
  echo "Load average unavailable"
fi

section "MEMORY"
if have free; then free -h; else echo "free command not found"; fi

section "FILESYSTEM"
if have df; then df -hT -x tmpfs -x devtmpfs; else echo "df command not found"; fi

section "TOP CPU PROCESSES"
if have ps; then ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6; else echo "ps command not found"; fi

section "FAILED SYSTEMD UNITS"
if have systemctl; then systemctl --failed --no-pager || true; else echo "systemctl not found"; fi

echo
echo "Health report completed. Review unusual usage and investigate before taking action."
