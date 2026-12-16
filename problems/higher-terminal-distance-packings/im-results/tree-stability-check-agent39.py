#!/usr/bin/env python3
"""Finite combinatorial check of five-label tree diameter stability.

No numerical arithmetic or third-party dependency. Seven normalized edge
lengths lie in [0,1); all tests use their integer path floors and subset sums.
See tree-stability-agent39.md for the exact reduction and packing witnesses.
"""
from itertools import combinations, product

A,B,C,D,E,P,Q = [1 << i for i in range(7)]
DEPTH = (A|P, B|P, C, D|Q, E|Q)
LEFT, RIGHT = {0,1}, {3,4}
PAIRS = tuple(combinations(range(5), 2))
PATH = tuple(DEPTH[i]^DEPTH[j] for i,j in PAIRS)

def requirements(S, flags):
    """(edge subset, integer threshold) sufficient for this packing."""
    req = {(DEPTH[i]^DEPTH[j], 1) for i,j in combinations(S,2)}
    for flag, side, stem in [(1,LEFT,P), (2,RIGHT,Q)]:
        if flags & flag:
            for i in S:
                req.add((DEPTH[i] if i in side else DEPTH[i]|stem, 1))
            for i in S & side:
                for j in S-side:
                    req.add((DEPTH[i]|DEPTH[j], 2))
    if flags == 3:
        req.add((P|Q, 1))
        req.update((DEPTH[i]|Q, 2) for i in S & LEFT)
        req.update((DEPTH[i]|P, 2) for i in S & RIGHT)
        req.update((DEPTH[i]|DEPTH[j], 3)
                   for i in S & LEFT for j in S & RIGHT)
    return req

WITNESSES = []
for mask, flags in product(range(32),range(4)):
    S = {i for i in range(5) if mask & (1<<i)}
    WITNESSES.append((len(S)+flags.bit_count(), requirements(S, flags)))
MASKS = {mask for _, req in WITNESSES for mask, _ in req}
OUTSIDE = {m: tuple((p & ~m).bit_count() for p in PATH) for m in MASKS}

def certified_packing(q, size):
    # sum_m(lengths) >= q_ij - number of path edges outside m.
    lower = {m: max(k-n for k,n in zip(q, OUTSIDE[m])) for m in MASKS}
    return any(n >= size and all(lower[m] >= k for m,k in req)
               for n,req in WITNESSES)

def patterns():
    # Lexicographic pair order: 01 02 03 04 12 13 14 23 24 34.
    # a<=b and d<=e; each pendant length is strictly below one.
    # These are necessary conditions only (some patterns are unrealizable).
    for left,right in product(range(2), repeat=2):
        for u,v in product(range(3), repeat=2):
            if u>v: continue
            for w,z in product(range(3), repeat=2):
                if w>z: continue
                for j in range(4):
                    for m,n,o in product(range(j+1), repeat=3):
                        if m<=n and m<=o and n-m<=1 and o-m<=1 and j-n<=1 and j-o<=1:
                            yield (left,u,m,n,v,o,j,w,z,right)

def impossible(q):
    # If two opposite-side leaves both have floor distance 2 to leaf 2,
    # their depths from the central branch each exceed one, so their
    # mutual floor distance is at least two.
    d = dict(zip(PAIRS,q))
    return any(d[i,2] == d[2,j] == 2 and d[i,j] < 2
               for i in LEFT for j in RIGHT)

def main():
    counts = dict(trivial=0,path=0,witness=0,impossible=0)
    for q in patterns():
        # Worst possible violating M: 4M < F-2j.
        j = q[6]
        M = (sum(q)-2*j-1)//4
        if M < 0: counts['trivial'] += 1
        elif j+1 >= M+2: counts['path'] += 1
        elif certified_packing(q,M+2): counts['witness'] += 1
        else:
            assert impossible(q), (q,M)
            counts['impossible'] += 1
    assert counts == dict(trivial=9,path=1681,witness=898,impossible=4), counts
    print('PASS: all 2592 residual floor patterns', counts)

if __name__ == '__main__':
    main()
