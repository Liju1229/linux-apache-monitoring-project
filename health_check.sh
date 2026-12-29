#!/bin/bash
URL="http://localhost"
STATUS=$(curl -s -o  /dev/null -w "%{http_code}" --max-time 5 "$URL")
if [ "$STATUS" = "200" ] ; then
	echo "$(date '+%y-%m-%d %H:%M:%S') -  Application is Running"
    exit 0
else
	echo " $(date '+%y-%m-%d %H:%M:%S')- Alert: Application is down"
    exit 1
fi





