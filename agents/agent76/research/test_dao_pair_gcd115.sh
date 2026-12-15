#!/usr/bin/env bash
set -euo pipefail

python3 problems/dao-four-cubes-membership/sims/dao_pair_gcd115.py \
  | tee "${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-python.log"
grep -F 'PASS lanes=9 local_states=13292' "${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-python.log"

lean_file=problems/dao-four-cubes-membership/sims/DaoPairGcd115.lean
lean --trust=0 --error=hasSorry -DwarningAsError=true "$lean_file"

out="${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-olean"
mkdir -p "$out"
lean -o "$out/DaoPairGcd115.olean" "$lean_file"
LEAN_PATH="$out" leanchecker DaoPairGcd115
