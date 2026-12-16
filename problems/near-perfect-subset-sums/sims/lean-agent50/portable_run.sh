#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH=.
LEAN=${LEAN:-lean}
for mod in Scalar39Bool Scalar39Coverage Scalar39Packing Scalar39Rotation Scalar39DP Scalar39Indexed; do
  "$LEAN" -j1 -o "$mod.olean" "$mod.lean"
done
python3 gen_bool.py
while read -r i s n c w; do
  echo "START $i $s $n $c $w"
  "$LEAN" -j1 -o "Scalar39Check$i.olean" "Scalar39Check$i.lean"
  echo "PASS $i"
done < boolchunks.txt
"$LEAN" -j1 -o Scalar39CompleteBool.olean Scalar39CompleteBool.lean
