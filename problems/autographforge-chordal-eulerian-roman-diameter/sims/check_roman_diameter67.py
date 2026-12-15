#!/usr/bin/env python3
"""Independent exact regression for layer-clique witnesses and odd blow-ups.
The arbitrary-parameter proof is analytic; this is a finite corroboration.
"""
from itertools import combinations
from collections import deque


def graph(sizes):
    lev = [i for i, size in enumerate(sizes) for _ in range(size)]
    adj = [set(j for j, b in enumerate(lev) if i != j and abs(a-b) <= 1)
           for i, a in enumerate(lev)]
    return lev, adj


def bfs(adj, source):
    d = {source: 0}
    q = deque([source])
    while q:
        v = q.popleft()
        for w in adj[v] - d.keys():
            d[w] = d[v] + 1
            q.append(w)
    assert len(d) == len(adj)
    return max(d.values())


def roman_exact(adj):
    n = len(adj)
    closed = [sum(1 << j for j in a | {i}) for i, a in enumerate(adj)]
    best = n
    # For each set of two-labels, exactly the uncovered vertices need ones.
    for mask in range(1 << n):
        weight = 2 * mask.bit_count()
        if weight >= best:
            continue
        covered = 0
        for i, b in enumerate(closed):
            if mask >> i & 1:
                covered |= b
        best = min(best, weight + n - covered.bit_count())
    return best


def check(t, odd, multiplier=1):
    sizes = ([1, 2, 2] * t + [1]) if odd else [2, 1, 2] * t
    sizes = [multiplier * size for size in sizes]
    if odd:
        sizes[-1] = 1
    lev, adj = graph(sizes)
    n = len(lev)
    centers = [lev.index(3*i+1) for i in range(t)]
    ones = [n-1] if odd else []
    assert set(centers).isdisjoint(ones)
    assert all(v in centers or v in ones or set(centers) & adj[v] for v in range(n))
    assert all(len(a) % 2 == 0 for a in adj)
    for v, a in enumerate(adj):
        for x, y in combinations(sorted(w for w in a if w > v), 2):
            assert y in adj[x]
    d = max(bfs(adj, v) for v in range(n))
    assert d == 3*t+odd-1
    if multiplier == 1:
        assert n == 5*t+odd
    if n <= 20:
        assert roman_exact(adj) == 2*t+odd
    if multiplier > 1:
        assert min(sizes[1:-1]) >= multiplier
    return n, d


if __name__ == '__main__':
    for t in range(1, 7):
        for odd in (0, 1):
            print('base', t, odd, check(t, odd))
            for m in (3, 5):
                print('odd blowup', t, odd, m, check(t, odd, m))
    print('PASS: exact parity, PEO, RDF, BFS, and 2-set enumeration through 20 vertices')
