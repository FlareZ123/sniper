#!/usr/bin/env bash
# Exact adaptive certificate for a_{n/2-3} > a_{n/2-2}, even n.
# Pinned dependencies: A121 checkpoint 0c50cdbddfc347b0b8ab9faeb57ce2c0d53832c7.
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -O3 -march=native -std=c++17 parity_bank108.cpp -lgmpxx -lgmp -o "$work/bank"
theta_num=${1:-3}
theta_den=${2:-10}
S=-1
for ((m=12;m<=28;m+=2)); do
  r=$((m/2-2))
  auto=$((m-r+1))
  if (( S < 0 )); then S=$auto; else S=$((S+1)); if ((S>auto)); then S=$auto; fi; fi
  while ((S>0)); do
    s=$((S-1))
    h=$((2*s+2)); if ((h>m)); then h=$m; fi
    states=$(python3 -c 'from math import comb; import sys; m,h=map(int,sys.argv[1:]); print(comb(m+h,h)-comb(m+h,h-1))' "$m" "$h")
    if ((states>12000000)); then
      echo "SKIP M=$m s=$s states=$states exceeds exact-resource cap"
      break
    fi
    log="$work/m${m}s${s}.log"
    if "$work/bank" "$m" "$r" "$theta_num" "$theta_den" "$s" "$s" "$work/m${m}s${s}" > "$log" 2>&1; then
      grep -q "^PASS s $s$" "$log"
      tail -n 2 "$log"
      echo "CERT M=$m r=$r s=$s theta=$theta_num/$theta_den"
      S=$s
    else
      tail -n 5 "$log"
      echo "UNRESOLVED M=$m r=$r s=$s"
      break
    fi
  done
  echo "COVER M=$m r=$r all widths >=$S"
  if ((S==0)); then echo "PASS all widths at seed $m"; exit 0; fi
done
echo "INCOMPLETE: no full all-width certificate through 28"
exit 1
