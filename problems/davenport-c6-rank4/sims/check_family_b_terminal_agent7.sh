#!/usr/bin/env bash
set -euo pipefail

root="problems/davenport-c6-rank4/sims"
cd "$root"
build="/tmp/sniper-agent7-davenport"
mkdir -p "$build"
flags=(--trust=0 --error=hasSorry -DwarningAsError=true)
qpath="$PWD/quotient96-lean"
mpath="$PWD/one-double79"

lean "${flags[@]}" -o "$build/OriginalDavenport42.olean" OriginalDavenport42.lean
LEAN_PATH="$build:$PWD" lean "${flags[@]}" -o "$build/Compression42.olean" Compression42.lean
LEAN_PATH="$build:$PWD" lean "${flags[@]}" -o "$build/TerminalBridge42.olean" TerminalBridge42.lean
LEAN_PATH="$build:$mpath" lean "${flags[@]}" -o "$build/MeetPairs79.olean" "$mpath/MeetPairs79.lean"
LEAN_PATH="$build:$qpath" lean "${flags[@]}" -o "$build/Quotient96.olean" "$qpath/Quotient96.lean"
LEAN_PATH="$build:$mpath:$qpath:$PWD" lean "${flags[@]}" -o "$build/Adapter96.olean" "$qpath/Adapter96.lean"
LEAN_PATH="$build:$mpath:$qpath:$PWD" lean "${flags[@]}" FamilyBTerminalAgent7.lean 2>&1 | tee "$build/family-b-terminal-axioms.txt"
LEAN_PATH="$build:$mpath:$qpath:$PWD" lean "${flags[@]}" FamilyBQuotientAgent7.lean 2>&1 | tee "$build/family-b-quotient-axioms.txt"

if grep -q 'sorryAx' "$build/family-b-terminal-axioms.txt" "$build/family-b-quotient-axioms.txt"; then
  echo "Unexpected sorryAx in family-B terminal bridge" >&2
  exit 1
fi

echo "Family-B terminal and quotient-profile composition theorems kernel-checked with no sorryAx."
