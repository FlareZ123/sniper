#!/usr/bin/env python3
"""Independent bit-mask replay of the subdivision-corona formulas.
Run Python 3 (stdlib only). Parallel edges are distinct indexed edges.
The direct solver tests domination/certification literally; it only forces
isolated vertices and neighbors of leaves (necessary for any certificate).
"""
from itertools import combinations, product
from collections import Counter


def direct(n, edges, deleted=None):
    alive = ((1 << n) - 1) if deleted is None else ((1 << n) - 1) ^ (1 << deleted)
    adj = [0] * n
    for u, v in edges:
        if u != deleted and v != deleted:
            adj[u] |= 1 << v
            adj[v] |= 1 << u
    fixed = 0
    for v in range(n):
        if alive >> v & 1:
            if adj[v] == 0:
                fixed |= 1 << v
            elif adj[v].bit_count() == 1:
                fixed |= adj[v]
    free = [v for v in range(n) if (alive & ~fixed) >> v & 1]
    for k in range(len(free) + 1):
        for choice in combinations(free, k):
            selected = fixed | sum(1 << v for v in choice)
            outside = alive ^ selected
            if all((adj[v] & outside).bit_count() != 1 if selected >> v & 1 else bool(adj[v] & selected)
                   for v in range(n) if alive >> v & 1):
                return fixed.bit_count() + k
    raise AssertionError('full vertex set is always certified')


def connected(n, edges):
    seen = {0}
    while True:
        old = len(seen)
        for u, v in edges:
            if u in seen or v in seen:
                seen.update((u, v))
        if len(seen) == old:
            return old == n


def make(n, core, t):
    edges, pendant, internal = [], [], []
    nxt = n
    for u, v in core:
        a = nxt
        nxt += 1
        edges.extend(((u, a), (v, a)))
        internal.append((u, v, a))
    for v in range(n):
        for _ in range(t[v]):
            a, l = nxt, nxt + 1
            nxt += 2
            edges.extend(((v, a), (a, l)))
            pendant.append((v, a, l))
    return nxt, edges, pendant, internal


def objective(n, core, t):
    degree = [0] * n
    for u, v in core:
        degree[u] += 1
        degree[v] += 1
    weight = [degree[v] - t[v] - 1 for v in range(n)]
    max_gain = max(sum(weight[v] for v in range(n) if mask >> v & 1)
                   - sum((mask >> u & 1) and (mask >> v & 1) for u, v in core)
                   for mask in range(1 << n))
    return sum(t) + len(core) - max_gain, degree, weight


def check(n, core, t, counts):
    N, edges, pendant, internal = make(n, core, t)
    c, degree, weight = objective(n, core, t)
    got = direct(N, edges)
    assert got == c, (n, core, t, got, c)
    counts['all_coronas'] += 1
    if max(weight) > 0:
        return
    counts['endpoint_coronas'] += 1
    for v, a, l in pendant:
        core_inc = 2 if n == 1 and t[v] == 1 else int(weight[v] < 0)
        leaf_inc = t[v] + 1 if degree[v] == 0 else t[v] - degree[v]
        for edge, inc in [((v, a), core_inc), ((a, l), leaf_inc)]:
            actual = direct(N, [e for e in edges if e != edge]) - c
            assert actual == inc, ('pendant edge', n, core, t, edge, inc, actual)
            counts['edge_deletions'] += 1
        for x, inc in [(a, core_inc - 1), (l, leaf_inc - 1)]:
            actual = direct(N, edges, x) - c
            assert actual == inc, ('pendant vertex', n, core, t, x, inc, actual)
            counts['vertex_deletions'] += 1
    for u, v, a in internal:
        for cut, retained in [(u, v), (v, u)]:
            inc = t[retained] + 1 if degree[retained] == 1 else -weight[retained]
            actual = direct(N, [e for e in edges if e != (cut, a)]) - c
            assert actual == inc, ('core edge', n, core, t, cut, a, inc, actual)
            counts['edge_deletions'] += 1
        actual = direct(N, edges, a) - c
        assert actual == -1, ('core subdivision', n, core, t, a, actual)
        counts['vertex_deletions'] += 1
    for v in range(n):
        neighbors = {u for u, w in core if w == v} | {w for u, w in core if u == v}
        inc = t[v] - sum(weight[w] for w in neighbors) + sum(u in neighbors and w in neighbors for u, w in core) + sum(degree[w] == 1 for w in neighbors)
        actual = direct(N, edges, v) - c
        assert actual == inc, ('core vertex', n, core, t, v, inc, actual)
        counts['vertex_deletions'] += 1


def main():
    counts = Counter()
    for n in range(1, 5):
        pairs = list(combinations(range(n), 2))
        max_mult = 3 if n <= 3 else 2
        for mult in product(range(max_mult + 1), repeat=len(pairs)):
            core = [e for e, k in zip(pairs, mult) for _ in range(k)]
            if not connected(n, core):
                continue
            for t in product(range(1, 4), repeat=n):
                # Explicit size bound, not a proof assumption.
                if n + 2 * sum(t) + len(core) <= 17:
                    check(n, core, t, counts)
    print(dict(sorted(counts.items())))
    print('PASS')


if __name__ == '__main__':
    main()
