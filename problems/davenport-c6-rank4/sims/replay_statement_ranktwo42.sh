#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
echo "Test revision: $(git rev-parse HEAD)"
lean --version
test "$(git hash-object 'OriginalDavenport42.lean')" = '37adf1ac680cd221ad8fa95194b568af0a3bb79d'
test "$(git hash-object 'Compression42.lean')" = 'cc16d17a654496d3b80a62d9270c1b8b59bb44a4'
test "$(git hash-object 'RankTwo42.lean')" = '4c005c54d2daf5a3fc3d384522fde51a60823d4c'
test "$(git hash-object 'rank_two_two_rows42.cpp')" = 'da08e44810166f80e6130ec0e41569c594094ba3'
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
case "$1" in
  statement)
    lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true -o OriginalDavenport42.olean OriginalDavenport42.lean | tee "$log"
    LEAN_PATH=. lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true Compression42.lean | tee -a "$log"
    expected=24
    ;;
  rank-two)
    g++ -std=c++17 -O3 -Wall -Wextra -Werror rank_two_two_rows42.cpp -o /tmp/ranktwo42
    /tmp/ranktwo42
    lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true RankTwo42.lean | tee "$log"
    expected=3
    ;;
  *) exit 2 ;;
esac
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
