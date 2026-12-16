#!/bin/sh
# Run from the directory containing the eight finite-certificate sources,
# or pass that directory as the sole argument. Requires Lean 4.36.0-rc2.
set -eu
proof_dir="${1:-.}"
cd "$proof_dir"
export LEAN_PATH=".${LEAN_PATH:+:$LEAN_PATH}"
for proof_module in OddFinite91 OddFinite91Dynamic OddFinite91Static1 OddFinite91Static2 OddFinite91Static3 OddFinite91Static4 OddFinite91Static5 OddFinite91Complete
do
  lean --trust=0 --error=hasSorry -DwarningAsError=true -o "$proof_module.olean" "$proof_module.lean"
  leanchecker --verbose "$proof_module"
done
