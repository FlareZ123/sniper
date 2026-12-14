#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 - <<'PYVERSION'
import networkx
assert networkx.__version__ == '3.6.1', networkx.__version__
PYVERSION
python3 shapes.py > shapes.log
g++ -std=c++17 -O3 local.cpp -o local
./local shapes.txt local.txt 2> local.log
python3 dedup.py > dedup.log
python3 - <<'PYCOUNTS'
from collections import Counter
with open('shapes.txt') as f:
    assert int(next(f)) == 3368
with open('types.txt') as f:
    assert int(next(f)) == 13068
    assert Counter(int(line.split()[1]) for line in f) == {0:14,1:111,2:550,3:2382,4:10011}
PYCOUNTS
g++ -std=c++17 -O3 global_four.cpp -o global_four
for i in 0 1 2 3 4 5 6 7 8 9 10 12; do
    ./global_four shapes.txt types.txt "$i" "surv${i}.txt" > "cores${i}.txt" 2> "all${i}.log"
    test ! -s "surv${i}.txt"
done
python3 verify_outputs.py
