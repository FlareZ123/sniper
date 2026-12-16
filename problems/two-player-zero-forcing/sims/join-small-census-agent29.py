#!/usr/bin/env python3
"""Exact small-factor census for Annor--Howerton Question 1.

Enumerates every connected labelled simple graph of orders 3, 4 and 5,
then every join in the factor-size ranges listed in the output. The main
solver uses the exact lexicographic representative lemma proved in
im-results/twin-periodicity-agent1.md; for every 3x3 and 3x4 join it is
cross-checked against the full set-valued seed-pair recursion.

Python 3.10+, standard library only.
"""
from functools import lru_cache
from itertools import combinations


def connected(adj):
    seen = 1
    while True:
        expanded = seen
        for i, row in enumerate(adj):
            if (seen >> i) & 1:
                expanded |= row
        if expanded == seen:
            return seen == (1 << len(adj)) - 1
        seen = expanded


def graphs(n):
    edges = list(combinations(range(n), 2))
    for mask in range(1 << len(edges)):
        adj = [0] * n
        for k, (u, v) in enumerate(edges):
            if (mask >> k) & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        if connected(adj):
            yield tuple(adj)


def graph_join(g, h):
    n, m = len(g), len(h)
    all_g, all_h = (1 << n) - 1, (1 << m) - 1
    return tuple(g[i] | (all_h << n) for i in range(n)) + tuple(
        (h[j] << n) | all_g for j in range(m)
    )


def max_retained_forces(adj):
    """Exact total forces in the lexicographically maximal retained pair.

    Coordinates are (D,M), where D is the last mover. At odd white count
    D moves; at even white count M moves. The representative lemma ensures
    that one lexicographic representative per child is sufficient.
    """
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
            is_force = bool(targets[mover] & bit)
            candidate = (child[0] + int(mover == 0 and is_force),
                         child[1] + int(mover == 1 and is_force))
            key = (candidate[mover], candidate[1 - mover])
            if best is None or key > best[0]:
                best = (key, candidate)
        return best[1]

    return sum(value(0, 0))


def full_set_outcomes(adj):
    """Independent exact set-valued recursion in Alice/Bob seed counts."""
    n = len(adj)
    full = (1 << n) - 1

    @lru_cache(maxsize=None)
    def outcomes(alice, bob):
        white = full ^ (alice | bob)
        if not white:
            return frozenset({(0, 0)})
        mover = 0 if ((alice | bob).bit_count() & 1) == 0 else 1
        targets = [0, 0]
        for colour, coloured in enumerate((alice, bob)):
            remaining = coloured
            while remaining:
                bit = remaining & -remaining
                remaining ^= bit
                neighbours = adj[bit.bit_length() - 1] & white
                if neighbours and not (neighbours & (neighbours - 1)):
                    targets[colour] |= neighbours
        safe = white & ~(targets[0] | targets[1])
        legal = (safe | targets[mover]) if safe else white
        candidates = []
        while legal:
            bit = legal & -legal
            legal ^= bit
            child = outcomes(alice | (bit if mover == 0 else 0),
                             bob | (bit if mover == 1 else 0))
            is_force = bool(targets[mover] & bit)
            for a, b in child:
                candidates.append((a + int(mover == 0 and not is_force),
                                   b + int(mover == 1 and not is_force)))
        best = min(pair[mover] for pair in candidates)
        return frozenset(pair for pair in candidates if pair[mover] == best)

    return outcomes(0, 0)


family = {n: list(graphs(n)) for n in (3, 4, 5)}
force = {g: max_retained_forces(g) for n in family for g in family[n]}
print("connected labelled graphs:", {n: len(gs) for n, gs in family.items()})

for n, m in ((3, 3), (3, 4), (4, 4), (3, 5)):
    tested = 0
    max_excess = 0
    for g in family[n]:
        for h in family[m]:
            j = graph_join(g, h)
            excess = max_retained_forces(j) - force[g] - force[h]
            tested += 1
            max_excess = max(max_excess, excess)
            assert excess <= 0, (n, m, g, h, excess)
            if n == 3 and m <= 4:
                exact = full_set_outcomes(j)
                exact_zg = min(map(sum, exact))
                assert exact_zg == n + m - max_retained_forces(j)
    print(f"factor orders {n}x{m}: {tested} joins; maximum force excess={max_excess}")

print("PASS: no Q1 violation in the exhaustive ranges above.")
