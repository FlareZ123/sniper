#!/usr/bin/env python3
"""Exact standalone certificate for N(6,8)>=46."""
from itertools import combinations
BASES = [
    32603982177513, 57700105742129, 86425603726620,
    32136501815962, 85539862518170, 34197831534227,
    115711354895466, 60022496905863, 115287225443572,
    33701152242100, 58526023225820, 188337292891335,
]
ROW = (1, 2, 3, 0, 4, 5)
COL = (1, 2, 3, 0, 5, 6, 7, 4)
FULL = (1 << 48) - 1

def step(m):
    return FULL ^ sum(((m >> (6*j+i)) & 1) << (6*COL[j]+ROW[i])
                      for i in range(6) for j in range(8))

def slots(m):
    return {(i,j,k,l,c) for i,j in combinations(range(6),2)
            for k,l in combinations(range(8),2) for c in range(2)
            if all((m >> (6*y+x)) & 1 == c for x in (i,j) for y in (k,l))}

def main():
    layers = []
    for t,b in enumerate(BASES):
        m = b
        for _ in range(2 if t == 11 else 4):
            layers.append(m)
            m = step(m)
        assert m == b
    assert len(layers) == len(set(layers)) == 46
    used = set()
    for m in layers:
        assert 0 <= m <= FULL
        f = slots(m)
        assert len(f) == 18 and not (used & f)
        used.update(f)
    assert len(used) == 828
    print("46 distinct layers; 828 distinct colored rectangle footprints; PASS")

if __name__ == "__main__":
    main()
