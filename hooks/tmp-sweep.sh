#!/bin/sh
set -eu
dry=0
[ "${1:-}" = "-n" ] && { dry=1; shift; }
found=0
for f in ${1:-/tmp/*.bak}; do
  [ -e "$f" ] || continue
  found=$((found + 1))
  [ "$dry" -eq 0 ] && rm -f "$f"
done
printf 'matched=%d dry_run=%d\n' "$found" "$dry"