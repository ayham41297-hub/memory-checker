#!/bin/bash
# Check if memory usage is above a certain threshold and alert if it is.
if [[ $1 == -h ]]; then
    echo "warning: make sure to run this script in the background to continuously monitor memory usage,and install 'bc' if you don't have it already."
    echo "-t, --threshold: Set the memory usage threshold (in percentage) for alerts."
    echo "Usage: $0 -t <threshold>"
    echo "Example: $0 -t 80 &"
    exit 1
fi

if [[ $1 == -t || $1 == --threshold ]]; then
    threshold=$2
else
    threshold=$1
fi
memory_usage=$(free | awk ' $1 == "Mem:" {print $3/$2 * 100.0 }   ')
while true; do
    sleep 1m # Check every 5 minutes (adjust as needed)
 if (( $(echo "$memory_usage > $threshold" | bc -l) )); then
    notify-send "Memory usage is above threshold: $memory_usage%"
    # Add your alerting mechanism here (e.g., send email, log to file, etc.)

 fi
done