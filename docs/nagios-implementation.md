
# Module 3 – Nagios Core Monitoring

## 1. Introduction

Nagios Core is an open-source monitoring tool used to monitor system resources, network services, and application availability.

In AutoOps, Nagios monitors the Nginx web server and checks whether the AutoOps webpage is accessible through HTTP.

## 2. Technologies Used

- Nagios Core 4.4.6
- Ubuntu 24.04 LTS
- Nginx 1.24.0
- Monitoring Plugins 2.3.5
- Bash and Linux systemd

## 3. Installation

Nagios Core and monitoring plugins were installed using:

```bash
sudo apt update
sudo apt install -y nagios4-core monitoring-plugins-basic
```

Verify the installation:

```bash
nagios4 --version
```

Check Nagios service:

```bash
sudo systemctl status nagios4
```

Enable automatic startup:

```bash
sudo systemctl enable nagios4
```

## 4. Monitoring Plugins

Nagios plugins are used to perform monitoring checks.

Plugin directory:

`/usr/lib/nagios/plugins/`

Important plugins:

- `check_http` – Checks HTTP availability.
- `check_disk` – Monitors disk usage.
- `check_load` – Monitors system load.

Test HTTP manually:

```bash
/usr/lib/nagios/plugins/check_http -H localhost -p 80
```

Expected result:

`HTTP OK: HTTP/1.1 200 OK`

## 5. Custom Nagios Configuration

Configuration file:

`/etc/nagios4/conf.d/autoops.cfg`

The configuration defines a custom command and an HTTP monitoring service.

```text
define command {
    command_name    check_autoops_http
    command_line    /usr/lib/nagios/plugins/check_http -H $HOSTADDRESS$ -p 80
}

define service {
    use                     local-service
    host_name               localhost
    service_description     AutoOps Nginx HTTP
    check_command           check_autoops_http
}
```

The command executes the check_http plugin against the local Nginx server on port 80.

## 6. Configuration Validation

Before restarting Nagios, the configuration was validated using:

```bash
sudo nagios4 -v /etc/nagios4/nagios.cfg
```

Result:
- Total Warnings: 0
- Total Errors: 0
- Configuration validation successful.

## 7. Service Management

Restart Nagios:

```bash
sudo systemctl restart nagios4
```

Enable automatic startup:

```bash
sudo systemctl enable nagios4
```

Check service status:

```bash
sudo systemctl status nagios4
```

## 8. Failure Detection Experiment

The Nginx service was stopped to simulate a web server failure:

```bash
sudo systemctl stop nginx
```

The HTTP plugin returned:

`HTTP CRITICAL - Unable to open TCP socket`

The connection was refused because Nginx was unavailable.

Nagios recorded the following states:

- CRITICAL – SOFT attempt 1
- CRITICAL – SOFT attempt 2
- CRITICAL – SOFT attempt 3
- CRITICAL – HARD attempt 4

This demonstrated Nagios failure detection and retry handling.

## 9. Recovery Testing

Nginx was restarted:

```bash
sudo systemctl start nginx
```

Nagios subsequently recorded:

`OK;HARD;4`

Plugin output:

`HTTP OK: HTTP/1.1 200 OK`

This confirmed successful recovery after the web server was restarted.

## 10. Conclusion

Nagios Core was successfully installed and integrated into the AutoOps project.

A custom HTTP monitoring command and service were configured to monitor Nginx. Configuration validation completed without errors or warnings.

The failure and recovery experiment demonstrated that Nagios can detect HTTP service failures, retry checks, report CRITICAL states, and recognize recovery when the web server becomes available again.
