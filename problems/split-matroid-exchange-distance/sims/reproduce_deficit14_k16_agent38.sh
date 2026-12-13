#!/usr/bin/env bash
# Exact replay: run from the problem dossier.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
base=sims/direct_witness_csp38_v5.cpp
patch=sims/derive_direct_witness_v6_agent38.py
test "$(git hash-object "$base")" = a883c8441632e5f7273583a110b0aff44c348512
test "$(git hash-object "$patch")" = 8591e90471afbfc493d45a6413cdf830f728af5d
test "$(git hash-object sims/deficit_flow38.py)" = 85ec907e02e1ca944f439ecac9fe6a4a86387813
test "$(git hash-object sims/deficit_colored_roots38.py)" = 1e1c368f904118151dd362032b3efc37a61c6e99
cp "$base" "$patch" "$tmp/"
(cd "$tmp"; python3 derive_direct_witness_v6_agent38.py)
test "$(git hash-object "$tmp/direct_witness_csp38_v6.cpp")" = a67cd8fd5383f6568c973c3ab4b89024fc9d09c2
python3 sims/deficit_colored_roots38.py 16 14 --flows > "$tmp/k16.txt"
(cd "$tmp"; echo '30670718cd986caa6ced6c916bc53217e5943273eb429951ebc926df7968d671  k16.txt' | sha256sum -c -)
python3 - "$tmp/k16.txt" <<'PY'
import sys
a=iter(map(int,open(sys.argv[1]).read().split()))
assert [next(a) for _ in range(3)]==[16,14,17]
counts=[7,3,176,2744,1017,2,16,3,2,5,3,223,5,8,7,6,2]
for n in counts:
    p=[next(a) for _ in range(10)]
    assert p[:3]==[2,6,8] and p[8]==n and p[9]>0
    for _ in range(5*p[4]+9*p[9]+(p[4]+1)*n):next(a)
assert next(a,None) is None and sum(counts)==4229
PY
g++ -O3 -march=native -std=c++20 "$tmp/direct_witness_csp38_v6.cpp" -o "$tmp/v6"
"$tmp/v6" -1 1 1000000000 0 6 < "$tmp/k16.txt" | tee "$tmp/results"
test "$(grep -c '^profile ' "$tmp/results")" = 17
test "$(awk '/^profile /{n+=$4}END{print n}' "$tmp/results")" = 4229
! grep -Eq 'SURVIVOR|LIMIT' "$tmp/results"
echo 'PASS: all 4229 roots in 17 profiles excluded'
