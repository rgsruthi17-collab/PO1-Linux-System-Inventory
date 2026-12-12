#!/bin/bash

REPORT="system_inventory_$(date +%Y%m%d_%H%M%S).txt"

{
echo "LINUX SYSTEM INVENTORY REPORT"
echo "Date: $(date)"
echo "--------------------------------"

echo "HOSTNAME:"
hostname

echo "OPERATING SYSTEM:"
cat /etc/os-release

echo "KERNEL:"
uname -a

echo "CPU INFORMATION:"
lscpu

echo "MEMORY:"
free -h

echo "DISK USAGE:"
df -h

echo "NETWORK INTERFACES:"
ip -br addr

echo "LOGGED-IN USERS:"
who

echo "SYSTEM UPTIME:"
uptime

} > "$REPORT"

echo "Report generated: $REPORT"

