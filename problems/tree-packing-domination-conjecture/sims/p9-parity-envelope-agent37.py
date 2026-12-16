#!/usr/bin/env python3
"""Exact regression checks for the radius-nine three-budget envelope.
No external libraries. The analytic proof does not depend on sampling.
"""
from collections import deque
from fractions import Fraction as F
from random import Random


def distances(adj, x):
    ds = [-1] * len(adj)
    ds[x] = 0
    todo = deque([x])
    while todo:
        v = todo.popleft()
        for u in adj[v]:
            if ds[u] < 0:
                ds[u] = ds[v] + 1
                todo.append(u)
    return ds


def check_core(rng, n):
    adj = [[] for _ in range(n)]
    for i in range(1, n):
        p = rng.randrange(i)
        adj[i].append(p)
        adj[p].append(i)
    marks = [v for v in range(n) if rng.random() < 0.6]
    if not marks:
        marks = [rng.randrange(n)]
    owner = list(range(n))
    tips = {}
    for h in marks:
        prev = h
        path = []
        for _ in range(3):
            u = len(adj)
            adj.append([prev]); adj[prev].append(u)
            owner.append(h); path.append(u); prev = u
        tips[h] = path
    ds = [distances(adj, x) for x in range(len(adj))]
    depth = ds[0]
    weights = {h: rng.randrange(1, 21) for h in marks}
    checked = 0
    for hp in range(2):
        hubs = [h for h in marks if depth[h] % 2 == hp]
        if not hubs:
            continue
        parity = 1 - hp
        scores = [sum(weights[h] for h in hubs if d[h] <= 3) for d in ds]
        relevant = [x for x in range(len(adj)) if depth[x] % 2 == parity and scores[x]]
        balls = {x: {v for v, d in enumerate(ds[x]) if d <= 4} for x in relevant}
        tops = {x: min(balls[x], key=lambda v: depth[v]) for x in relevant}
        order = sorted(relevant, key=lambda x: -depth[tops[x]])
        z = [0] * len(adj)
        increments = {}
        for x in order:
            inc = max(0, scores[x] - sum(z[v] for v in balls[x]))
            increments[x] = inc
            z[tops[x]] += inc
        used = set()
        chosen = []
        for x in reversed(order):
            if increments[x] and used.isdisjoint(balls[x]):
                chosen.append(x); used.update(balls[x])
        W = sum(z)
        assert sum(scores[x] for x in chosen) == W
        assert all(ds[x][y] >= 10 for i, x in enumerate(chosen) for y in chosen[:i])
        zp = [0] * n
        for v, m in enumerate(z):
            zp[owner[v]] += m
        for x in relevant:
            assert sum(zp[v] for v in range(n) if ds[x][v] <= 4) >= scores[x]
        for x in range(len(adj)):
            if depth[x] % 2 == hp and scores[x]:
                # Any neighbor is a valid opposite-parity singleton surrogate.
                assert all(scores[y] >= scores[x] for y in adj[x])
            assert scores[x] <= W
            checked += 1
        for h in hubs:
            for x in (tips[h][0], tips[h][2]):
                assert x in relevant
            if h != 0:
                parent = next(v for v in adj[h] if depth[v] == depth[h] - 1)
                assert parent in relevant
    return checked


def below_one(u):
    # (3/8)(1 + u^(3/2))^2 <= 1, exact rational test.
    a = F(8, 3) - 1 - u**3
    return a >= 0 and a*a >= 4*u**3


def scalar_checks(rng, trials=100000):
    lo, hi = F(2627, 10000), F(2628, 10000)
    assert not below_one(1-lo) and below_one(1-hi)
    # hi is a rigorous upper bracket for t*. Using it in the denominator
    # gives a conservative rational envelope, checked without radicals.
    for _ in range(trials):
        a, b = [F(rng.randrange(10001), 10000) for _ in range(2)]
        Q = rng.randrange(6, 301)
        t = 2-a-b
        cap = (1-t/Q)/(1-hi/Q)
        if cap >= 1:
            continue
        R = F(8, 3)*cap**3-a**3-b**3
        assert R >= 0 and R*R >= 4*a**3*b**3
    return trials


def main():
    rng = Random(202612011537)
    tests = 1000
    count = sum(check_core(rng, rng.randrange(1, 38)) for _ in range(tests))
    print(f'{tests} random cores, {count} local parity/dual center checks')
    print(f'{scalar_checks(rng)} exact rational envelope checks; t* in (0.2627,0.2628)')


if __name__ == '__main__':
    main()
