# Server Health Check Script

A simple Bash script to monitor server health by logging CPU, memory, disk usage, and service status. Can optionally send email alerts when thresholds are exceeded.

## Features
- Logs CPU, memory, and disk usage
- Checks if critical services (ssh, cron) are running
- Optional email alerts
- Prints output to `/var/log/server_health.log`

## Requirements
- Linux with Bash
- `systemctl`, `top`, `df`, `free` commands
- Optional: `mail` command for email alerts

## Usage
1. Make script executable:
```bash
chmod +x server_health.sh

