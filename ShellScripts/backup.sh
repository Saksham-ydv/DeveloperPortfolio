#!/usr/bin/env bash
# Author: Saksham Yadav
# CS Fundamentals Capstone - Q2B: Folder Backup

set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

source_dir=$(realpath "$1" 2>/dev/null || true)
if [[ -z "$source_dir" || ! -d "$source_dir" ]]; then
    echo "Error: the provided folder does not exist."
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
archive_name="backup_${timestamp}.tar.gz"
archive_path="$backup_dir/$archive_name"

tar -czf "$archive_path" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"

archive_size=$(du -h "$archive_path" | awk '{print $1}')
printf 'Backup created successfully: %s (Size: %s)\n' "$archive_name" "$archive_size"

printf '%s | SUCCESS | %s | Size: %s\n' "$timestamp" "$archive_name" "$archive_size" >> "$backup_dir/backup.log"
