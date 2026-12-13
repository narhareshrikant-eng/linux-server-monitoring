# AWS EC2 deployment (learning lab)

## 1. Launch
Launch a test EC2 instance with Amazon Linux, RHEL 9 or Ubuntu. Use a key pair you control and a security group with least-privilege inbound rules.

## 2. Network security
- TCP 22 (SSH): restrict to your trusted IP, or use AWS Systems Manager Session Manager.
- Do not expose 3000, 9090 or 9100 to the whole internet.
- The supplied Compose file binds these ports to 127.0.0.1 on the EC2 host.
- For access from your computer, create an SSH tunnel:
  ```bash
  ssh -i your-key.pem -L 3000:127.0.0.1:3000 ec2-user@EC2_PUBLIC_IP
  ```
  Replace the username for your AMI, then open http://localhost:3000 locally.

## 3. Install Docker
Install Docker Engine and the Compose plugin using the official instructions for your selected Linux distribution. Package names vary by OS. Verify:
```bash
docker --version
docker compose version
```

## 4. Deploy
```bash
git clone https://github.com/narhareshrikant-eng/linux-server-monitoring.git
cd linux-server-monitoring
```
For anything beyond a disposable local lab, set a strong password in a local, untracked .env file before startup:
```bash
printf 'GRAFANA_ADMIN_USER=admin\nGRAFANA_ADMIN_PASSWORD=REPLACE_WITH_A_LONG_RANDOM_PASSWORD\n' > .env
chmod 600 .env
docker compose up -d
docker compose ps
```
Use a secret manager for shared/production environments. Never commit .env.

## 5. Validate
Check http://127.0.0.1:9090/targets through an SSH tunnel if needed. The linux-node target should be UP.
```bash
docker compose logs --tail=50 prometheus
docker compose logs --tail=50 grafana
```

## 6. Costs and cleanup
EC2, EBS, data transfer and public IPv4 may incur charges. Check AWS billing. When finished, stop the stack with `docker compose down`, then terminate the test instance and review unused storage resources. Confirm before deleting any data.
