#!/usr/bin/env python3
"""Join inequality census up to factor order five, modulo graph isomorphism.

Every connected simple graph is generated on 3, 4 and 5 vertices and
canonicalized over all vertex permutations. Every pair of resulting
isomorphism classes is joined and evaluated by exact retained-force DP.
The lexicographic representative lemma used by the DP is proved in
../im-results/twin-periodicity-agent1.md.

Python 3.10+, standard library only.
"""
from functools import lru_cache
from itertools import combinations, permutations


def connected(adj):
    seen = 1
    while True:
        expanded = seen
        for i, row in enumerate(adj):
            if seen >> i & 1:
                expanded |= row
        if expanded == seen:
            return seen == (1 << len(adj)) - 1
        seen = expanded


def graphs(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        adj = [0] * n
        for k, (u, v) in enumerate(edges):
            if mask >> k & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        if connected(adj):
            yield tuple(adj)


def canonical(adj):
    n = len(adj)
    best = None
    for order in permutations(range(n)):
        rows = []
        for i in range(n):
            row = 0
            for j in range(n):
                if adj[order[i]] >> order[j] & 1:
                    row |= 1 << j
            rows.append(row)
        candidate = tuple(rows)
        if best is None or candidate < best:
            best = candidate
    return best


def graph_join(g, h):
    n, m = len(g), len(h)
    all_g, all_h = (1 << n) - 1, (1 << m) - 1
    return tuple(g[i] | (all_h << n) for i in range(n)) + tuple(
        (h[j] << n) | all_g for j in range(m)
    )


def max_retained_forces(adj):
    n = len(adj)
    full = (1 << n) - 1

    @lru_cache(maxsize=None)
    def value(d_coloured, m_coloured):
        white = full ^ (d_coloured | m_coloured)
        if not white:
            return (0, 0)
        mover = 0 if white.bit_count() & 1 else 1
        targets = [0, 0]
        for colour, coloured in enumerate((d_coloured, m_coloured)):
            remaining = coloured
            while remaining:
                bit = remaining & -remaining
                remaining ^= bit
                neighbours = adj[bit.bit_length() - 1] & white
                if neighbours and not (neighbours & (neighbours - 1)):
                    targets[colour] |= neighbours
        safe = white & ~(targets[0] | targets[1])
        legal = (safe | targets[mover]) if safe else white
        best = None
        while legal:
            bit = legal & -legal
            legal ^= bit
            child = value(d_coloured | (bit if mover == 0 else 0),
                          m_coloured | (bit if mover == 1 else 0))
            force = bool(targets[mover] & bit)
            candidate = (child[0] + int(mover == 0 and force),
                         child[1] + int(mover == 1 and force))
            key = (candidate[mover], candidate[1 - mover])
            if best is None or key > best[0]:
                best = (key, candidate)
        return best[1]

    return sum(value(0, 0))


classes = {}
for n in (3, 4, 5):
    classes[n] = sorted({canonical(g) for g in graphs(n)})
print("connected isomorphism classes:", {n: len(gs) for n, gs in classes.items()})
force = {g: max_retained_forces(g) for gs in classes.values() for g in gs}

pairs = ((3, 3), (3, 4), (4, 4), (3, 5), (4, 5), (5, 5))
total = 0
for n, m in pairs:
    maximum_excess = 0
    for g in classes[n]:
        for h in classes[m]:
            excess = max_retained_forces(graph_join(g, h)) - force[g] - force[h]
            maximum_excess = max(maximum_excess, excess)
            assert excess <= 0, (n, m, g, h, excess)
    count = len(classes[n]) * len(classes[m])
    total += count
    print(f"{n}x{m}: {count} joins; maximum force excess={maximum_excess}")
print(f"PASS: {total} nonisomorphic factor-pair joins; no Q1 violation.")
