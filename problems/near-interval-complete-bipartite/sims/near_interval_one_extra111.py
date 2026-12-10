#!/usr/bin/env python3
"""Construct column palettes for the one-extra-color theorem.
Each palette has m distinct colors in an interval of m+1 colors.
König's line-coloring theorem supplies the rows (not implemented here).
"""
from collections import Counter

def palettes(m, n):
    assert 1 <= m <= n
    q, r = divmod(n, m)
    d = r - q
    assert d > 0 and d * (m-r) <= r
    a, L, H = m-r, m+1, d+1
    S = [(k+1)*m+r for k in range(q)]
    C = [s//r for s in S]
    v = [L-c for c in C]
    assert v[-1] == H
    x = [S[k]-r*C[k] if k+1 < q else 0 for k in range(q)]
    out = []
    forwarded = []
    for k in range(q):
        ordinary = ([k*L]*r if k == 0 else []) + [k*L+1]*a
        extra = [k*L+v[k]]*r
        own = ordinary + extra[:r-x[k]] + forwarded
        lo = v[k]
        hi = v[k-1] if k else L
        holes = [k*L+j for j in range(lo, hi) for _ in range(r)]
        assert len(own) >= len(holes)
        assert k == q-1 or len(own) == len(holes)
        holes += own[len(holes):]
        for start, hole in zip(own, holes):
            assert start <= hole < start+L
            out.append(tuple(c for c in range(start, start+L) if c != hole))
        forwarded = extra[r-x[k]:]
    assert not forwarded and len(out) == n
    return out

def check(m,n):
    P = palettes(m,n)
    cnt = Counter(c for p in P for c in p)
    assert len(P) == n
    assert all(len(p)==m and len(set(p))==m and max(p)-min(p)<=m for p in P)
    assert min(cnt)==0 and max(cnt)==n and len(cnt)==n+1
    assert max(cnt.values())<=m
    return True

if __name__ == '__main__':
    cases = 0
    for m in range(1,36):
        for q in range(1,m):
            for r in range(q+1,m):
                d=r-q
                if d*(m-r)<=r:
                    assert check(m,q*m+r)
                    cases+=1
    print('PASS',cases,'one-extra-color parameter pairs (m<=35)')
