#!/bin/sh
set -eu
# Run from the repository root, or set SKEW37_DIR for the source directory.
LEAN=${LEAN:-lean}
source_dir=${SKEW37_DIR:-problems/skew-fkm-shift-bound/sims}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cp "$source_dir/SkewBulk37.lean" "$tmp/SkewBulk37.lean"
cd "$tmp"
"$LEAN" --trust=0 -o SkewBulk37.olean SkewBulk37.lean
export LEAN_PATH="$tmp${LEAN_PATH:+:$LEAN_PATH}"
if [ "$#" -eq 0 ]; then set -- 0 1 2 3 4 5 6 7 8 9 10 11 12; fi
for n do
  case "$n" in 0|1|2|3|4|5|6|7|8|9|10|11|12) ;; *) exit 2 ;; esac
  cat > Row.lean <<EOR
import SkewBulk37
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem row : (List.range 13).all (SkewBulk37.check $n) = true := by decide
#print axioms row
EOR
  "$LEAN" --trust=0 Row.lean
  echo "checked bulk grid row $n"
done
