#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_PATH="$PWD${LEAN_PATH:+:$LEAN_PATH}"
L="${LEAN:-lean}"
run() { echo "Checking $1"; "$L" --error=hasSorry -DwarningAsError=true -o "$1.olean" "$1.lean"; }
run RichPlane8
run RichCurveCover8
for n in RichCurve[0-9]*.lean; do run "${n%.lean}"; done
run RichCurveAll8
