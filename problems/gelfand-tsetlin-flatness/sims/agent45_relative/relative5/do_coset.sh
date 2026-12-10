#!/bin/bash
set -euo pipefail
n=$1;data=$2;rank=$3;sizes=$4;sign=$5;seed=$6;shift 6
export OMP_NUM_THREADS=${OMP_NUM_THREADS:-5}
target=target_${n}_${seed}
python target_coset.py select "$n" "$data" "$target" "$rank" "$sizes" "$sign"
./coset5 probe "$n" "$target" "$seed" 128 "$sizes" "$sign"
python target_coset.py restore "$data" "$target" "$seed" 128
./coset5 rank "$n" "$data" 128 "$@" "$seed" > "rank${n}_${seed}.out"
tail -1 "rank${n}_${seed}.out"
