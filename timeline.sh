#!/bin/bash
# timeline.sh aaggregates failed requests by hour
# usage: bash timeline.sh clean_log.csv

CLEAN_LOG="$1"

# filter for failures
# only extract the time pattern 
# cut off the minutes and seconds to leave just the hour
# count and sort in ascending order
grep "Failed password" "$CLEAN_LOG" | grep -o '[0-9]\{2\}:[0-9]\{2\}:[0-9]\{2\}' | cut -d':' -f1 | sort | uniq -c | while read count hour; do
    echo "Hour $hour: $count failed attempts"
done
