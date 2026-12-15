#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 audit_composite_excess30.py
lean --trust=0 --error=hasSorry -DwarningAsError=true -o CompositeExcess30.olean CompositeExcess30.lean
LEAN_PATH=. leanchecker CompositeExcess30
