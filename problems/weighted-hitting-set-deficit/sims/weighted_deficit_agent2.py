#!/usr/bin/env python3
"""Exact diagnostics for sharp rank-two and deficit-one hitting-set bounds."""
from fractions import Fraction as F
from itertools import combinations
from random import Random


def hitting_profile(lists):
    n = max((x.bit_length() for x in lists), default=0)
    hit = [all(t & e for e in lists) for t in range(1 << n)]
    counts = [0] * (n + 1)
    for t, ok in enumerate(hit):
        if ok and all(not hit[t ^ (1 << v)] for v in range(n) if t >> v & 1):
            counts[t.bit_count()] += 1
    return counts


def weight(profile, s):
    return sum((F(c, s**k) for k, c in enumerate(profile)), F())


def graph_case(n, edges):
    masks = [(1 << u) | (1 << v) for u, v in edges]
    p = hitting_profile(masks)
    tau = next(k for k, c in enumerate(p) if c)
    delta = len(edges) - tau
    w = weight(p, 2)
    assert w*w*2**delta >= 1, (n, edges, w, delta)
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    unseen = set(range(n))
    exact = True
    while unseen:
        v = unseen.pop()
        stack = [v]
        comp = [v]
        while stack:
            for u in adj[stack.pop()] & unseen:
                unseen.remove(u)
                stack.append(u)
                comp.append(u)
        if sorted(len(adj[u]) for u in comp) not in ([0], [1, 1], [2]*4):
            exact = False
    assert (w*w*2**delta == 1) == exact, (n, edges, w, delta)


def star_formula(s, a):
    x = F(sum(a), s)
    product = F(1)
    for ai in a:
        product *= 1 - F(ai, s)
    return 1 - x*product


def partitions(n, least=1):
    if n == 0:
        yield ()
    for a in range(least, n+1):
        for tail in partitions(n-a, a):
            yield (a,) + tail


def main():
    graphs = 0
    for n in range(7):
        pairs = list(combinations(range(n), 2))
        for mask in range(1 << len(pairs)):
            graph_case(n, [e for i, e in enumerate(pairs) if mask >> i & 1])
            graphs += 1
    rng = Random(20261203)
    for _ in range(2000):
        n = rng.randrange(7, 13)
        density = rng.random()
        graph_case(n, [e for e in combinations(range(n), 2) if rng.random() < density])
        graphs += 1
    stars = triangles = 0
    for s in range(1, 21):
        bound = 1 - F(s-1, s)**s
        for j in range(1, s+1):
            for a in partitions(j):
                assert star_formula(s, a) >= bound
                stars += 1
        assert star_formula(s, (1,)*s) == bound
        for x in range(1,s):
            for y in range(1,s):
                for z in range(1,s):
                    if max(x+y, x+z, y+z) > s:
                        continue
                    X,Y,Z = F(x,s), F(y,s), F(z,s)
                    w = X+Y+Z-X*Y-X*Z-Y*Z+(1-X-Y)*(1-X-Z)*(1-Y-Z)
                    assert w >= bound and w >= F(11,16)
                    triangles += 1
    print(f'PASS {graphs} graph cases; {stars} star profiles; {triangles} triangle profiles')


if __name__ == '__main__':
    main()
