#!/usr/bin/env python3
"""Independent finite diagnostic for alternating-form Fourier and Arf counts."""
from itertools import combinations
from math import comb, prod


def rank(rows):
    rows = list(rows)
    r = 0
    for col in range(len(rows)):
        p = next((i for i in range(r, len(rows)) if rows[i] >> col & 1), None)
        if p is None:
            continue
        rows[r], rows[p] = rows[p], rows[r]
        for i in range(r+1, len(rows)):
            if rows[i] >> col & 1:
                rows[i] ^= rows[r]
        r += 1
    return r


def nd_count(n):
    m = n // 2
    return 2**(m*(m-1))*prod(2**(2*i-1)-1 for i in range(1, m+1))


def fourier(n, r):
    return (-1)**r * 2**(r*(n-r-1))*nd_count(n-2*r)


def difference(n):
    m = n // 2
    s = sum(comb(n+1, 2*r+1)*fourier(n,r) for r in range(m+1))
    assert s % (1 << m) == 0
    return s // (1 << m)


def census(n):
    edges = list(combinations(range(n), 2))
    pair_bits = [edges.index((2*i, 2*i+1)) for i in range(n//2)]
    pair_masks = [sum(1 << e for e in pair_bits[:r]) for r in range(n//2+1)]
    support_masks = [sum(1 << j for j,(u,v) in enumerate(edges) if (x >> u & 1) and (x >> v & 1)) for x in range(1 << n)]
    # The Fourier/Arf enumerations share only binary rank filtering, not the formulas.
    f = [0]*(n//2+1)
    plus = minus = 0
    for a in range(1 << len(edges)):
        rows = [0]*n
        for k,(u,v) in enumerate(edges):
            if a >> k & 1:
                rows[u] |= 1 << v
                rows[v] |= 1 << u
        if rank(rows) != n:
            continue
        for r,mask in enumerate(pair_masks):
            f[r] += (-1)**((a & mask).bit_count() & 1)
        g = sum((-1)**((a & mask).bit_count() & 1) for mask in support_masks)
        assert abs(g) == 1 << (n//2)
        if g > 0:
            plus += 1
        else:
            minus += 1
    assert f == [fourier(n,r) for r in range(n//2+1)]
    assert plus+minus == nd_count(n)
    assert plus-minus == difference(n)
    print(n, 'Fourier:', f, 'Arf:', plus, minus)


if __name__ == '__main__':
    for n in (0,2,4,6):
        census(n)
    for n in range(2, 102, 2):
        m=n//2
        N=nd_count(n)
        D=difference(n)
        assert 0<D<=N and (N+D)%2 == 0
        T=(2*m+1)*N
        U=comb(2*m+1,3)*fourier(n,1)
        assert T+U<=D*(1<<m)<=T
        if n>2:
            assert D*(1<<m)<T
    print('Exact sign and alternating-series bounds through n=100: PASS')
