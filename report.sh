#!/bin/bash
# report.sh ummarizes targeted ports
# ussage: bash report.sh clean_log.csv

CLEAN_LOG="$1"

echo "target port analysis"
echo "--------------------"

# filter for failures
# grab 'port' followed by any characters then numbers
# grab strictly the digits from that result
# count and sort numerically ascending by port number
grep "Failed password" "$CLEAN_LOG" | grep -o 'port[^0-9]*[0-9]\{1,\}' | grep -o '[0-9]\{1,\}' | sort -n | uniq -c | while read count port; do
    printf "Port %-8s : %d attempts\n" "$port" "$count"
done
