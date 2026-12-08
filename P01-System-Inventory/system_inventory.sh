#!/bin/bash

# Linux System Inventory and Configuration Audit

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p reports

REPORT="reports/system_inventory_$TIMESTAMP.txt"

{
    echo "======================================"
    echo " LINUX SYSTEM INVENTORY REPORT"
    echo "======================================"

    echo "Date: $(date)"
    echo "Hostname: $(hostname)"

    echo ""
    echo "1. OPERATING SYSTEM"
    cat /etc/os-release

    echo ""
    echo "2. KERNEL VERSION"
    uname -r

    echo ""
    echo "3. CPU DETAILS"
    lscpu

    echo ""
    echo "4. MEMORY UTILIZATION"
    free -h

    echo ""
    echo "5. DISK UTILIZATION"
    df -hT

    echo ""
    echo "6. NETWORK INTERFACES"
    ip link show

    echo ""
    echo "7. IP ADDRESSES"
    ip addr show

    echo ""
    echo "8. LOGGED-IN USERS"
    who

    echo ""
    echo "9. SYSTEM UPTIME"
    uptime

    echo ""
    echo "======================================"
    echo " END OF REPORT"
    echo "======================================"

} > "$REPORT"

echo "Report generated successfully!"
echo "Location: $REPORT"
