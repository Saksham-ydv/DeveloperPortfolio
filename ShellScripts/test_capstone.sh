#!/usr/bin/env bash
# Author: Saksham Yadav
# Basic checks for the two capstone shell scripts.

set -euo pipefail

ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

mkdir -p "$TEMP_DIR/source folder" "$TEMP_DIR/home"
printf 'test file\n' > "$TEMP_DIR/source folder/notes.txt"

report=$(bash "$ROOT/ShellScripts/sysinfo.sh")
grep -Fq "Name: Saksham Yadav" <<< "$report"
grep -Fq "Top 3 processes by CPU usage:" <<< "$report"
grep -Fq "Report generated successfully." <<< "$report"

missing_arg_output=$(bash "$ROOT/ShellScripts/backup.sh" 2>&1 || true)
grep -Fq "Usage: ./backup.sh <folder>" <<< "$missing_arg_output"

if HOME="$TEMP_DIR/home" bash "$ROOT/ShellScripts/backup.sh" "$TEMP_DIR/not-found" >/dev/null 2>&1; then
    echo "FAIL: a missing source directory was accepted." >&2
    exit 1
fi

HOME="$TEMP_DIR/home" bash "$ROOT/ShellScripts/backup.sh" "$TEMP_DIR/source folder"
backup_dir="$TEMP_DIR/home/DeveloperPortfolio_Backups"
archive=$(find "$backup_dir" -maxdepth 1 -type f -name 'backup_*.tar.gz' -print -quit)

[[ -n "$archive" && -s "$archive" ]]
tar -tzf "$archive" | grep -Fxq 'source folder/notes.txt'
grep -Fq "SUCCESS" "$backup_dir/backup.log"

echo "PASS: system report and backup checks completed."
