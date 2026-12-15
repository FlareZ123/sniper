#!/usr/bin/env bash
# Exact replay of the three inputs from Agent74's setup-blocked run 49480454632.
# Run with the pinned Lean toolchain on PATH and an immutable source checkout.
set -euo pipefail
source_root="${1:?pass exact source checkout}"
test "$(git -C "$source_root" rev-parse HEAD)" = 18daff98866f88f567b4198086c85a86c1a431ca
cd "$source_root/problems/elsholtz-klahn-lipnik-four-ap-digits/im-results"
test "$(git hash-object check_agent74_digits.py)" = 1034a0ff8bdccc349cdaabe9b6c161b32ecbd2ed
test "$(git hash-object check_parity_strip.py)" = 0dc86f1f48cf76467b07723e5f9facc70374841d
test "$(git hash-object ParityStrip.lean)" = ae7df268ec9aca2ea764c8b949ecf94d398a25fe
lean --version
python3 check_agent74_digits.py
python3 check_parity_strip.py
lean --trust=0 --error=hasSorry -DwarningAsError=true -o ParityStrip.olean ParityStrip.lean | tee parity-axioms.log
grep -Fx "'Agent74.strip_energy' depends on axioms: [propext, Classical.choice, Quot.sound]" parity-axioms.log
LEAN_PATH="$PWD" leanchecker --verbose ParityStrip
echo 'Exact arithmetic source and finite diagnostics replayed; no full-problem review verdict.'
