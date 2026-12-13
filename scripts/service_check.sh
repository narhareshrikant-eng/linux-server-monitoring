#!/usr/bin/env bash
# Checks active and enabled state; does not start/stop services.
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SERVICE_FILE="${1:-"$SCRIPT_DIR/../config/services.txt"}"

if ! command -v systemctl >/dev/null 2>&1; then
  echo "ERROR: systemctl not found; systemd is required." >&2
  exit 2
fi
if [[ ! -r "$SERVICE_FILE" ]]; then
  echo "ERROR: Cannot read service list: $SERVICE_FILE" >&2
  exit 2
fi

printf '%-28s %-14s %-14s\n' "SERVICE" "ACTIVE" "ENABLED"
failed=0
while IFS= read -r service || [[ -n "$service" ]]; do
  service="${service%%#*}"
  service="$(echo "$service" | xargs)"
  [[ -z "$service" ]] && continue
  active="$(systemctl is-active "$service" 2>/dev/null || true)"
  enabled="$(systemctl is-enabled "$service" 2>/dev/null || true)"
  [[ -n "$active" ]] || active="unknown"
  [[ -n "$enabled" ]] || enabled="unknown"
  printf '%-28s %-14s %-14s\n' "$service" "$active" "$enabled"
  [[ "$active" == "active" ]] || failed=1
done < "$SERVICE_FILE"

if (( failed )); then
  echo "One or more services are not active. Inspect with: systemctl status SERVICE"
  exit 1
fi
echo "All configured services are active."
