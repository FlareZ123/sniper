#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel)"
src="$repo_root/problems/metric-dimension-cyclomatic-fpt/sims"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

check_blob() {
  local file="$1" expected="$2" actual
  actual="$(git -C "$repo_root" hash-object "$src/$file")"
  if [[ "$actual" != "$expected" ]]; then
    echo "Pinned source mismatch: $file expected=$expected actual=$actual" >&2
    exit 1
  fi
}

check_blob CyclomaticHardness2.lean.gz f4eff9ff2fd8aaf58468236a2a62ffd27eb4b2db
check_blob CyclomaticCompanions.lean.gz 3f253fbb435d34b0139aaadb4f6d46ecc6cc78b1
check_blob cyclomatic_hardness.py.gz ee26f9d50d92fa0c79e2a3b2986c6c217c39baa6
check_blob edge_cyclomatic.py.gz 858d121d31d20873546b4494cc10bdac1e4ca96a
check_blob metric_companions_check.py.gz b27a5319ab19a478a460c42afa7feb1b9b4ae301

gzip -dc "$src/CyclomaticHardness2.lean.gz" > "$work/CyclomaticHardness2.lean"
gzip -dc "$src/CyclomaticCompanions.lean.gz" > "$work/CyclomaticCompanions.lean"
gzip -dc "$src/cyclomatic_hardness.py.gz" > "$work/cyclomatic_hardness.py"
gzip -dc "$src/edge_cyclomatic.py.gz" > "$work/edge_cyclomatic.py"
gzip -dc "$src/metric_companions_check.py.gz" > "$work/metric_companions_check.py"

cd "$work"
lean --trust=0 --error=hasSorry -DwarningAsError=true -o CyclomaticHardness2.olean CyclomaticHardness2.lean
LEAN_PATH="$work" lean --trust=0 --error=hasSorry -DwarningAsError=true CyclomaticCompanions.lean
python3 cyclomatic_hardness.py
python3 edge_cyclomatic.py --full
python3 metric_companions_check.py
python3 "$repo_root/problems/metric-dimension-cyclomatic-fpt/sims/canonical_small_graph_regression_agent35.py"
