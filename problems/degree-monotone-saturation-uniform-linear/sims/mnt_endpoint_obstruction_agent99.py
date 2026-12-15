#!/usr/bin/env python3
"""Exact endpoint-saturation obstruction in a Petersen-based cubic MNT graph.

Constructs the inflated-K4 graph from three copies of Petersen minus z.
For the added edge (central x, vertex 2), exhaustive Hamilton-path search
shows that the augmented graph is traceable but neither endpoint can be the
terminal pair of a Hamilton path. Thus this cubic MNT graph is not
endpoint-saturated.
"""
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
    modules = []
    g = [set() for _ in range(28)]
    for i in range(3):
        mapping = {v: 1 + 9 * i + j for j, v in enumerate(remaining)}
        modules.append(mapping)
        for v in remaining:
            for w in p[v]:
                if w in mapping and v < w:
                    add_edge(g, mapping[v], mapping[w])
    for mapping in modules:
        add_edge(g, 0, mapping[1])
    add_edge(g, modules[0][4], modules[1][4])
    add_edge(g, modules[0][5], modules[2][4])
    add_edge(g, modules[1][5], modules[2][5])
    return g


def masks(g):
    return [sum(1 << w for w in nbrs) for nbrs in g]


def hamilton_path(adj):
    n = len(adj)
    full = (1 << n) - 1

    @lru_cache(None)
    def dfs(mask, last):
        if mask == full:
            return (last,)
        choices = adj[last] & ~mask
        while choices:
            bit = choices & -choices
            choices ^= bit
            nxt = bit.bit_length() - 1
            tail = dfs(mask | bit, nxt)
            if tail is not None:
                return (last,) + tail
        return None

    for start in range(n):
        path = dfs(1 << start, start)
        if path is not None:
            return path
    return None


def hamilton_path_with_fixed_endpoint(adj, forbidden, endpoint):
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
            nxt = bit.bit_length() - 1
            if dfs(mask | bit, nxt):
                return True
        return False

    return dfs(1 << endpoint, endpoint)


def main():
    g = build_graph()
    assert len(g) == 28
    assert sorted(map(len, g)) == [3] * 28
    adj = masks(g)
    assert hamilton_path(adj) is None

    x, v = 0, 2
    assert v not in g[x]
    augmented = [set(nbrs) for nbrs in g]
    add_edge(augmented, x, v)
    path = hamilton_path(masks(augmented))
    assert path is not None and len(path) == 28
    assert any(set(path[i:i + 2]) == {x, v} for i in range(27))
    assert not hamilton_path_with_fixed_endpoint(adj, v, x)
    assert not hamilton_path_with_fixed_endpoint(adj, x, v)
    edge_index = next(i for i in range(27) if set(path[i:i + 2]) == {x, v})
    assert 0 < edge_index < 26
    assert path == (
        10, 0, 2, 1, 6, 9, 7, 5, 8, 3, 4, 13, 12, 11,
        16, 18, 15, 17, 14, 23, 25, 20, 19, 24, 26, 21, 22, 27
    )
    print("PASS", {
        "order": 28,
        "regular_degree": 3,
        "base_hamilton_path": False,
        "augmented_pair": [x, v],
        "augmented_hamilton_path": path,
        "new_edge_position": edge_index,
        "terminal_path_ending_at_x_in_G_minus_v": False,
        "terminal_path_ending_at_v_in_G_minus_x": False,
    })


if __name__ == "__main__":
    main()
