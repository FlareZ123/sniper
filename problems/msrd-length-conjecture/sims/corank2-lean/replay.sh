#!/bin/sh
# Replay the exact finite modules in a temporary directory.
# Set LEAN to an absolute path to the Lean 4.36.0-rc2 binary if needed.
set -eu
LEAN=$(command -v "${LEAN:-lean}")
src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cp "$src"/*.lean "$tmp/"
cd "$tmp"
export LEAN_PATH="$tmp${LEAN_PATH:+:$LEAN_PATH}"
"$LEAN" -o CorankTwoCore.olean CorankTwoCore.lean
for s in 1 2 3; do
    for g in 0 1; do
        mod=CorankTwo${s}_${g}
        "$LEAN" -o "$mod.olean" "$mod.lean"
    done
done
"$LEAN" CorankTwoAgent56.lean
