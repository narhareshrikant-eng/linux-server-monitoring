# Linux Server Monitoring & Automation

A Linux system administration portfolio project using Bash, Prometheus, Grafana and Node Exporter.

## Architecture
Linux host → Node Exporter (:9100) → Prometheus (:9090) → Grafana (:3000)
Bash scripts provide CPU, memory, disk, systemd service and log checks.

## Features
- Read-only Linux health report (CPU/load, memory, filesystems, processes).
- Configurable systemd service status and enablement checks.
- Log scanning for common error patterns.
- Prometheus + Node Exporter + Grafana via Docker Compose.
- Provisioned Prometheus datasource and starter Linux dashboard.
- RHEL 9 / Rocky Linux / Ubuntu and AWS EC2 learning documentation.

## Requirements
Linux host; Docker Engine and Docker Compose plugin; Bash 4+ and standard Linux utilities.

## Quick start
```bash
git clone https://github.com/narhareshrikant-eng/linux-server-monitoring.git
cd linux-server-monitoring
docker compose up -d
docker compose ps
```

Open Grafana at http://localhost:3000. Initial lab login is admin/admin; change it immediately. Prometheus is at http://localhost:9090 and Node Exporter metrics at http://localhost:9100/metrics. Ports are bound to localhost by default for safety.

For non-lab use, create a local .env file before starting:
```bash
printf 'GRAFANA_ADMIN_USER=admin\nGRAFANA_ADMIN_PASSWORD=REPLACE_WITH_A_LONG_RANDOM_PASSWORD\n' > .env
chmod 600 .env
```
Never commit .env or expose Grafana to the public internet.

## Run Bash scripts
```bash
chmod +x scripts/*.sh
./scripts/server_health.sh
./scripts/service_check.sh
./scripts/log_monitor.sh /var/log/messages
```
Edit config/services.txt to match services installed on your host. Use sudo for protected logs only when needed.

## Stop
```bash
docker compose down
```
To delete stored monitoring data too, run `docker compose down -v`. This permanently removes the named data volumes.

## Layout
- scripts/: Linux health, service and log checks
- config/: service list
- prometheus/: scrape configuration
- grafana/provisioning/: datasource and dashboard provisioning
- dashboards/: Linux overview dashboard
- docs/: AWS deployment and troubleshooting

## Security
Keep ports private; prefer VPN or SSH tunnels. Do not commit passwords, keys, tokens or production logs. Node Exporter exposes host metrics and should be reachable only by trusted monitoring systems.

## Author
Shrikant Narhare · https://github.com/narhareshrikant-eng
