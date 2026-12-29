#!/bin/bash

CONTAINER="apache-monitoring"
LOG_FILE="/home/student/devops-project/docker_monitor.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if sudo docker inspect -f '{{.State.Running}}' "$CONTAINER" 2>/dev/null | grep -qx true; then
    if [ "$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 http://localhost:8080)" = "200" ]; then
        echo "$TIMESTAMP - Docker container and application are healthy" | tee -a "$LOG_FILE"
        exit 0
    fi
fi

echo "$TIMESTAMP - ALERT: Docker container or application is unhealthy" | tee -a "$LOG_FILE"
exit 1
