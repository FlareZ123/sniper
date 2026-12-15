#!/usr/bin/env bash
set -euo pipefail
source='problems/papanicolaou-universal-bilateral-coupling/sims/SharpStrip130.lean'
expected='4fc6b9c1db36b8e9806a1a325fa10b5cf8cd1f73'
test "$(git hash-object "$source")" = "$expected"
lean --version
lean --trust=0 --error=hasSorry -DwarningAsError=true "$source" | tee "$RUNNER_TEMP/SharpStrip130.log"
python3 - "$RUNNER_TEMP/SharpStrip130.log" <<'PY'
import re, sys
s = open(sys.argv[1], encoding='utf8').read()
lines = [line for line in s.splitlines() if line.startswith("'SharpStrip130.") and "axioms" in line]
assert len(lines) == 19, (len(lines), lines)
for line in lines:
    if 'does not depend on any axioms' in line:
        continue
    axioms = re.search(r'depends on axioms: \[(.*?)\]', line)
    assert axioms, line
    assert set(axioms.group(1).split(', ')) <= {'propext', 'Classical.choice', 'Quot.sound'}, line
print('PASS: 19 named declarations; only allowed standard kernel axioms')
PY
