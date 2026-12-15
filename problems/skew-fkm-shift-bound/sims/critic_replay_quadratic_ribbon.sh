#!/usr/bin/env bash
set -euo pipefail

root="problems/skew-fkm-shift-bound/sims"
proof="problems/skew-fkm-shift-bound/im-results/quadratic-ribbon-agent73.md"
test "$(git hash-object "$proof")" = 4799338b2c84343f574942ce4e0726350cf5c810
test "$(git hash-object "$root/QuadraticRibbon73.py")" = 9c843a108290c8919d0aca6102a6c8dd562c0e13
test "$(git hash-object "$root/UniversalComparableRibbon73.py")" = d42b95e13089bb87484105a1897a9fd9c54a5363
test "$(git hash-object "$root/QuadraticRibbon73.lean")" = 2ecf14b6e5e627a480c85a21ab1160ec23940a82

python3 "$root/QuadraticRibbon73.py"
python3 "$root/QuadraticRibbon73.py" --rows 2 3 4
python3 "$root/QuadraticRibbon73.py" --round 2 3 4

lean --version
lean --trust=0 "$root/QuadraticRibbon73.lean" 2>&1 | tee "$RUNNER_TEMP/quadratic-ribbon-axioms.txt"
test "$(grep -c 'does not depend on any axioms' "$RUNNER_TEMP/quadratic-ribbon-axioms.txt")" -eq 6
test "$(grep -c 'depends on axioms:' "$RUNNER_TEMP/quadratic-ribbon-axioms.txt")" -eq 1
! grep -Eq 'sorryAx|warning:|error:' "$RUNNER_TEMP/quadratic-ribbon-axioms.txt"
python3 -c 'import re,sys; allowed={"propext","Classical.choice","Quot.sound"}; s=open(sys.argv[1]).read(); rows=re.findall(r"depends on axioms: \[(.*?)\]",s); assert len(rows)==1 and set(rows[0].split(", "))<=allowed' "$RUNNER_TEMP/quadratic-ribbon-axioms.txt"
