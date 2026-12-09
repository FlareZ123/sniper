#!/usr/bin/env python3
"""Exact invariant diagnostics for the rooted even-distance bounds of WOWII 302.
No external dependencies. Exhaustive only for labelled graphs n<=6.
Larger rooted-layer, ordinary random, and equality-family tests are diagnostics.
"""
from functools import lru_cache
from itertools import combinations
from random import Random
import json


def neighbors(n, edges):
    a = [0] * n
    for u, v in edges:
        assert u != v
        a[u] |= 1 << v
        a[v] |= 1 << u
    return a


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def parity_count(a, r):
    seen = layer = 1 << r
    even = 1
    depth = 0
    while layer:
        nxt = 0
        for v in bits(layer):
            nxt |= a[v]
        layer = nxt & ~seen
        seen |= layer
        depth += 1
        if depth % 2 == 0:
            even += layer.bit_count()
    return even if seen == (1 << len(a)) - 1 else None


def invariants(a):
    n = len(a)
    allmask = (1 << n) - 1
    if parity_count(a, 0) is None:
        return None

    @lru_cache(None)
    def clique(mask):
        if not mask:
            return 0
        v = (mask & -mask).bit_length() - 1
        rest = mask ^ (1 << v)
        return max(clique(rest), 1 + clique(rest & a[v]))

    local = [clique(allmask & ~(a[v] | (1 << v))) for v in range(n)]
    f = local.count(max(local))

    # Exact set-cover recurrence. Every set cover of the uncovered vertices
    # contains at least one open neighborhood covering the chosen vertex x.
    @lru_cache(None)
    def total(covered):
        if covered == allmask:
            return 0
        x = min(bits(allmask ^ covered), key=lambda v: a[v].bit_count())
        return 1 + min(total(covered | a[y]) for y in bits(a[x]))

    return total(0), f, [parity_count(a, r) for r in range(n)]


def family(k):
    q = [1]
    edges = [(1, 2)]
    for i in range(k):
        a, x, z, p, s = range(3 + 5 * i, 8 + 5 * i)
        edges += [(0, a), (1, a), (a, x), (x, z), (x, p), (z, s)]
        q += [p, s]
    edges += list(combinations(q, 2))
    return neighbors(5 * k + 3, edges)


def layered(n, rng):
    depth = rng.randint(2, min(7, n - 1))
    layers = [[0]] + [[v] for v in range(1, depth + 1)]
    # Bias additional vertices toward odd layers to exercise small even counts.
    for v in range(depth + 1, n):
        i = rng.choices(range(1, depth + 1), weights=[6 if i % 2 else 1 for i in range(1, depth + 1)])[0]
        layers[i].append(v)
    edges = set()
    def add(u, v):
        edges.add(tuple(sorted((u, v))))
    for i in range(1, depth + 1):
        for v in layers[i]:
            add(v, rng.choice(layers[i - 1]))
    p = rng.random() * 0.9
    for i, layer in enumerate(layers):
        for u, v in combinations(layer, 2):
            if rng.random() < p:
                add(u, v)
        if i:
            for u in layer:
                for v in layers[i - 1]:
                    if rng.random() < p:
                        add(u, v)
    # Deliberately plant a clique in two consecutive layers, without changing
    # any BFS distance or requiring that it be a maximum antineighborhood clique.
    i = rng.randint(1, depth)
    pool = layers[i - 1] + layers[i]
    q = rng.sample(pool, rng.randint(2, len(pool)))
    for u, v in combinations(q, 2):
        add(u, v)
    return neighbors(n, edges)


def run():
    counts = dict(exhaustive_connected=0, random_connected=0, layered=0,
                  families=0, roots=0, f1_roots=0, f2_roots=0, small_even_roots=0)
    equality = set()

    def check(a, source):
        inv = invariants(a)
        if inv is None:
            return
        counts[source] += 1
        gamma, f, evens = inv
        n = len(a)
        assert 2 * gamma <= n + f, (a, inv)
        for t in evens:
            counts['roots'] += 1
            assert gamma <= (2 if t == 1 else 2*t-1), (a, inv, t)
            if f == 1:
                counts['f1_roots'] += 1
                if t == 3:
                    assert gamma <= 4, (a, inv, t)
                if t >= 4:
                    assert gamma <= 2*t-3, (a, inv, t)
                    if gamma == 2*t-3 and t == min(evens):
                        equality.add(t)
            if f == 2:
                counts['f2_roots'] += 1
                if t >= 4:
                    assert gamma <= 2*t-2, (a, inv, t)
            if t <= 4:
                counts['small_even_roots'] += 1
                assert gamma <= t + f, (a, inv, t)
        if gamma > min(evens)+f:
            assert min(evens) >= 5 and n >= 2*min(evens)+f+2, (a, inv)
        return inv

    for n in range(3, 7):
        pairs = list(combinations(range(n), 2))
        for mask in range(1 << len(pairs)):
            check(neighbors(n, (pairs[i] for i in bits(mask))), 'exhaustive_connected')
    rng = Random(302024)
    for _ in range(3000):
        n = rng.randrange(7, 19)
        p = rng.uniform(0.12, 0.85)
        check(neighbors(n, ((u, v) for u, v in combinations(range(n), 2) if rng.random() < p)), 'random_connected')
    for _ in range(6000):
        check(layered(rng.randrange(7, 20), rng), 'layered')
    for k in range(2, 6):
        gamma, f, evens = check(family(k), 'families')
        assert (gamma, f, min(evens)) == (2*k+1, 1, k+2)
    counts['f1_equality_parameters'] = sorted(equality)
    counts['status'] = 'PASS'
    print(json.dumps(counts, sort_keys=True))


if __name__ == '__main__':
    run()
