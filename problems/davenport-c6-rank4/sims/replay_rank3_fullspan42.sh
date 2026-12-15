#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "Test revision: $(git rev-parse HEAD)"
test "$(git hash-object rank3_fullspan42.cpp)" = 17707eaf8c9f47b17587b5ecb4606e677e5ab86f
test "$(git hash-object Rank3FullSpan42.lean)" = 3b8aa31d10aa13daec4bbe0d1c2762ce6a36996c
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -std=c++17 -O3 -Wall -Wextra -Werror rank3_fullspan42.cpp -o "$work/rank3"
"$work/rank3" | tee "$work/census.log"
grep -Fx 'span4=212 allrigid=189 projection_rejected=10 terminal_rejected=13' "$work/census.log"
grep -Fx 'PASS: no full-singleton-span rank-three compression in the normal form' "$work/census.log"
lean --version
lean --trust=0 --error=hasSorry -DwarningAsError=true Rank3FullSpan42.lean | tee "$work/lean.log"
test "$(grep -c "^'Rank3FullSpan42\." "$work/lean.log")" -eq 6
python3 - "$work/lean.log" <<'PY'
import re,sys
lines=open(sys.argv[1]).read().splitlines()
for line in lines:
    if 'depends on axioms:' in line:
        axioms=re.search(r'\[(.*)\]',line).group(1).split(', ')
        assert set(axioms)<={'propext','Quot.sound','Classical.choice'},line
print("PASS: strict six-declaration axiom allowlist")
PY
