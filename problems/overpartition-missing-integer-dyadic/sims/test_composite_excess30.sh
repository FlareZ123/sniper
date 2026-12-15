#!/usr/bin/env bash
set -euo pipefail
python3 "$(dirname "$0")/audit_composite_excess30.py"
lean --trust=0 --error=hasSorry -DwarningAsError=true -o CompositeExcess30.olean "$(dirname "$0")/CompositeExcess30.lean"
LEAN_PATH="$(dirname "$0")" leanchecker CompositeExcess30
