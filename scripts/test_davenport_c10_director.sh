#!/usr/bin/env bash
set -euo pipefail

SIMS="problems/davenport-c6-rank4/sims"
export LEAN_PATH="$SIMS${LEAN_PATH:+:$LEAN_PATH}"

compile() {
  local module="$1"
  echo "==> Lean kernel check: $module"
  lean --trust=0 -DwarningAsError=true -o "$SIMS/$module.olean" "$SIMS/$module.lean"
}

compile OriginalDavenport42
compile Compression42
compile TerminalBridge42
compile RankTwo42
compile Rank3FullSpan42
compile BinaryCoverKernel48
compile PunctureOdd42
compile CompressionBridge33

echo "All eight Lean modules passed with trust=0 and warnings treated as errors."
