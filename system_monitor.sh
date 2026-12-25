#!/bin/bash

# Linux System Resource Monitoring Script
# Monitor CPU, Memory, and Disk Usage

THRESHOLD=80
# CPU Usage Monitoring

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}')

CPU_USAGE=$(awk "BEGIN {printf \"%.0f\", 100 - $CPU_IDLE}")

echo "CPU Usage: $CPU_USAGE%"
if [ "$CPU_USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: High CPU Usage detected!"
else
    echo "CPU Usage is Normal"
fi


# Memory Usage Monitoring

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory Usage: $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: High Memory Usage detected!"
else
    echo "Memory Usage is Normal"
fi

