#!/usr/bin/env python3
"""Finite diagnostics for the analytic all-t theorem in uniform-hole-blocks-agent23.md."""
from collections import Counter

R = ((0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
     (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2))


def parameters(t):
    assert t >= 17
    n, K, N = 16*t-15, 15*t+1, 32*t+3
    D = {(0,0)} | {(t*i+s+1,t*j+1) for i,j in R for s in range(t-1)}
    assert len(D) == n and max(i+j+1 for i,j in D) == K and N > 2*K
    return D, n, K, N


def build(t):
    D,n,K,N = parameters(t)
    counts = Counter(i+j+1 for i,j in D)
    d = n-K
    reserve = 2*t+2
    free = []
    P = []
    splits = 0
    for k in range(1,K+1):
        if k != reserve:
            free.append(k)
        if k == 8*t+2:
            free.append(reserve)
        m = counts[k]
        if 7*t+3 <= k <= 7*t+2+d:
            assert m == 2
            for j in (reserve+2*splits+1, reserve+2*splits+2):
                assert reserve < j <= k
                P.append((k,(reserve,j)))
            splits += 1
            m -= 1
        assert len(free) >= m
        for _ in range(m):
            P.append((k,(free.pop(),)))
    assert splits == d
    P.append((N,()))
    # Prefix test for run-compressed words: each leaf has length k and b positions B.
    # A shorter word is a prefix iff its b set equals the longer word's b set through k.
    assert len(P) == n+d+1 == 2*n+1-K
    assert len(set(P)) == len(P)
    Pset = set(P)
    for k,B in P:
        for l in range(1,k):
            assert (l,tuple(j for j in B if j <= l)) not in Pset
    actual = Counter()
    for k,B in P:
        actual[k] += 1 << (k-len(B))
    expected = Counter({k:c << (k-1) for k,c in counts.items()})
    expected[N] = 1 << N
    assert actual == expected
    # Check row difference separation of the actual source, not a proof of UD by sampling.
    I = {i for i,j in D}
    diffs = {i-j for i in I for j in I if i>j}
    for j in {i for i,k in D}:
        V = {k for i,k in D if i==j}
        assert not ({u-v for u in V for v in V if u>v} & diffs)
    return len(P)


if __name__ == '__main__':
    for t in range(17,61):
        assert build(t) == 17*t-30
    print('PASS: exact source row separation, output prefix-freeness, weighted profile and optimal size for t=17..60')
