#!/usr/bin/env python3
"""Exact local conic-profile census over F17, no affine-orbit pruning required."""
from itertools import combinations
from collections import Counter
from math import comb

P = 17

def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] = (c[i+j] + x*y) % P
    return c

def root_poly(S):
    c = [1]
    for x in S:
        c = mul(c, [-x, 1])
    return c

def candidates(S):
    m = len(S)
    h = (m+1)//2
    R = root_poly(S)
    result = []
    quotients = [[1]] if m == 10 else [[-t, 1] for t in range(P)]
    for Q in quotients:
        F = mul(R, Q)
        assert len(F) == 2*h+1 and F[-1] == 1
        c = [0]*h + [1]
        for i in range(h-1, -1, -1):
            c[i] = 9*(F[h+i] - mul(c,c)[h+i]) % P
        residual = [(x-y)%P for x,y in zip(mul(c,c),F)]
        if not any(residual[3:]):
            result.append((tuple(c), tuple(residual[:3])))
    return result

def reps(b):
    """All affine orbits of b-subsets, first lexicographic representative."""
    seen = set()
    result = []
    for B in combinations(range(P), b):
        if B in seen:
            continue
        result.append(B)
        for u in range(1,P):
            for v in range(P):
                seen.add(tuple(sorted((u*x+v)%P for x in B)))
    assert len(seen) == comb(P,b)
    assert all(0 in B and 1 in B for B in result)
    return result

def mask(B):
    return sum(1 << (x-2) for x in B if x >= 2)

def main():
    for b in (6,7):
        counts = Counter()
        for extra in combinations(range(2,P), b-2):
            B = (0,1)+extra
            S = tuple(s for s in range(P) if s not in B)
            rows = candidates(S)
            assert len(rows) <= 1, (B, rows)
            assert all(d[2] != 0 for _,d in rows), (B,rows)
            counts[len(rows)] += 1
        assert sum(counts.values()) == comb(15,b-2)
        R = reps(b)
        orbitcounts = Counter(len(candidates(tuple(s for s in range(P) if s not in B))) for B in R)
        print('b',b,'normalized',dict(sorted(counts.items())),
              'affine orbits',dict(sorted(orbitcounts.items())))
        print('Lean representative masks:',[mask(B) for B in R])
    for a in (5,6):
        assert all(sum(pow(x,a,P)==c for x in range(1,P)) < a for c in range(P))
    print('PASS')

if __name__ == '__main__':
    main()
