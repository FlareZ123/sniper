#!/usr/bin/env python3
"""Literal certificate for a 45-layer box-free binary 5x8 grid."""
from itertools import combinations

BASES = [
    262108143958, 193146170249, 337806760277,
    209846093173, 129166396621, 408497539289,
    198996340615, 389521020339, 264554292857,
]
ROWS = (1, 2, 3, 4, 0)
COLS = (1, 2, 3, 4, 0, 5, 6, 7)

def transform(m):
    return sum(((m >> (5*j+i)) & 1) << (5*COLS[j]+ROWS[i])
               for i in range(5) for j in range(8))

def footprints(m):
    result = set()
    for i, j in combinations(range(5), 2):
        for k, l in combinations(range(8), 2):
            b = [(m >> (5*c+r)) & 1 for c in (k, l) for r in (i, j)]
            if b[0] == b[1] == b[2] == b[3]:
                result.add((i, j, k, l, b[0]))
    return result

def main():
    layers = []
    for base in BASES:
        m = base
        for _ in range(5):
            layers.append(m)
            m = transform(m)
        assert m == base
    assert len(layers) == len(set(layers)) == 45
    used = set()
    for m in layers:
        assert 0 <= m < 2**40
        fs = footprints(m)
        assert len(fs) == 12
        assert used.isdisjoint(fs)
        used.update(fs)
    assert len(used) == 540
    universe = {(i,j,k,l,c) for i,j in combinations(range(5),2)
                for k,l in combinations(range(8),2) for c in range(2)}
    assert len(universe - used) == 20
    print("PASS: 45 distinct layers, 540 distinct colored footprints")
    print("Unused footprints:", sorted(universe-used))

if __name__ == "__main__":
    main()
