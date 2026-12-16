#!/usr/bin/env bash
set -euo pipefail

root="problems/davenport-c6-rank4/sims"
cd "$root"
build="/tmp/sniper-agent7-davenport"
mkdir -p "$build"
flags=(--trust=0 --error=hasSorry -DwarningAsError=true)

lean "${flags[@]}" -o "$build/OriginalDavenport42.olean" OriginalDavenport42.lean
LEAN_PATH="$build:$PWD" lean "${flags[@]}" -o "$build/Compression42.olean" Compression42.lean
LEAN_PATH="$build:$PWD" lean "${flags[@]}" -o "$build/TerminalBridge42.olean" TerminalBridge42.lean
LEAN_PATH="$build:$PWD" lean "${flags[@]}" FamilyBTerminalAgent7.lean 2>&1 | tee "$build/family-b-axioms.txt"

if grep -q 'sorryAx' "$build/family-b-axioms.txt"; then
  echo "Unexpected sorryAx in familyB_terminal_no_atom" >&2
  exit 1
fi

echo "Family-B compression-to-terminal theorem kernel-checked with no sorryAx."
