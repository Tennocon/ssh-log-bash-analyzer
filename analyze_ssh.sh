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

# 動態尋找 "from" 後一格作為 IP（自動兼容 invalid user 格式）
echo "[!] Top Failed Source IPs:"
grep "Failed password" "$LOG_FILE" \
    | awk '{for(i=1;i<=NF;i++) if($i=="from") print $(i+1)}' \
    | sort | uniq -c | sort -nr
echo ""

# 動態尋找 "from" 前一格作為用戶名（自動兼容 invalid user 格式）
echo "[*] Top Targeted Usernames:"
grep "Failed password" "$LOG_FILE" \
    | awk '{for(i=1;i<=NF;i++) if($i=="from") print $(i-1)}' \
    | sort | uniq -c | sort -nr
echo "========================================"
