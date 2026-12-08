#!/usr/bin/env bash
set -euo pipefail
export LEAN_PATH=.
python3 gen_moments.py
for h in $(seq 0 10); do
  echo "START ROW $h $(date -u)"
  lean -j1 -o "Scalar39MomentRow$h.olean" "Scalar39MomentRow$h.lean"
  echo "PASS ROW $h $(date -u)"
done
