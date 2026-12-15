#!/usr/bin/env python3
"""Exact C5 support/partition reduction on the frozen M=309 census.

Input is the canonical line-oriented support census produced by
sims/census309_agent9.py. This checks only the finite support and incoming
partition layer; it does not certify the later rank/matching exclusion.
"""
from collections import Counter
from hashlib import sha256
from itertools import product
from math import comb
from pathlib import Path
import sys

EXPECTED_CENSUS_SHA256 = "96a6eb1a617f9fc6eeadb39b31044347dc1e577acfedf81348f693d9448a3c81"
EXPECTED_INDEX_SHA256 = "ec061f85f53791cfb32d1321f55e5f98f3713e3fe7ae8e485448a112e715bb02"

PARTITIONS = {
    1: [(1,)],
    2: [(1, 1), (2,)],
    3: [(1, 1, 1), (2, 1), (3,)],
    4: [(1, 1, 1, 1), (2, 1, 1), (2, 2), (3, 1), (4,)],
}

def c2(n):
    return comb(n, 2)

def partition_loss(groups):
    layers = sum(c2(sum(g >= j for g in groups)) for j in range(1, 5))
    return c2(sum(groups)) - layers

def incoming(supports):
    return [
        sum(1 for b in range(8) if b != z and ((supports[b] >> z) & 1))
        for z in range(8)
    ]

def main(path):
    raw = Path(path).read_bytes()
    assert sha256(raw).hexdigest() == EXPECTED_CENSUS_SHA256
    rows = [tuple(map(int, line.split())) for line in raw.decode().splitlines() if line.strip()]
    assert len(rows) == 1479 and len(set(rows)) == 1479

    selected = []
    q_counts = Counter()
    combo_counts = Counter()
    local_shapes = set()
    total_combos = 0
    exceptional_q9 = 0
    for index, s in enumerate(rows):
        assert len(s) == 8 and all(0 <= x < 256 for x in s)
        assert all((s[b] & s[c]).bit_count() <= 1
                   for b in range(8) for c in range(b + 1, 8))
        e = [x.bit_count() - 1 for x in s]
        if e[0] != 4:
            continue
        L = incoming(s)
        if L[0] != 1:
            continue
        Q = sum(c2(x) for x in L)
        assert 6 <= Q <= 9
        pattern = tuple(sorted(L, reverse=True))
        expected_pattern = {
            7: (3, 2, 2, 2, 2, 1, 1, 1),
            8: (3, 3, 2, 2, 1, 1, 1, 1),
            9: (4, 2, 2, 2, 1, 1, 1, 1),
        }[Q]
        assert pattern == expected_pattern, (index, L, Q, pattern)

        options = []
        for z in range(8):
            local = [p for p in PARTITIONS[L[z]] if partition_loss(p) <= Q - 5]
            options.append(local)
            local_shapes.update(local)

        exact = [p for p in product(*options)
                 if sum(partition_loss(q) for q in p) == Q - 5]
        selected.append(index)
        q_counts[Q] += 1
        combo_counts[Q] += len(exact)
        total_combos += len(exact)

        if Q == 7:
            assert len(exact) == 7
            # One (2,1) at the unique 3-column, or two of the four 2-columns split.
            assert sum(sum(1 for q in p if q == (2, 1)) == 1 for p in exact) == 1
            assert sum(sum(1 for q in p if q == (2,)) == 2 for p in exact) == 6
        elif Q == 8:
            assert len(exact) == 6
            assert sum(any(q == (3,) for q in p) for p in exact) == 2
            assert sum(any(q == (2, 1) for q in p) and
                       sum(q == (2,) for q in p) == 1 for p in exact) == 4
        else:
            assert len(exact) == 4
            assert sum(any(q == (2, 2) for q in p) for p in exact) == 1
            assert sum(any(q == (2, 1, 1) for q in p) and
                       sum(q == (2,) for q in p) == 1 for p in exact) == 3
            exceptional_q9 += sum(any(q == (2, 2) for q in p) for p in exact)

    index_bytes = (" ".join(map(str, selected)) + "\n").encode()
    assert sha256(index_bytes).hexdigest() == EXPECTED_INDEX_SHA256
    assert len(selected) == 60
    assert q_counts == {7: 33, 8: 15, 9: 12}
    assert combo_counts == {7: 231, 8: 90, 9: 48}
    assert total_combos == 369
    assert exceptional_q9 == 12
    assert len(local_shapes) == 9
    print("C5 support slice: 60/1479 families; Q distribution 33/15/12.")
    print("Exact group partitions: 231 + 90 + 48 = 369.")
    print("The 12 Q=9 families each have exactly one (2,2) two-double partition.")
    print("All 9 locally admissible partition shapes and all support fingerprints PASS.")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: verify_c5_deficit_rows147.py census.txt")
    main(sys.argv[1])
