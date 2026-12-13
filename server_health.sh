
#!/bin/bash

# DevOps Server Health Check
# Day 2 Practical Project

echo "=================================="
echo "       SERVER HEALTH REPORT"
echo "=================================="

echo ""
echo "1. HOSTNAME"
hostname

echo ""
echo "2. SYSTEM UPTIME"
uptime

echo ""
echo "3. CPU USAGE"

CPU_USAGE=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

echo "CPU Usage: ${CPU_USAGE}%"

echo ""
echo "4. MEMORY USAGE"

MEMORY_USAGE=$(free | awk '/Mem:/ {
    printf "%.2f", ($2-$7)/$2*100
}')

echo "Memory Usage: ${MEMORY_USAGE}%"

echo ""
echo "5. DISK USAGE"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Root Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is HIGH!"
else
    echo "Disk status: HEALTHY"
fi

echo ""
echo "6. NGINX STATUS"

NGINX_STATUS=$(systemctl is-active nginx)

if [ "$NGINX_STATUS" = "active" ]; then
    echo "Nginx: RUNNING"
else
    echo "WARNING: Nginx is NOT RUNNING!"
fi

echo ""
echo "7. TOP 5 CPU PROCESSES"

ps -eo pid,comm,%cpu --sort=-%cpu | head -6

echo ""
echo "=================================="
echo "       HEALTH CHECK COMPLETED"
echo "=================================="
