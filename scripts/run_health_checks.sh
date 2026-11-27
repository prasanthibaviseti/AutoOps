
#!/bin/bash

# AutoOps - Combined Health Monitoring

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "================================"
echo "AutoOps Health Monitoring"
echo "================================"

echo ""
echo "Checking Disk Health..."
"$SCRIPT_DIR/disk_health.sh"

echo ""
echo "Checking Nginx Service..."
"$SCRIPT_DIR/service_health.sh"

echo ""
echo "Health monitoring completed."
