#!/bin/bash
echo "====================================================="
echo "         SYSTEM MONITORING REPORT"
echo "====================================================="

echo "Date and Time:"
date

echo "System Information:"
uname -a

echo "System Uptime:"
uptime

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h

echo "Top 5 Running Processes:"
ps -eo pid,comm,pcpu,pmem --sort=-pcpu | head -n 6

echo "Monitoring Completed"
