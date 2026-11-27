
#!/bin/bash

# AutoOps Disk Health Monitoring Script

LOG_DIR="/var/log/autoops"
LOG_FILE="$LOG_DIR/health.log"
THRESHOLD_WARNING=80
THRESHOLD_CRITICAL=90

# Create log directory if it does not exist
sudo mkdir -p "$LOG_DIR"

# Get root filesystem disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if [ "$DISK_USAGE" -ge "$THRESHOLD_CRITICAL" ]; then
    STATUS="CRITICAL"
elif [ "$DISK_USAGE" -ge "$THRESHOLD_WARNING" ]; then
    STATUS="WARNING"
else
    STATUS="OK"
fi

MESSAGE="$TIMESTAMP | $STATUS | Disk usage: ${DISK_USAGE}%"

echo "$MESSAGE"
echo "$MESSAGE" | sudo tee -a "$LOG_FILE" > /dev/null
