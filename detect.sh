#!/bin/bash
# detect.sh :identifies brute force attackers

CLEAN_LOG="$1"
WHITELIST="$2"
OUTPUT_FILE="$3"

# clear/create output file
> "$OUTPUT_FILE"

# only extract pnly the ip address pattern from failed attempts
grep "Failed password" "$CLEAN_LOG" | grep -o '[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}' | sort | uniq -c | while read count ip; do
    
    # threshold check: only more than 10 attempts
    if [ "$count" -gt 10 ]; then
        is_whitelisted=0
        
        # constraint complaint :manual shell loop to check whitelist
        while read w_ip; do
            # sanitize whitelist ip to remove invisible carriage returns or spaces
            w_ip=$(echo "$w_ip" | tr -d '\r\n ')
            
            if [ "$ip" = "$w_ip" ] && [ -n "$ip" ]; then
                is_whitelisted=1
                break
            fi
        done < "$WHITELIST"

        # if not in the whitelist, generate the iptables command
        if [ "$is_whitelisted" -eq 0 ]; then
            echo "iptables -A INPUT -s $ip -j DROP # Blocked after $count failed attempts" >> "$OUTPUT_FILE"
        fi
    fi
done
