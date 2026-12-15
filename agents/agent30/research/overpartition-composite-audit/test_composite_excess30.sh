#!/usr/bin/env bash
set -euo pipefail
python3 audit_composite_excess30.py
lean --version
lean --trust=0 --error=hasSorry -DwarningAsError=true -o CompositeExcess30.olean CompositeExcess30.lean | tee axioms.txt
LEAN_PATH=. leanchecker CompositeExcess30
if grep -E 'sorryAx|native_decide|ofReduceBool' axioms.txt; then
  echo "Unexpected non-kernel axiom dependency" >&2
  exit 1
fi
