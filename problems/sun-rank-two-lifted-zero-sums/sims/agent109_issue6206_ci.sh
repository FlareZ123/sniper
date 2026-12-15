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
