#!/bin/bash
#system-health-monitor
#Checks CPU , memory, disk usage and uptime, warns an high usage,logs results.
set -euo pipefail
#---- Settings(Percent)----
CPU_LIMIT=80
MEM_LIMIT=80
DISK_LIMIT=80

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$SCRIPT_DIR/logs"
LOG_FILE="$LOG_DIR/health.log"

mkdir -p "$LOG_DIR"

#---- Collect Metrices ----

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
UPTIME=$(uptime -p)

CPU=$(top -bn1 | awk '/Cpu\(s\)/ {for(i=1;i<=NF;i++) if($i=="id,") {print int(100-$(i-1)); exit}}')



CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}' | cut -d. -f1)
MEM=$(free | awk '/Mem:/{printf "%.0f" , $3/$2*100}')
DISK=$(df / | awk 'NR==2{gsub("%",""); printf $5}')

#---- Check Thresholds ----

STATUS="OK"
ALERTS=""

if [ "$CPU" -gt "$CPU_LIMIT" ]; then
STATUS="WARNING"
ALERTS="$ALERTS CPU=${CPU}%"
fi

if [ "$MEM" -gt "$MEM_LIMIT" ]; then
STATUS="WARNING"
ALERTS="$ALERTS MEM=$MEM}%"
fi

if [ "$DISK" -gt "$DISK_LIMIT" ]; then
STATUS="WARNING"
ALERTS="$ALERTS DISK =${DISK}%"
fi

#---- Print and log -----
 LINE="$TIMESTAMP | $STATUS |CPU: ${CPU}% MEM: ${MEM}% DISK: ${DISK}% | $UPTIME |ALERTS"

echo "$LINE"

echo "$LINE" >> "$LOG_FILE"
