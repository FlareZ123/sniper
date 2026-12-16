#!/usr/bin/env bash
# Exact small active rank-four quotient-dimension replay, from problem directory.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -O3 -std=c++17 sims/sharp_curvature_cost_agent50.cpp -o "$tmp/cost"
"$tmp/cost" 5 8 > /tmp/curvature_cost.txt
# Same proof algorithms, stronger target. n<=8 fits all original arrays.
sed -e 's/target=N\*unit/target=4*unit/g' -e 's/N>=7/N>=5/g' sims/rank4_full_agent50.cpp > "$tmp/rank4_full_agent50.cpp"
sed -e 's/target=N\*unit/target=4*unit/g' -e 's/N>=7/N>=5/g' sims/rank4_signed_agent50.cpp > "$tmp/rank4_signed_agent50.cpp"
g++ -O3 -std=c++17 "$tmp/rank4_full_agent50.cpp" -o "$tmp/full"
g++ -O3 -std=c++17 "$tmp/rank4_signed_agent50.cpp" -o "$tmp/signed"
for n in 5 6 7 8; do
  for k in 0 8 24 36; do
    "$tmp/full" "$n" "$tmp/residual-$n-$k.txt" "$k"
  done
  cat "$tmp/residual-$n-"{0,8,24,36}.txt > "$tmp/residual-$n.txt"
  "$tmp/signed" "$n" "$tmp/residual-$n.txt" "$tmp/signatures-$n.txt"
  python3 sims/loss_certify_agent50.py "$n" 4 "$tmp/signatures-$n.txt"
done
