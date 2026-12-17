#!/usr/bin/env bash
# Technical replay of Agent 9's three audit lanes, not a mathematical verdict.
# Usage: bash this-file lean|subsets|adjacent ORIGINAL_CHECKOUT SUPPLEMENT_CHECKOUT OUTPUT_DIR
set -euo pipefail
test "$#" -eq 4
lane="$1"
research="$(realpath "$2")"
supplement="$(realpath "$3")"
mkdir -p "$4"
out="$(realpath "$4")"
control="$(cd "$(dirname "$0")" && pwd)"
sims="$research/problems/forest-quiver-zeta-residues/sims"
supp="$supplement/problems/forest-quiver-zeta-residues/sims"
test "$(git -C "$research" rev-parse HEAD)" = "72c54777c2b85cf3e12cd65a6cd94a2cbcaa1393"
test "$(git -C "$supplement" rev-parse HEAD)" = "24005d01e4d07e628a7f81184e73e21d508a207c"
check_blob() {
  test "$(git hash-object "$1")" = "$2" || { echo "Blob mismatch: $1" >&2; exit 1; }
}
check_blob "$research/tests/forest-quiver-agent9/verify.sh" 9998ddc4c4071c267cda7fe59b736b6ebd1d12f1
check_blob "$sims/ForestAgent9PrimitivePrime.lean" c1c8dc72a5161a685cfce78687b91ecc02f0b419
check_blob "$supp/verify_adjacent_gaps79.sh" 36dfc5ba1cdfda9d9a82dd0fd84e87e434e7c6bf
if [[ "$lane" == lean ]]; then
  lean --version
  check_lean() {
    echo "[Lean] $1"
    lean --trust=0 --error=hasSorry "$1" | tee "$out/$(basename "$1").log"
    ! grep -q sorryAx "$out/$(basename "$1").log"
  }
  check_blob "$sims/ForestResonanceBase54.lean" 01303273cf7ee0a572fff99f3075b3eb136dfa3c
  check_lean "$sims/ForestResonanceBase54.lean"
  check_blob "$sims/ForestLeafIsolation68.lean" 4a9b3d1566cb7199c3af815d598df9a417eb940c
  check_lean "$sims/ForestLeafIsolation68.lean"
  check_blob "$sims/ForestExteriorGap68.lean" ec563e58a5351a6fdff25305611f73a9c4f230c1
  check_lean "$sims/ForestExteriorGap68.lean"
  check_blob "$sims/ForestReverseNorm75.lean" d675258065b30ea5e657a04be27c82a3eb1374b2
  check_lean "$sims/ForestReverseNorm75.lean"
  check_blob "$sims/ForestReverseTie75.lean" e16755499723b6d4afb3789e720fba2857c59f1f
  check_lean "$sims/ForestReverseTie75.lean"
  check_blob "$sims/ForestReverseAdjacent75.lean" 860daccb4a751eb7c2c41ca4db1d9b454218bb6e
  check_lean "$sims/ForestReverseAdjacent75.lean"
  check_blob "$sims/ForestAgent9FiveSibling.lean" 334a67cd2b54342b6be108e48671fb8588e1e977
  check_lean "$sims/ForestAgent9FiveSibling.lean"
  check_blob "$supp/ForestReverseGeneral79.lean" 22c44b00f50262bcc89c0ef632680ec60dde5a99
  check_lean "$supp/ForestReverseGeneral79.lean"
  check_blob "$control/ForestAgent9PrimitivePrimeStdOrganizer.lean" 2cc3dd64c63755bc372786d2c5e12674420887e3
  lean --trust=0 --error=hasSorry -DwarningAsError=true "$control/ForestAgent9PrimitivePrimeStdOrganizer.lean" | tee "$out/primitive-std.log"
  ! grep -q sorryAx "$out/primitive-std.log"
  grep -F 'depends on axioms: [propext, Quot.sound]' "$out/primitive-std.log"
  check_blob "$research/tests/forest-quiver-agent9/check_primitive_modulus.py" 07bdcd89d5e5ff19d6b7d6f7f97c1d00ad4e416f
  python3 "$research/tests/forest-quiver-agent9/check_primitive_modulus.py" | tee "$out/primitive-python.log"
  exit 0
fi
[[ "$lane" == subsets || "$lane" == adjacent ]]
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
unpack() {
  check_blob "$sims/$1.gz" "$2"
  gzip -dc "$sims/$1.gz" > "$work/$1"
}
unpack forest_reverse_triples75.cpp f20d174efac37337f5d0296c1bdd61be1d3ae479
unpack forest_reverse_norm75.py 1e2e22b0002c60b262a7d285d0a7c97c94228ed8
unpack forest_reverse_subsets75.cpp a1b5fefa4a65c373986be307a6b80018bdc01118
unpack forest_reverse_subsets_replay75.py 66e6d70be7e3fd190cb99e22d3c621a1afda40af
unpack forest_adjacent_short_lookup75.cpp 9a6e33ad160c5850feb4b665cc1894c0f76648fd
unpack forest_adjacent_sparse_replay75.py 457f40b71020062e9d4d628f282de1464f223871
cd "$work"
if [[ "$lane" == subsets ]]; then
  g++ -O3 -std=c++17 -pthread forest_reverse_subsets75.cpp -lgmpxx -lgmp -o subsets
  ./subsets 41 41 > "$out/subsets-41.txt" 2> "$out/subsets-41.log"
  cat "$out/subsets-41.log"
  python3 forest_reverse_subsets_replay75.py "$out/subsets-41.txt" | tee "$out/subsets-replay.log"
else
  g++ -O3 -std=c++17 forest_adjacent_short_lookup75.cpp -lgmpxx -lgmp -o adjacent
  ./adjacent 113 113 > "$out/adjacent-113.txt" 2> "$out/adjacent-113.log"
  ./adjacent 116 121 > "$out/adjacent-116-121.txt" 2> "$out/adjacent-116-121.log"
  cat "$out/adjacent-113.log" "$out/adjacent-116-121.log"
  python3 forest_adjacent_sparse_replay75.py "$out/adjacent-113.txt" "$out/adjacent-116-121.txt" | tee "$out/adjacent-replay.log"
fi
# An empty survivor file is valid iff the completed enumeration reports zero
# survivors. Check coverage, stdout row count and exact replay, not file size.
python3 - "$lane" "$out" <<'PY'
from pathlib import Path
import re, sys
lane, raw = sys.argv[1:]
out = Path(raw)
if lane == "subsets":
    log = (out / "subsets-41.log").read_text()
    m = re.findall(r"^TOTAL 41 41 rows (\d+) profiles (\d+) filter (\d+) norm (\d+)$", log, re.M)
    assert len(m) == 1, log
    rows, profiles, filt, norm = map(int, m[0])
    assert (rows, profiles) == (120, 120 * (1 << 40))
    records = (out / "subsets-41.txt").read_text().splitlines()
    assert len(records) == norm
    for line in records:
        a, w, mask = map(int, line.split())
        assert a == 41 and 1 <= w <= 121 and w != 120 and 0 <= mask < 1 << 40
else:
    norm = 0
    for label, expected in (("113", [113]), ("116-121", list(range(116, 122)))):
        log = (out / f"adjacent-{label}.log").read_text()
        rows = [tuple(map(int, row)) for row in re.findall(
            r"^A (\d+) h (\d+) small (\d+) profiles (\d+) cuts (\d+) pairs (\d+) implicit (\d+) filter (\d+) norm (\d+)$", log, re.M)]
        assert [row[0] for row in rows] == expected, log
        ws = [w for w in range(1, 122) if w != 120]
        feasible = sum(w == 121 or v == 121 or w + v <= 120 for w in ws for v in ws)
        counts = {}
        for a, h, p, profiles, cuts, pairs, implicit, filt, count in rows:
            assert profiles == 120 * a and cuts == 4 * (725 - 2*a)
            assert pairs == feasible * a*a and implicit == cuts * pairs
            counts[a] = count
        records = (out / f"adjacent-{label}.txt").read_text().splitlines()
        from collections import Counter
        actual = Counter()
        for line in records:
            a,w,s,v,t,l,m = map(int, line.split())
            assert a in expected and w in ws and v in ws and 0 <= s < a and 0 <= t < a
            assert 1 <= l <= 4 and a < m < 726-a
            assert w == 121 or v == 121 or w + v <= 120
            actual[a] += 1
        assert all(actual[a] == counts[a] for a in expected)
        norm += sum(counts.values())
replay = (out / f"{lane}-replay.log").read_text()
matches = re.findall(r"^TOTAL (\d+) EXACT (\d+) byA ", replay, re.M)
assert len(matches) == 1 and int(matches[0][0]) == norm, replay
assert int(matches[0][1]) == 0, "Exact survivor requires mathematical investigation"
print(f"PASS: {lane} exact requested coverage; {norm} norm survivors, zero exact survivors")
PY
