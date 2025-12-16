#!/bin/bash
LOG_FILE="/var/log/server_health.log"
DATE=$(date "+%Y-%m-%d %H:%M:%S")
DISK_THRESHOLD=80
ALERT_EMAIL="rahuljawahar22@gmail.com"
echo "==== Health check: $DATE =====" >> $LOG_FILE
CPU_USAGE=$( top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' )
echo "CPU Usage: $CPU_USAGE%" >> $LOG_FILE
MEM_USAGE=$(free | awk ' /Mem/{printf("%.2f"), $3/$2*100}')
echo " Memory usage : $MEM_USAGE%" >>  $LOG_FILE
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Usage: $DISK_USAGE%" >> $LOG_FILE

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
  echo "ALERT: Disk usage is above ${DISK_THRESHOLD}%" >> $LOG_FILE
  if [ -n "$ALERT_EMAIL" ]; then
    echo "$ALERT" | mail -s "Server Health Alert" "$ALERT_EMAIL"
  fi
fi
SERVICES=("ssh" "cron")
for service in "${SERVICES[@]}"; do
  if systemctl is-active --quiet "$service"; then
    echo "Service $service: RUNNING" >> $LOG_FILE
  else
    echo "Service $service: NOT RUNNING" >> $LOG_FILE
  fi
done
 
echo "Health check completed." >> $LOG_FILE
