#!/usr/bin/env bash
set -euo pipefail

python3 problems/dao-four-cubes-membership/sims/dao_pair_gcd115.py \
  | tee "${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-python.log"
grep -F 'PASS lanes=9 local_states=13292' "${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-python.log"

out="${RUNNER_TEMP:-/tmp}/dao-pair-gcd115-olean"
mkdir -p "$out"
for lean_file in \
  problems/dao-four-cubes-membership/sims/DaoPairGcd115.lean \
  agents/agent76/research/DaoPairGcd115Frontier.lean; do
  lean --trust=0 --error=hasSorry -DwarningAsError=true "$lean_file"
  module="$(basename "$lean_file" .lean)"
  lean -o "$out/$module.olean" "$lean_file"
  LEAN_PATH="$out" leanchecker "$module"
done
