#!/bin/sh
# Run with Lean 4.36.0-rc2 (no mathlib or external solver required).
set -eu
cd "$(dirname "$0")"
export LEAN_PATH=".:${LEAN_PATH:-}"
lean --version
for module in GreedyCore9 FifthCoverBase9 FifthCover09 FifthCover19 FifthCover29 FifthCover39 FifthCover49 FifthCover59 FifthExclusion9 FifthBridge9 FifthUpper9 FifthFormula9 RepSearch9 GreedyPrefix9 FourPrefix9 FifthOriginal9; do
  lean -o "$module.olean" "$module.lean"
done
