#!/bin/bash
#
# health-check.sh - Quick system health check
# Author: dditsupport
#

set -uo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Thresholds
DISK_THRESHOLD=70
LOAD_THRESHOLD=1.5

echo "============================================"
echo "  HEALTH CHECK - $(hostname) - $(date +%H:%M:%S)"
echo "============================================"

# --- Disk check ---
echo ""
echo "[DISK USAGE]"
df -h | awk 'NR>1 && $1 !~ /tmpfs|udev/ {print $0}' | while read line; do
    usage=$(echo "$line" | awk '{print $5}' | tr -d '%')
    mount=$(echo "$line" | awk '{print $6}')
    if [[ $usage -gt $DISK_THRESHOLD ]]; then
        echo -e "  ${RED}WARN${NC}: $mount at ${usage}%"
    else
        echo -e "  ${GREEN}OK${NC}:   $mount at ${usage}%"
    fi
done

# --- Service check ---
echo ""
echo "[CRITICAL SERVICES]"
SERVICES=("ssh" "systemd-resolved" "cron")
for svc in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$svc"; then
        echo -e "  ${GREEN}OK${NC}:   $svc is running"
    else
        echo -e "  ${RED}FAIL${NC}: $svc is NOT running"
    fi
done

# --- Network check ---
echo ""
echo "[NETWORK]"
if ping -c 1 -W 2 8.8.8.8 &>/dev/null; then
    echo -e "  ${GREEN}OK${NC}:   Internet reachable"
else
    echo -e "  ${RED}FAIL${NC}: Internet NOT reachable"
fi

echo ""
echo "============================================"
