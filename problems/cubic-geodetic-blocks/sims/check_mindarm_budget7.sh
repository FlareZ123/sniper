#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$PWD${LEAN_PATH:+:$LEAN_PATH}"
lean -o "$tmp/MinDArm90Budget7Defs.olean" MinDArm90Budget7Defs.lean
for i in $(seq 1 16); do
  lean -o "$tmp/MinDArm90Budget7Part${i}.olean" "MinDArm90Budget7Part${i}.lean"
done
lean --error=hasSorry MinDArm90Budget7.lean
lean --error=hasSorry MinCArmEquality.lean
python3 min_d_arm90_budget7.py
