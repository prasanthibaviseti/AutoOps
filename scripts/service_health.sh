
#!/bin/bash

# AutoOps Nginx Service Health Monitoring

LOG_DIR="/var/log/autoops"
LOG_FILE="$LOG_DIR/health.log"

# Create log directory if it does not exist
mkdir -p "$LOG_DIR"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if systemctl is-active --quiet nginx; then
    STATUS="OK"
    MESSAGE="$TIMESTAMP | $STATUS | Nginx is running"
else
    STATUS="CRITICAL"
    MESSAGE="$TIMESTAMP | $STATUS | Nginx is not running"
fi

echo "$MESSAGE"
echo "$MESSAGE" >> "$LOG_FILE"

