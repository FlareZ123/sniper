#!/usr/bin/env bash
set -euo pipefail
root=problems/sun-rank-two-lifted-zero-sums
python3 "$root/sims/check_sun_stability65.py"
lean --trust=0 --error=hasSorry -DwarningAsError=true "$root/sims/SunStability65.lean"
g++ -O3 -std=c++17 -Wall -Wextra "$root/sims/quotient17-exact-agent146.cpp" -o /tmp/quotient17-exact
g++ -O3 -std=c++17 -Wall -Wextra "$root/sims/quotient17-plane3-agent146.cpp" -o /tmp/quotient17-plane3
for args in "9 11 37" "9 18 51" "9 19 53" "9 27 69" "9 34 83"; do
  echo "EXACT scalar regression: $args"
  /tmp/quotient17-exact $args
done
echo "EXACT plane regression: 6 19 67 1 2 3"
/tmp/quotient17-plane3 6 19 67 1 2 3
echo "EXACT plane regression: 5 19 75 1 2 3"
/tmp/quotient17-plane3 5 19 75 1 2 3
for target in 65 66; do
  echo "NEW p=17 Gate-A(97) scalar probe: k=6 U=19 target=$target"
  set +e
  /tmp/quotient17-exact 6 19 "$target"
  status=$?
  set -e
  if [ "$status" -gt 1 ]; then
    echo "invalid exact-search exit status: $status" >&2
    exit "$status"
  fi
  echo "probe_exit=$status (0=excluded, 1=necessary scalar witness)"
done
for target in 65 66; do
  echo "NEW p=17 Gate-A(97) plane-3 probe: k=6 U=19 target=$target"
  set +e
  /tmp/quotient17-plane3 6 19 "$target" 1 2 3
  status=$?
  set -e
  if [ "$status" -gt 1 ]; then
    echo "invalid plane-search exit status: $status" >&2
    exit "$status"
  fi
  echo "plane_probe_exit=$status (0=excluded, 1=necessary scalar witness)"
done
echo "p=17 plane-three target-65 control without Kneser pruning"
sed 's/if(plane3&&mass>=40&&kneser())return;/if(false \&\& plane3 \&\& mass>=40 \&\& kneser())return;/' \
  "$ROOT/problems/sun-rank-two-lifted-zero-sums/sims/quotient17-plane3-agent146.cpp" > /tmp/quotient17-plane3-no-kneser.cpp
g++ -O3 -std=c++17 -Wall -Wextra /tmp/quotient17-plane3-no-kneser.cpp -o /tmp/quotient17-plane3-no-kneser
set +e
/tmp/quotient17-plane3-no-kneser 6 19 65 1 2 3
status=$?
set -e
if [ "$status" -gt 1 ]; then
  echo "invalid no-Kneser control exit status: $status" >&2
  exit "$status"
fi
echo "no_kneser_exit=$status (0=excluded by parallel constraints alone, 1=Kneser pruning needed)"
echo "p=17 target-65 conservative control: drop pairwise cross-extrema and Kneser pruning"
ROOT="$ROOT" python3 - <<'PY'
import os
src = os.path.join(os.environ["ROOT"], "problems/sun-rank-two-lifted-zero-sums/sims/quotient17-plane3-agent146.cpp")
dst = "/tmp/quotient17-plane3-conservative.cpp"
s = open(src).read()
s = s.replace("if(plane3&&!parallel_ok())return;", "if(plane3&&!parallel_ok())return;")
s = s.replace("for(int i=0;i<(int)layers.size();i++)for(int j=0;j<(int)layers.size();j++)if(i!=j && layers[i].second+layers[j].first>19)return false;", "")
s = s.replace("if(plane3&&mass>=40&&kneser())return;", "if(false && plane3 && mass>=40 && kneser())return;")
open(dst, "w").write(s)
PY
g++ -O3 -std=c++17 -Wall -Wextra /tmp/quotient17-plane3-conservative.cpp -o /tmp/quotient17-plane3-conservative
set +e
/tmp/quotient17-plane3-conservative 6 19 65 1 2 3
status=$?
set -e
if [ "$status" -gt 1 ]; then
  echo "invalid conservative control exit status: $status" >&2
  exit "$status"
fi
echo "conservative_exit=$status (0=excluded without cross/Kneser pruning, 1=feasible witness)"
