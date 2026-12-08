#!/usr/bin/env bash
# Join the parts in model/ back into one model file. Parts are left in place so
# the clone stays clean; pass a directory to write the merged file elsewhere.
# Usage: ./merge_chunks.sh [out_dir]
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
out_dir=${1:-$here}
mkdir -p "$out_dir"

for first in "$here"/model/*.part000; do
    [[ -e "$first" ]] || continue
    base=$(basename "${first%.part000}")
    echo "Merging: $base"
    cat "$here/model/$base".part* > "$out_dir/$base"
    want=$(cat "$here/model/$base".part* | stat -c%s /dev/stdin)
    got=$(stat -c%s "$out_dir/$base")
    [[ $got -eq $want ]] || { echo "  size mismatch: $got != $want" >&2; exit 1; }
    echo "  verified: $got bytes"
done
