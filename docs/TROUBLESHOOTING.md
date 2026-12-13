# Troubleshooting

## Compose stack will not start
```bash
docker compose config
docker compose ps
docker compose logs --tail=100
``
Check Docker service status and port conflicts on 3000, 9090 and 9100.

## Prometheus target is DOWN
1. Open Prometheus Status → Targets and read the scrape error.
2. Check `docker compose ps` and logs for Prometheus and Node Exporter.
3. Confirm target names in prometheus/prometheus.yml match Compose service names.
4. Confirm Node Exporter is listening on port 9100 inside the Compose network.

## Grafana dashboard has no data
- Test the Prometheus datasource in Grafana.
- Query `up` in Prometheus.
- Confirm the linux-node target is UP and check the dashboard time range.

## Service inactive
```bash
systemctl status SERVICE_NAME
journalctl -u SERVICE_NAME -n 100 --no-pager
systemctl is-enabled SERVICE_NAME
``
Do not restart a production service without understanding the impact and following change control.

## High CPU
```bash
top
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head
uptime
``
Identify the process and review logs/recent changes. Do not kill processes blindly.

## High memory
```bash
free -h
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head
``
Check memory pressure, swap activity and process behaviour.

## Disk full
```bash
df -hT
du -xhd1 /var 2>/dev/null | sort -h
find /var/log -type f -size +100M -ls
``
Identify large files before cleanup. Never delete database, application or /var/lib data without confirming ownership and retention requirements.

## Log scanner permission denied
Some logs are root-readable only. If authorized, run:
```bash
sudo ./scripts/log_monitor.sh /var/log/messages
``
Avoid sharing sensitive log contents publicly.
