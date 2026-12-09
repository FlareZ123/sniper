#!/usr/bin/env python3
"""Check peeling slack certificates; NetworkX required only for the graph census."""
from itertools import combinations
import random


def trace(rows, n, seeds):
    w = ((1 << n) - 1) ^ sum(1 << x for x in seeds)
    t = 0
    labels = [0] * n
    match = {}
    parent = {}
    while w:
        t += 1
        targets = {}
        for r, row in enumerate(rows):
            v = row & w
            if v and not v & (v - 1):
                targets.setdefault(v.bit_length() - 1, r)
        if not targets:
            return None
        for v, r in targets.items():
            assert r not in match
            match[r] = v
            labels[v] = t
            parent[v] = r
        for v in targets:
            w ^= 1 << v
    return t, labels, match, parent


def cert(rows, n, F, L, T):
    t, f, fm, _ = F
    ell, g, lm, parent = L
    h = [t + 1 - f[fm[r]] if r in fm else 0 for r in range(len(rows))]
    def slack(r, v):
        return t + 1 - h[r] - f[v]
    assert all(slack(r, v) >= 0 and (slack(r, v) == 0) == (fm.get(r) == v)
               for r, row in enumerate(rows) for v in range(n) if row >> v & 1)
    W = sum(slack(r, v) for r, v in lm.items())
    assert W == sum(f[v] for v in T) + sum(h[r] for r in range(len(rows)) if r not in lm)
    k = len(T)
    assert W <= (2 * k + len(rows) - n) * t
    if not ell:
        return
    v = g.index(ell)
    chain = [v]
    for i in range(ell, 1, -1):
        r = parent[v]
        u = next(u for u in range(n) if g[u] == i - 1 and rows[r] >> u & 1)
        assert slack(r, v) + slack(r, u) >= 1
        chain.append(u)
        v = u
    chain.reverse()
    A = sum(slack(parent[v], v) for v in chain[1:])
    B = sum(slack(parent[v], u) for u, v in zip(chain, chain[1:]))
    assert B - A == f[chain[-1]] - f[chain[0]]
    assert ell - 1 <= A + B <= 2 * W + t
    assert ell - t <= 2 * (2 * k + len(rows) - n) * t + 1


def minimum_traces(rows, n):
    for k in range(n + 1):
        good = [(S, r) for S in combinations(range(n), k) if (r := trace(rows, n, S)) is not None]
        if good:
            return good
    raise AssertionError('all columns seeded always works')


def test(rows, n):
    good = minimum_traces(rows, n)
    _, F = min(good, key=lambda x:x[1][0])
    for T, L in good:
        cert(rows, n, F, L, T)
    if len(rows) == n:
        k, t, ell = len(good[0][0]), F[0], max(r[0] for _, r in good)
        D = n - (ell - t)
        assert n <= D * D + D + 1
    return len(good)


if __name__ == '__main__':
    import networkx as nx
    count = graphs = 0
    for G in nx.graph_atlas_g():
        n = len(G)
        if not n:
            continue
        rows = [sum(1 << v for v in G[u]) for u in range(n)]
        count += test(rows, n)
        graphs += 1
    print('atlas graphs', graphs, 'minimum sets', count, 'PASS')
    rng = random.Random(971571)
    count = 0
    for _ in range(1000):
        n = rng.randrange(1, 10)
        m = rng.randrange(1, 12)
        p = rng.random()
        rows = [sum(1 << j for j in range(n) if rng.random() < p) for i in range(m)]
        count += test(rows, n)
    print('rectangular row systems', 1000, 'minimum sets', count, 'PASS')
