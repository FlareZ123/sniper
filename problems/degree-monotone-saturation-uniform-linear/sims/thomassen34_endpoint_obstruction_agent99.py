#!/usr/bin/env python3
"""Exact cut obstruction in Thomassen's 34-vertex hypotraceable graph."""
from functools import lru_cache


def add_edge(g, u, v):
    g[u].add(v)
    g[v].add(u)


def build_graph():
    p = [set() for _ in range(10)]
    for i in range(5):
        add_edge(p, i, (i + 1) % 5)
        add_edge(p, i, i + 5)
        add_edge(p, i + 5, ((i + 2) % 5) + 5)
    remaining = list(range(1, 10))
    internal = [v for v in remaining if v != 1]
    g = [set() for _ in range(34)]
    modules = []
    for i in range(4):
        mapping = {
            v: (0 if i < 2 else 1) if v == 1 else 2 + 8 * i + internal.index(v)
            for v in remaining
        }
        modules.append(mapping)
        for v in remaining:
            for w in p[v]:
                if w in mapping and v < w and mapping[v] != mapping[w]:
                    add_edge(g, mapping[v], mapping[w])
    for i, j in ((0, 2), (1, 3)):
        add_edge(g, modules[i][4], modules[j][4])
        add_edge(g, modules[i][5], modules[j][5])
    return g


def masks(g):
    return [sum(1 << w for w in nbrs) for nbrs in g]


def has_path(adj, forbidden):
    n = len(adj)
    target = ((1 << n) - 1) ^ (1 << forbidden)

    @lru_cache(None)
    def dfs(mask, last):
        if mask == target:
            return True
        choices = adj[last] & target & ~mask
        while choices:
            bit = choices & -choices
            choices ^= bit
            if dfs(mask | bit, bit.bit_length() - 1):
                return True
        return False

    return any(dfs(1 << start, start) for start in range(n) if start != forbidden)


def component_sizes(g, deleted):
    remaining = set(range(len(g))) - set(deleted)
    sizes = []
    while remaining:
        start = remaining.pop()
        stack = [start]
        size = 1
        while stack:
            v = stack.pop()
            for w in tuple(remaining):
                if w in g[v]:
                    remaining.remove(w)
                    stack.append(w)
                    size += 1
        sizes.append(size)
    return sorted(sizes)


def main():
    g = build_graph()
    assert len(g) == 34
    degrees = sorted(map(len, g))
    assert degrees == [3] * 32 + [4, 4], degrees
    adj = masks(g)
    w1, v = 0, 3
    assert not (adj[w1] >> v) & 1
    assert has_path(adj, v)
    assert has_path(adj, w1)
    pair_components = component_sizes(g, {w1, v})
    assert len(pair_components) == 2, pair_components
    print("PASS", {
        "order": 34,
        "degree_sequence": degrees,
        "nonedge": [w1, v],
        "G_minus_v_traceable": True,
        "G_minus_w1_traceable": True,
        "components_after_deleting_pair": pair_components,
        "both_terminal_orientations_impossible_by_disconnection": True,
    })


if __name__ == "__main__":
    main()
