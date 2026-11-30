#!/usr/bin/env python3
"""Exhaustive Z_g-Z census for connected graph isomorphism classes through order 7.

Uses NetworkX's Graph Atlas (Read--Wilson, all graph isomorphism classes up
to seven vertices). The game DP is exact via the lexicographic representative
lemma in problems/two-player-zero-forcing/im-results/twin-periodicity-agent1.md.
Ordinary zero forcing is computed by exhaustive initial-set search.
Requires NetworkX 3.6.1.
"""
from collections import Counter
from functools import lru_cache
import networkx as nx


def adjacency(graph):
    vertices = sorted(graph.nodes())
    index = {v: i for i, v in enumerate(vertices)}
    rows = [0] * len(vertices)
    for u, v in graph.edges():
        rows[index[u]] |= 1 << index[v]
        rows[index[v]] |= 1 << index[u]
    return tuple(rows)


def game_forces(adj):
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


def zero_forcing_number(adj):
    n = len(adj)
    full = (1 << n) - 1
    for size in range(1, n + 1):
        for initial in range(1 << n):
            if initial.bit_count() != size:
                continue
            coloured = initial
            white = full ^ coloured
            while white:
                forced = 0
                sources = coloured
                while sources:
                    bit = sources & -sources
                    sources ^= bit
                    neighbours = adj[bit.bit_length() - 1] & white
                    if neighbours and not (neighbours & (neighbours - 1)):
                        forced |= neighbours
                if not forced:
                    break
                coloured |= forced
                white ^= forced
            if not white:
                return size
    raise AssertionError("connected graph should have a zero forcing set")


atlas = nx.graph_atlas_g()
assert len(atlas) == 1253
expected = {3: 2, 4: 6, 5: 21, 6: 112, 7: 853}
actual = {}
for n in range(3, 8):
    graphs = [g for g in atlas if len(g) == n and nx.is_connected(g)]
    actual[n] = len(graphs)
    assert actual[n] == expected[n]
    gaps = Counter()
    min_force = n
    for graph in graphs:
        adj = adjacency(graph)
        forces = game_forces(adj)
        z = zero_forcing_number(adj)
        zg = n - forces
        gap = zg - z
        assert 0 <= gap <= 1, (n, adj, forces, z, gap)
        assert forces >= 1
        gaps[gap] += 1
        min_force = min(min_force, forces)
    print(f"n={n}: classes={len(graphs)}, min F={min_force}, "
          f"gap distribution={dict(sorted(gaps.items()))}")

print(f"PASS: {sum(actual.values())} connected classes, orders 3..7; "
      "F>=1 and 0<=Z_g-Z<=1 for every graph.")
print("Hence the join inequality holds for every connected pair with both factor orders in [3,7].")
