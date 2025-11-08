#!/usr/bin/env bash
set -euo pipefail

echo "=== SYSTEM HEALTH REPORT ==="
echo "Generated on: $(date)"
echo
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo
echo "Logged-in users:"
who
echo
echo "Disk usage:"
df -h --total | grep total
echo
echo "Top 5 memory-consuming processes:"
ps -eo user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command --sort=-%mem | head -n 6
