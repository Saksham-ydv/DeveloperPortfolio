#!/usr/bin/env bash
# Display a short system information report.
set -u

echo "System Information"
echo "------------------"
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Host: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Architecture: $(uname -m)"

if command -v lscpu >/dev/null 2>&1; then
    echo "CPU:"
    lscpu | grep -E 'Model name|CPU\(s\)' | head -n 2
fi

if command -v free >/dev/null 2>&1; then
    echo "Memory:"
    free -h
fi

echo "Disk:"
df -h .
