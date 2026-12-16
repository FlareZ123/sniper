#!/bin/sh
set -eu
LEAN=${LEAN:-lean}
HERE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$HERE"
"$LEAN" AUValuation15.lean
"$LEAN" AUCyclicField77.lean
"$LEAN" AUSmallFields77.lean
"$LEAN" AURankOneSum87.lean
"$LEAN" -o AUValuation15.olean AUValuation15.lean
LEAN_PATH="$HERE" "$LEAN" AURankFiveReview87.lean
rm -f AUValuation15.olean
