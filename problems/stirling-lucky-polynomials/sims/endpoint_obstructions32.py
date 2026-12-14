#!/usr/bin/env python3
"""Exact endpoint-kernel witnesses and frozen-prefix/suffix replay."""
from collections import Counter, defaultdict


def deficit_steps(H):
    m = len(H)
    j = m + 1
    M = max(H, default=0)
    c = Counter(H)
    for v in range(max(1, M), j + 1):
        yield tuple(sorted(H + (v,))), 1, 1
    for v in range(1, M + 1):
        w = c[v] + int(v < M)
        if w:
            yield tuple(sorted(H[:-1] + (v, v))), 0, w


def literal_steps(H):
    m = len(H)
    p = tuple(m + 1 + i - d for i, d in enumerate(reversed(H), 1))
    assert all(2*i <= x <= 2*m for i, x in enumerate(p, 1))
    for g in range(2*m + 1):
        target = sorted([x + 2*(x > g) for x in p] + [g+1, g+2])[1:]
        T = tuple(sorted(m + 2 + i - x for i, x in enumerate(target, 1)))
        yield T, int(not p or g < p[0]), 1


def kernel(H, T, steps, multivariate=False):
    r = len(T) - len(H)
    current = {(H, 0): 1}
    for i in range(r):
        new = defaultdict(int)
        for (S, k), c in current.items():
            for U, a, w in steps(S):
                # A low-count threshold never decreases, so a coordinate
                # exceeding the terminal cumulative count can be pruned.
                if any(sum(x <= d for x in U) > sum(x <= d for x in T)
                       for d in set(U)):
                    continue
                new[U, k + (a << i if multivariate else a)] += c*w
        current = new
    return tuple(current.get((T, k), 0)
                 for k in range(1 << r if multivariate else r + 1))


def main():
    H1, T1 = (1,), (1,)*5
    H2, T2 = (1, 1), (1,)*5 + (4,)*2
    H3, T3 = (1, 2), (1,)*7 + (2,)*3
    A = (24,56,36,52,32,64,16,16,6,12,9,9,2,4,1,1)
    B = (0,96,338,235,50,1)
    C = (40320,552672,2271728,3407760,1677678,125782,474,2,0)
    for H, T, expected, multi in [(H1,T1,A,True),(H2,T2,B,False),(H3,T3,C,False)]:
        assert kernel(H,T,deficit_steps,multi) == expected
        assert kernel(H,T,literal_steps,multi) == expected
    # Rayleigh difference for chronological bits 0,1, other variables -6,30.
    v = [sum(A[p|(q<<1)|(i<<2)|(j<<3)]*(-6)**i*30**j
             for i in range(2) for j in range(2))
         for p,q in [(0,0),(1,0),(0,1),(1,1)]]
    assert v == [-348,-688,30,46]
    assert v[1]*v[2]-v[0]*v[3] == -4632
    x = -2
    f = sum(c*x**i for i,c in enumerate(B))
    d = sum(i*c*x**(i-1) for i,c in enumerate(B) if i)
    dd = sum(i*(i-1)*c*x**(i-2) for i,c in enumerate(B) if i>=2)
    assert (f,d,dd,d*d-f*dd) == (48,44,96,-2672)
    assert C[6]**2 == 224676 < C[5]*C[7] == 251564
    # Independent finite checks of the general frozen-prefix isomorphism.
    # The proof in the manuscript establishes it for all padding sizes.
    for s in (1,2,4):
        low = (1,)*s
        for H,T,expected,multi in [(H1,T1,A,True),(H2,T2,B,False),(H3,T3,C,False)]:
            HP = low + tuple(x+s for x in H)
            TP = low + tuple(x+s for x in T)
            assert kernel(HP,TP,deficit_steps,multi) == expected
        # Terminal singleton at the largest available value forces A.
        assert kernel(low+tuple(x+s for x in H2),
                      low+tuple(x+s for x in T2)+(len(T2)+s+1,),
                      deficit_steps) == (0,)+B
    print('PASS: independent literal and deficit witnesses, 9 padded kernels, 3 forced-suffix checks')


if __name__ == '__main__':
    main()
