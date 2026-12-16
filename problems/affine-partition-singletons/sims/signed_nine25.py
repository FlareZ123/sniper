#!/usr/bin/env python3
"""Exact finite affine-embedding bound for the signed-nine equality case."""
from itertools import combinations
from collections import Counter
from math import comb

P = 17
def mask(values):
    return sum(1 << x for x in values)

def orbits(n):
    seen = set()
    reps = []
    for S in combinations(range(P), n):
        s = mask(S)
        if s in seen:
            continue
        reps.append(S)
        for a in range(1, P):
            for b in range(P):
                seen.add(mask((a*x+b) % P for x in S))
    assert len(seen) == comb(P, n)
    return reps

def main():
    T = orbits(8)
    C = orbits(4)
    assert (len(T), len(C)) == (95, 11)
    hist = Counter()
    for t in T:
        ts = set(t)
        for c in C:
            k = sum(all((a*x+b) % P in ts for x in c)
                    for a in range(1, P) for b in range(P))
            hist[k] += 1
    expected = {0:6, 2:7, 4:57, 5:30, 6:173, 7:120, 8:271,
                9:126, 10:130, 11:34, 12:78, 13:3, 14:3, 15:1, 16:6}
    assert hist == expected
    assert sum(hist.values()) == 1045
    assert max(hist) == 16 < 26
    print("orbit representatives", len(C), len(T))
    print("embedding histogram", sorted(hist.items()))
    print("PASS: maximum 16 < required 26")

if __name__ == "__main__":
    main()
