#!/usr/bin/env bash
# Split a model file into 1 MiB parts, the size the settings window downloads.
# Usage: ./split_chunks.sh mangrs-ngram-v1.1.bin
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
file=$1
mkdir -p "$here/model"
split -b 1048576 -d -a 3 "$file" "$here/model/$(basename "$file").part"
total=0
for part in "$here/model/$(basename "$file")".part*; do
    total=$((total + $(stat -c%s "$part")))
done
[[ $total -eq $(stat -c%s "$file") ]] || { echo "size mismatch" >&2; exit 1; }
echo "parts: $(ls "$here/model"/*.part* | wc -l), total: $total bytes"
