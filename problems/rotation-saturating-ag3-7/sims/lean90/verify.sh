#!/bin/sh
set -eu
cd "$(dirname "$0")"
lean --version
python3 generate.py
export LEAN_PATH=".$(if [ -n "${LEAN_PATH:-}" ]; then printf ':%s' "$LEAN_PATH"; fi)"
for m in RotationCore RotationStructure RotationFiber RotationTables RotationProfileCore; do
  lean -o "$m.olean" "$m.lean"
done
for a in $(seq 0 15); do
  m="RotationCheck$a"
  lean -o "$m.olean" "$m.lean"
done
for m in RotationProfileCert RotationMain; do
  lean -o "$m.olean" "$m.lean"
done
