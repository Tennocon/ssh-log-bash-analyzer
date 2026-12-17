#!/usr/bin/env bash

LOG_FILE="$1"

if [ -z "$LOG_FILE" ]; then
    echo "Usage: ./analyze_ssh.sh <path-to-log-file>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File not found -> $LOG_FILE"
    exit 1
fi

echo "========================================"
echo " SSH Auth Log Summary: $LOG_FILE"
echo "========================================"

FAILED_COUNT=$(grep -c "Failed password" "$LOG_FILE")
ACCEPTED_COUNT=$(grep -c "Accepted password" "$LOG_FILE")

echo "Total failed logins   : $FAILED_COUNT"
echo "Total accepted logins : $ACCEPTED_COUNT"
echo "----------------------------------------"

echo "[!] Top Failed Source IPs:"
grep "Failed password" "$LOG_FILE" | awk '{print $10}' | sort | uniq -c | sort -nr
echo ""

echo "[*] Top Targeted Usernames:"
grep "Failed password" "$LOG_FILE" | awk '{print $8}' | sort | uniq -c | sort -nr
echo "========================================"
