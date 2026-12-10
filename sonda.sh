#!/bin/bash
# Sonda ICMP para monitoreo de conectividad y registro en log
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
TARGET_IP="8.8.8.8"
LOG_FILE="/home/xan/sonda-icmp/sonda.log"
TIMESTAMP="$(/usr/bin/date +"%Y-%m-%d %H:%M:%S")"

PING="/usr/bin/ping"

if   $PING -c 1 -W 2    $TARGET_IP        > /dev/null 2>&1
then echo "[$TIMESTAMP] $TARGET_IP UP  " >> "$LOG_FILE"
else echo "[$TIMESTAMP] $TARGET_IP DOWN" >> "$LOG_FILE"
fi 
