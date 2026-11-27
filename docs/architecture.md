
# AutoOps - System Architecture

## 1. Architecture Overview

AutoOps integrates configuration management, web server deployment, infrastructure monitoring and scheduled health checks.

## 2. Architecture Diagram

```mermaid
flowchart TD
    A[Ubuntu Linux - WSL2]
    A --> B[Puppet Configuration Management]
    B --> C[Nginx Web Server]
    B --> D[Managed Webpage]
    D --> C

    C --> E[AutoOps Web Application]
    F[Nagios Core] -->|HTTP check every 5 minutes| C
    F --> G[Nagios Monitoring Logs]

    H[Cron Scheduler - Every 5 Minutes]
    H --> I[Combined Bash Health Checks]
    I --> J[Disk Health Monitoring]
    I --> K[Nginx Service Monitoring]
    J --> L[Centralized Health Logs]
    K --> L

    M[Git and GitHub]
    B -.-> M
    F -.-> M
    I -.-> M
```

## 3. Component Responsibilities

| Component | Responsibility |
|---|---|
| Ubuntu Linux | Execution environment |
| Puppet | Configuration management |
| Nginx | Web server |
| Nagios Core | HTTP and service monitoring |
| Bash | Disk and service health checks |
| Cron | Scheduled script execution |
| Git and GitHub | Source code and documentation management |

## 4. Data Flow

1. Puppet manages Nginx installation, service state and webpage files.
2. Nginx serves the AutoOps webpage.
3. Nagios checks HTTP availability and records service status.
4. Cron triggers the combined Bash monitoring script every five minutes.
5. Bash scripts check disk usage and Nginx service health.
6. Monitoring results are recorded in log files.
7. GitHub stores the project code and documentation.

## 5. Conclusion

The architecture demonstrates how configuration management, monitoring and scripting work together to automate basic server administration tasks.

