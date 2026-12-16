#!/bin/bash
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
JOBS="${JOBS:-5}"
g++ -std=c++20 -O3 "$src/census.cpp" -o census
g++ -std=c++20 -O3 "$src/frontier10.cpp" -o frontier10
g++ -std=c++20 -O3 "$src/envelope.cpp" -o envelope
g++ -std=c++20 -O3 "$src/../exchange11_agent3.cpp" -o exchange11
./exchange11
./census gen 1
./census profile 1
for n in $(seq 2 9); do ./census gen "$n"; ./census profile "$n"; done
for ((b=0;b<55;b+=JOBS)); do
 pids=()
 for ((i=b;i<b+JOBS && i<55;i++)); do
  ./census gen 10 $((i*5000)) $(((i+1)*5000)) "g10_$i.bin" & pids+=("$!")
 done
 for p in "${pids[@]}"; do wait "$p"; done
done
./census merge 10 g10_*.bin
test "$(wc -c < g10.bin)" -eq $((12005168*8))
for ((b=0;b<121;b+=JOBS)); do
 pids=()
 for ((i=b;i<b+JOBS && i<121;i++)); do
  ./frontier10 $((i*100000)) $(((i+1)*100000)) "f10_$i.txt" > "f10_$i.log" & pids+=("$!")
 done
 for p in "${pids[@]}"; do wait "$p"; done
done
test "$(awk -F= '{sum+=$2} END {printf "%.0f",sum}' f10_*.log)" -eq 11716571
./envelope 10 11 16
