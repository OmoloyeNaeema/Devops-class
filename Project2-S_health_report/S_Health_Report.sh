#!/bin/bash

DATE=$(date +"%Y-%m-%d")
REPORT="health_report-$DATE.txt"
ALERTS="alerts.log"


generate_report() {
	echo "System Health Report - $DATE" > "$REPORT"
	echo "================================" >> "$REPORT" 


#System Information
	echo "Hostname: $(hostname)" >> "$REPORT"
	echo "OS: $(uname -o)" >> "$REPORT"
	echo "Kernel Version: $(uname -r)" >> "$REPORT"
	echo "Uptime: $(uptime -p)" >> "$REPORT"
	echo "" >> "$REPORT"


#CPU LOAD
	CPU_LOAD=$(top -bn1 | grep "load average" | awk '{print $10,$11,$12}')
	echo "CPU Load (1,5,15 min): $CPU_LOAD" >> "$REPORT"

#Memory Usage
	MEM_TOTAL=$(free -h | awk '/Mem/ {print $2}')
	MEM_USED=$(free -h | awk '/Mem/ {print $3}')
	MEM_PERCENT=$(free | awk '/Mem/ {printf "%.0f", $3/$2*100}')
	echo "Memory Usage: $MEM_USED / $MEM_TOTAL ($MEM_PERCENT%)" >> "$REPORT"

#Disk usage
	DISK_PERCENT=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
	DISK_USAGE=$(df -h / | awk 'NR==2 {print $3 "/" $2}')
	echo "Disk usage: $DISK_USAGE ($DISK_PERCENT%)" >> "$REPORT"
	echo "" >> "$REPORT"

#Top 5 CPU consuming processess
	echo "Top 5 CPU-Consuming Processes:" >> "$REPORT"
	echo "" >> "$REPORT"
#Threshold alerts
if [ "$MEM_PERCENT" -gt 80 ]; then
	echo "$(date) | Disk usage high: $DISK_PERCENT%" >> "$ALERTS"
	echo "WARNING: Disk usage above 80%" >> "$REPORT"
fi

echo "Report generated: $REPORT"

}
