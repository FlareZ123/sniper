#!/usr/bin/env bash
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
work="${1:-$(mktemp -d)}"
mkdir -p "$work"
work="$(cd "$work" && pwd)"
cd "$work"
g++ -O3 -std=c++17 "$src/StrictSeedColorFive13.cpp" -o color5
g++ -O3 -std=c++17 "$src/StrictSeedColorFiveCanon13.cpp" -o canon5
g++ -O3 -std=c++17 "$src/StrictSeedColorFiveWitness13.cpp" -o witness5
./color5 0 0 1 all >case0.out 2>case0.log
./color5 1 0 1 all >case1.out 2>case1.log
grep -Fx 'DONE B 2047 visits 39692 leaves 28143 pass 10606 mult 10606 triples 7001 forest 5840' case0.log
grep -Fx 'DONE B 65535 visits 2491200 leaves 1462868 pass 542024 mult 542024 triples 538181 forest 505541' case1.log
./canon5 case0.out case1.out >roots.txt 2>canon.log
grep -Fx 'inputs=511381 orbits=10703' canon.log
test "$(wc -l < roots.txt)" -eq 10703
for i in 0 1 2 3; do
  status=0
  ./witness5 roots.txt "$i" 4 35 100000 >ordinary$i.open 2>ordinary$i.log || status=$?
  test "$status" -eq 1
done
grep -Fx 'DONE total=10703 shard=0/4 closed=2675 open=1 nodes=14685 ranks=311909' ordinary0.log
grep -Fx 'DONE total=10703 shard=1/4 closed=2674 open=2 nodes=11087 ranks=200532' ordinary1.log
grep -Fx 'DONE total=10703 shard=2/4 closed=2670 open=6 nodes=27199 ranks=700526' ordinary2.log
grep -Fx 'DONE total=10703 shard=3/4 closed=2671 open=4 nodes=11223 ranks=169953' ordinary3.log
cat ordinary*.open | sort -n >open.txt
test "$(wc -l <open.txt)" -eq 13
test "$(cut -d' ' -f1 open.txt | paste -sd,)" = '1724,1726,8394,8395,8451,8454,8458,9506,9515,9519,10509,10542,10625'
cut -d' ' -f4- open.txt >contractroots.txt
./witness5 contractroots.txt 0 1 50 1000000 contract >contract.open 2>contract.log
test ! -s contract.open
grep -Fx 'DONE total=13 shard=0/1 closed=13 open=0 nodes=2102 ranks=41336' contract.log
printf 'PASS: all 10703 five-color-class support orbits closed. Logs: %s\n' "$work"
