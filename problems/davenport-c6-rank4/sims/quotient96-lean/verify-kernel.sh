#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PROBLEM="$(cd "$HERE/../.." && pwd)"
ONE="$PROBLEM/sims/one-double79"
export LEAN_PATH="$HERE:$ONE${LEAN_PATH:+:$LEAN_PATH}"
compile() {
  local dir="$1" module="$2"
  echo "==> kernel-check $module"
  lean --trust=0 -DwarningAsError=true -o "$dir/$module.olean" "$dir/$module.lean"
}
compile "$ONE" MeetPairs79
compile "$ONE" SortedMeet65
for module in Quotient96 Mask96 Checker96 Cover96 Linear96 Ordered96 Witness96 Split96 Adapter96; do
  compile "$HERE" "$module"
done
