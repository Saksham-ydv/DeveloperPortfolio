#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

mkdir -p "$TEMP_DIR/source folder"
printf 'test file\n' > "$TEMP_DIR/source folder/notes.txt"

report=$(bash "$ROOT/ShellScripts/sysinfo.sh")
grep -Fq "System Information" <<< "$report"
grep -Fq "Architecture:" <<< "$report"

bash "$ROOT/ShellScripts/backup.sh" "$TEMP_DIR/source folder" "$TEMP_DIR/backups"
archive=$(find "$TEMP_DIR/backups" -maxdepth 1 -type f -name '*.tar.gz' -print -quit)
[[ -n "$archive" && -s "$archive" ]]
tar -tzf "$archive" | grep -Fxq 'source folder/notes.txt'

if bash "$ROOT/ShellScripts/backup.sh" >/dev/null 2>&1; then
    echo "FAIL: missing arguments were accepted." >&2
    exit 1
fi

if bash "$ROOT/ShellScripts/backup.sh" "$TEMP_DIR/not-found" "$TEMP_DIR/backups" >/dev/null 2>&1; then
    echo "FAIL: missing source directory was accepted." >&2
    exit 1
fi

echo "PASS: system report and backup script checks."
