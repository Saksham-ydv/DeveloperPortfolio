#!/usr/bin/env bash
# Author: Saksham Yadav
# CS Fundamentals Capstone - Q2A: System Information Report

set -u

STUDENT_NAME="Saksham Yadav"
ROLL_NUMBER="ADD_YOUR_ROLL_NUMBER"

echo "========================================"
echo "System Information Report"
echo "Name: $STUDENT_NAME"
echo "Roll Number: $ROLL_NUMBER"
echo "Date: $(date)"
echo "========================================"

if command -v lscpu >/dev/null 2>&1; then
    cpu_model=$(lscpu | awk -F: '/^Model name:/ {sub(/^[ \t]+/, "", $2); print $2; exit}')
    cpu_cores=$(lscpu | awk -F: '/^Core(s) per socket:/ {gsub(/^[ \t]+/, "", $2); cores=$2} /^Socket(s):/ {gsub(/^[ \t]+/, "", $2); sockets=$2} END {if (cores && sockets) print cores * sockets; else print "Not available"}')
    echo "CPU Model: ${cpu_model:-Not available}"
    echo "Number of CPU cores: ${cpu_cores:-Not available}"
else
    echo "CPU information: lscpu command not found"
fi

if command -v free >/dev/null 2>&1; then
    echo
    echo "Memory:"
    free -h | awk '/^Mem:/ {printf "Total RAM: %s\nUsed RAM: %s\n", $2, $3}'
else
    echo "Memory information: free command not found"
fi

echo
echo "Top 3 processes by CPU usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "Report generated successfully."
