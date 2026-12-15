#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
g++ -std=c++17 -O3 ../threeout143.cpp -o "$tmp/threeout"
"$tmp/threeout" > "$tmp/profiles"
python3 rank2.py "$tmp/borbits"
for f in quotient150 coloop150 coloop_elig150 onecoloop150 onecoloop_r150 onecoloop_lift150 othercoloop150 fullcoloop150 noncoloop_intersect150; do
  g++ -std=c++17 -O3 "$f.cpp" -o "$tmp/$f"
done
"$tmp/quotient150" "$tmp/profiles" "$tmp/quotients"
"$tmp/coloop150" "$tmp/profiles" "$tmp/quotients" "$tmp/borbits" > "$tmp/coloop"
"$tmp/coloop_elig150" "$tmp/profiles" "$tmp/coloop" > "$tmp/eligible"
python3 coloop_lift150.py "$tmp/profiles" "$tmp/coloop" "$tmp/eligible"
"$tmp/onecoloop150" "$tmp/profiles" "$tmp/quotients" "$tmp/borbits" > "$tmp/onecoloop"
"$tmp/onecoloop_r150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/r"
"$tmp/onecoloop_lift150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/r" "$tmp/lifts"
python3 replay.py "$tmp/borbits" "$tmp/quotients"
for k in 0 1 2; do
  "$tmp/othercoloop150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/other$k" "$k"
  "$tmp/fullcoloop150" "$tmp/profiles" "$tmp/onecoloop" "$tmp/other$k" "$tmp/otherfinal$k"
  test ! -s "$tmp/otherfinal$k"
done
pids=()
for k in 0 1 2 3; do
  a=$((k*2800+1))
  b=$(((k+1)*2800))
  "$tmp/noncoloop_intersect150" "$tmp/profiles" "$tmp/quotients" "$tmp/nc$k" "$a" "$b" > "$tmp/nc_summary$k" 2> "$tmp/nc_log$k" &
  pids+=("$!")
done
for pid in "${pids[@]}"; do wait "$pid"; done
for k in 0 1 2 3; do
  cat "$tmp/nc_summary$k"
  test ! -s "$tmp/nc$k"
done
grep -Fx 'processed 5600 configs 27024 assignments 54768 single 0 arc 0 cases with survivor 0' "$tmp/nc_summary0"
grep -Fx 'processed 5600 configs 0 assignments 0 single 0 arc 0 cases with survivor 0' "$tmp/nc_summary1"
grep -Fx 'processed 5600 configs 0 assignments 0 single 0 arc 0 cases with survivor 0' "$tmp/nc_summary2"
grep -Fx 'processed 5600 configs 3558 assignments 5914 single 104 arc 0 cases with survivor 0' "$tmp/nc_summary3"
echo "PASS: all ten rank-two kernel classes excluded."
