#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "Test revision: $(git rev-parse HEAD)"
lean --version
test "$(git hash-object 'OriginalDavenport42.lean')" = '37adf1ac680cd221ad8fa95194b568af0a3bb79d'
test "$(git hash-object 'Compression42.lean')" = 'cc16d17a654496d3b80a62d9270c1b8b59bb44a4'
test "$(git hash-object 'TerminalBridge42.lean')" = '7547ce955e4d617092d4a2ea9f450e6e19e9c5d6'
test "$(git hash-object 'RankOneRowScalars42.lean')" = 'b419916ba40f98c5a1da6dd91497d4f1fa616f97'
test "$(git hash-object 'rank_two_one_row42.cpp')" = '18eb35f2da989f2cbfbdac22e97e1f218dff7617'
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
g++ -std=c++17 -O3 -Wall -Wextra -Werror rank_two_one_row42.cpp -o /tmp/rankone42
/tmp/rankone42
lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true -o OriginalDavenport42.olean OriginalDavenport42.lean | tee "$log"
LEAN_PATH=. lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true -o Compression42.olean Compression42.lean | tee -a "$log"
LEAN_PATH=. lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true TerminalBridge42.lean | tee -a "$log"
lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true RankOneRowScalars42.lean | tee -a "$log"
expected=40
test "$(grep -c "^'" "$log")" -eq "$expected"
if grep -E 'sorryAx|ofReduceBool|Lean.ofReduceBool|native_decide' "$log"; then exit 1; fi
python - "$log" "$expected" <<'PY'
import re,sys
data=open(sys.argv[1]).read()
reports=[s for s in data.splitlines() if s.startswith("'")]
assert len(reports)==int(sys.argv[2])
for s in reports:
    if 'does not depend on any axioms' in s: continue
    m=re.search(r'depends on axioms: \[(.*?)\]',s)
    assert m, s
    assert set(m.group(1).split(', ')) <= {'propext','Classical.choice','Quot.sound'},s
print(f'PASS: strict {len(reports)}-declaration axiom allowlist')
PY
