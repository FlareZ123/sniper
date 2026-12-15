#!/usr/bin/env bash
set -euo pipefail
source='problems/papanicolaou-universal-bilateral-coupling/sims/GeneralStrip130.lean'
expected='d2d6972aecb09875ea08f84ff0ec1c3be51dea7b'
test "$(git hash-object "$source")" = "$expected"
lean --version
lean --trust=0 --error=hasSorry -DwarningAsError=true "$source" | tee "$RUNNER_TEMP/GeneralStrip130.log"
python3 - "$RUNNER_TEMP/GeneralStrip130.log" <<'PY'
import re, sys
s = open(sys.argv[1], encoding='utf8').read()
lines = [line for line in s.splitlines() if line.startswith("'GeneralStrip130.") and "axioms" in line]
assert len(lines) == 26, (len(lines), lines)
for line in lines:
    if 'does not depend on any axioms' in line:
        continue
    axioms = re.search(r'depends on axioms: \[(.*?)\]', line)
    assert axioms, line
    assert set(axioms.group(1).split(', ')) <= {'propext', 'Classical.choice', 'Quot.sound'}, line
print('PASS: 26 named declarations; only allowed standard kernel axioms')
PY
