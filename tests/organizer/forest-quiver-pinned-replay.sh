#!/usr/bin/env bash
# Technical replay only; the mathematical audit remains Agent 9's.
set -euo pipefail
test "$#" -eq 1
research="$1"
test "$(git -C "$research" rev-parse HEAD)" = "72c54777c2b85cf3e12cd65a6cd94a2cbcaa1393"
test "$(git -C "$research" hash-object tests/forest-quiver-agent9/verify.sh)" = "9998ddc4c4071c267cda7fe59b736b6ebd1d12f1"
lean --version
cd "$research"
bash tests/forest-quiver-agent9/verify.sh
