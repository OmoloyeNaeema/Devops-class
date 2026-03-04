Project 2: System Health Monitor & Report Generator

**Objective:** Generates a professional system health report.

## Features
- Generates `health-report-YYYY-MM-DD.txt`.
- Includes:
  - Hostname, OS, Kernel version, Uptime
  - CPU load, Memory usage, Disk usage
  - Top 5 CPU-consuming processes
- Threshold alerts if Disk or Memory usage > 80% (logs warnings in `alerts.log`).

## Usage

1. Navigate to the folder
-cd project2_system_health

-Make the script executable:

-chmod +x system_health.sh

-Run the script:./system_health.sh

-The script will generate a report file in the folder.

-Any warnings are appended to alerts.log.
