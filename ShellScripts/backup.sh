#!/usr/bin/env bash
# Create a compressed backup of one directory.
set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo "Usage: $0 SOURCE_DIRECTORY DESTINATION_DIRECTORY"
    exit 1
fi

source_dir=$1
destination_dir=$2

if [[ ! -d "$source_dir" ]]; then
    echo "Error: source directory does not exist."
    exit 1
fi

mkdir -p "$destination_dir"
source_name=$(basename "$source_dir")
timestamp=$(date +"%Y%m%d_%H%M%S")
archive="$destination_dir/${source_name}_${timestamp}.tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$source_name"
echo "Backup created: $archive"
