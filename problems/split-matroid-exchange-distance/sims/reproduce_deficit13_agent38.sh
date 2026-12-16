#!/usr/bin/env bash
# Exact replay of the completed d=13 exclusion. Run from the problem dossier.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for v in 2 3 4 5; do
  src=sims/direct_witness_csp38.cpp
  if [ "$v" != 2 ]; then src="sims/direct_witness_csp38_v$v.cpp"; fi
  g++ -O3 -std=c++20 "$src" -o "$tmp/csp$v"
done
for k in 12 13 14 15 16; do
  python sims/deficit_eleven_profiles38.py "$k" 13 > "$tmp/k$k.txt"
done
(cd "$tmp"; sha256sum -c <<'HASH'
72cc1f75db739f20b20576f0881f18d9f6e1f78d040f464204c3b3da33590fac  k12.txt
93a45905816a1c0d84558c7946395103b8e379a67af5300407ff3cdbb62c1fb2  k13.txt
69da25e33de25970dce58c7dd51026324f190de737788a4143984e99e81e25f8  k14.txt
705f04dda51409b0f3958674844580764829d89ee02c39fa8fdd91660c2238a0  k15.txt
HASH
)
python - "$tmp" <<'PY'
import pathlib,sys
p=pathlib.Path(sys.argv[1])
for k,profiles,roots in [(12,143,47282),(13,85,18809),(14,18,1293),(15,8,868),(16,0,0)]:
    f=iter((p/f"k{k}.txt").read_text().split())
    assert [int(next(f)) for _ in range(3)]==[k,13,profiles]
    n=0
    for _ in range(profiles):
        a,b,q,w0,h,Q,S,D,nr,np=(int(next(f)) for _ in range(10))
        n+=nr
        for _ in range(5*h+np*b+nr*(h+1)):next(f)
    assert next(f,None) is None and n==roots,(k,n)
PY
run() { local k=$1 v=$2 p=$3 a=$4 z=$5 b=$6; "$tmp/csp$v" "$p" "$a" "$z" 0 "$b" < "$tmp/k$k.txt"; }
all=1000000000
# Explicitly complete smaller-b orientations first.
run 12 4 0 1 "$all" 0
for p in $(seq 1 14); do run 12 4 "$p" 1 "$all" 5; done
run 12 4 15 1 150 5
run 12 5 15 151 "$all" 5
for p in $(seq 16 65); do run 12 5 "$p" 1 "$all" 5; done
for p in $(seq 66 81); do run 12 4 "$p" 1 "$all" 6; done
run 12 4 82 1 410 6
run 12 5 82 411 "$all" 6
for p in $(seq 83 142); do run 12 5 "$p" 1 "$all" 6; done
run 13 3 0 1 "$all" 0
for p in $(seq 1 4); do run 13 3 "$p" 1 "$all" 5; done
for p in $(seq 5 31); do run 13 3 "$p" 1 "$all" 6; done
run 13 3 32 1 80 6
run 13 5 32 81 "$all" 6
for p in $(seq 33 84); do run 13 5 "$p" 1 "$all" 6; done
run 14 2 0 1 "$all" 0
run 14 2 1 1 90 0
run 14 3 1 91 "$all" 5
for p in 2 3; do run 14 3 "$p" 1 "$all" 5; done
for p in 4 5 6; do run 14 3 "$p" 1 "$all" 6; done
run 14 3 7 1 10 6
run 14 5 7 11 "$all" 6
for p in $(seq 8 17); do run 14 5 "$p" 1 "$all" 6; done
run 15 2 -1 1 "$all" 0
echo 'PASS: all 68,252 normalized roots covered; no survivor.'
