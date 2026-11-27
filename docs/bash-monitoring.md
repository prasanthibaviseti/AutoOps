
# AutoOps - Bash Health Monitoring

## Introduction
AutoOps uses Bash scripts to monitor disk usage and Nginx service health.

## 1. Disk Health Monitoring
Script: scripts/disk_health.sh

The script:
- Checks root filesystem disk usage.
- Uses 80% as the warning threshold.
- Uses 90% as the critical threshold.
- Generates timestamped health logs.

## 2. Nginx Service Monitoring
Script: scripts/service_health.sh

The script:
- Checks whether Nginx is active.
- Reports OK when Nginx is running.
- Reports CRITICAL when Nginx is stopped.

## 3. Centralized Logging
Both scripts append their results to:

/var/log/autoops/health.log

Each log entry contains a timestamp, status and message.

## 4. Testing
Disk monitoring returned OK with 2% usage.

Nginx monitoring was tested in three conditions:
- Running: OK
- Stopped: CRITICAL
- Restarted: OK

## Conclusion
Bash scripts provide basic automated health monitoring and timestamped logging for the AutoOps project.
