# AutoOps
## Automated Web Server Configuration and Health Monitoring System

AutoOps is a DevOps automation project that combines configuration management, web server deployment, infrastructure monitoring and scheduled health checks.

The project uses Puppet to manage Nginx configuration, Nagios Core to monitor service availability, and Bash scripts with Cron to automate server health monitoring.

---

## Project Objectives

- Automate web server configuration using Puppet.
- Install and manage Nginx as a web server.
- Monitor HTTP availability and server health using Nagios Core.
- Develop Bash scripts for disk and service monitoring.
- Automate recurring health checks using Linux Cron.
- Maintain project source code and documentation using Git and GitHub.

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu 24.04 LTS | Linux environment |
| WSL2 | Linux environment on Windows |
| Puppet 8.10.0 | Configuration management |
| Nginx 1.24.0 | Web server |
| Nagios Core 4.4.6 | Infrastructure and service monitoring |
| Bash | Health monitoring scripts |
| Cron | Scheduled automation |
| Git and GitHub | Version control |

## System Architecture

1. Puppet manages the Nginx package, service and webpage configuration.
2. Nginx hosts the AutoOps webpage.
3. Nagios monitors HTTP availability and detects service failures.
4. Bash scripts monitor disk usage and Nginx service status.
5. Cron executes the combined health-check script every five minutes.
6. Monitoring results are stored in timestamped log files.

## Project Structure

```text
AutoOps/
│
├── docs/
│   ├── nagios-implementation.md
│   └── bash-monitoring.md
│
├── nagios/
│   └── autoops.cfg
│
├── puppet/
│   └── manifests/
│       ├── hello.pp
│       ├── webpage.pp
│       └── nginx.pp
│
├── scripts/
│   ├── disk_health.sh
│   ├── service_health.sh
│   └── run_health_checks.sh
│
├── screenshots/
│
├── web/
│   └── index.html
│
└── README.md
```

## Implemented Modules

### 1. Environment Setup
- Configured Ubuntu 24.04 using WSL2.
- Installed Git and Puppet.
- Created and connected the GitHub repository.

### 2. Puppet Configuration Management
- Created and executed Puppet manifests.
- Managed webpage files and directory permissions.
- Configured Nginx package and service resources.
- Tested Puppet idempotency and configuration recovery.

### 3. Nginx Web Server
- Installed and configured Nginx.
- Hosted the AutoOps webpage.
- Verified HTTP responses using localhost.

### 4. Nagios Monitoring
- Installed Nagios Core and monitoring plugins.
- Configured a custom HTTP monitoring service.
- Validated Nagios configuration.
- Tested HTTP CRITICAL alerts and service recovery.

### 5. Bash Health Monitoring
Created three scripts:

- `disk_health.sh` – monitors root filesystem disk usage.
- `service_health.sh` – checks Nginx service availability.
- `run_health_checks.sh` – executes both monitoring scripts.

Disk monitoring thresholds:
- Below 80%: OK
- 80% to below 90%: WARNING
- 90% and above: CRITICAL

Monitoring results are recorded in:

`/var/log/autoops/health.log`

### 6. Cron Automation
Configured Cron to execute the combined health-check script every five minutes.

The scheduled output is stored in:

`~/AutoOps/cron.log`

## Testing and Results

| Test | Expected Result | Outcome |
|---|---|---|
| Puppet manifest execution | Successful configuration | Passed |
| Puppet idempotency | No unnecessary changes | Passed |
| Nginx service recovery | Service running | Passed |
| Nagios HTTP monitoring | HTTP OK | Passed |
| Nagios failure detection | HTTP CRITICAL | Passed |
| Nagios recovery detection | HTTP OK | Passed |
| Disk health monitoring | Correct status | Passed |
| Nginx Bash monitoring | OK / CRITICAL | Passed |
| Cron automation | Scheduled execution | Passed |

## How to Run

Clone the repository:

```bash
git clone https://github.com/prasanthibavisethi/AutoOps.git
cd AutoOps
```

Run the Puppet Nginx manifest:

```bash
sudo /opt/puppetlabs/bin/puppet apply puppet/manifests/nginx.pp
```

Run the webpage manifest:

```bash
sudo /opt/puppetlabs/bin/puppet apply puppet/manifests/webpage.pp
```

Run Bash health monitoring:

```bash
./scripts/run_health_checks.sh
```

View health logs:

```bash
cat /var/log/autoops/health.log
```

Check Nginx:

```bash
sudo systemctl status nginx
```

Validate Nagios:

```bash
sudo nagios4 -v /etc/nagios4/nagios.cfg
```

## Project Repository

GitHub: https://github.com/prasanthibavisethi/AutoOps

## Future Enhancements

- Extend monitoring to additional system resources.
- Improve alert notification mechanisms.
- Add centralized monitoring dashboards.
- Extend automation to multiple servers.

## Conclusion

AutoOps demonstrates the practical application of DevOps concepts through configuration management, web server deployment, infrastructure monitoring, scripting and scheduled automation. It provides a foundation for automating routine server administration and monitoring tasks.
