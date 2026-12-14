#!/usr/bin/env python3
"""Literal exact graph and path checks for both minimum-order T=7 families.

Standard library only. Analytic family/classification proof is separate.
Every computed disjoint-path witness is validated against literal adjacency.
"""

import hashlib
import json
from collections import deque
from math import factorial


def build(t, twisted):
    matchings = [((0, 1), (2, 3), (4, 5)),
                 ((1, 2), (3, 4), (5, 0)) if twisted else
                 ((0, 1), (2, 3), (4, 5))]
    n = 6 * (t + 1)
    adj = [set() for _ in range(n)]

    def core(c, i, j):
        return (3 * c + i) * t + j

    def edge(u, v):
        assert u != v
        adj[u].add(v)
        adj[v].add(u)

    for c in range(2):
        for i in range(3):
            for j in range(t):
                u = core(c, i, j)
                for ii in range(i + 1, 3):
                    for jj in range(t):
                        if j != jj:
                            edge(u, core(c, ii, jj))
                for w in matchings[c][i]:
                    edge(u, 6 * t + w)
    return adj, matchings, core


def lift(t, matchings, core, hubs, cores):
    n = 6 * (t + 1)
    permutation = list(range(n))
    for c in range(2):
        cc = cores[c]
        for i in range(3):
            image = {hubs[w] for w in matchings[c][i]}
            rows = [ii for ii in range(3) if set(matchings[cc][ii]) == image]
            assert len(rows) == 1
            for j in range(t):
                permutation[core(c, i, j)] = core(cc, rows[0], j)
    for w in range(6):
        permutation[6 * t + w] = 6 * t + hubs[w]
    return permutation


def generators(t, twisted, matchings, core):
    if twisted:
        data = [([(w + 1) % 6 for w in range(6)], [1, 0]),
                ([(1 - w) % 6 for w in range(6)], [0, 1])]
    else:
        data = [([2, 3, 4, 5, 0, 1], [0, 1]),
                ([2, 3, 0, 1, 4, 5], [0, 1]),
                ([1, 0, 2, 3, 4, 5], [0, 1]),
                (list(range(6)), [1, 0])]
    out = [lift(t, matchings, core, h, c) for h, c in data]
    n = 6 * (t + 1)
    for col in ([*range(1, t), 0], [1, 0, *range(2, t)]):
        permutation = list(range(n))
        for i in range(3):
            for j in range(t):
                permutation[core(0, i, j)] = core(0, i, col[j])
        out.append(permutation)
    return out, data


def orbits(items, generators, action):
    remaining = set(items)
    result = []
    while remaining:
        first = min(remaining)
        found = {first}
        pending = [first]
        while pending:
            x = pending.pop()
            for g in generators:
                y = action(g, x)
                if y not in found:
                    found.add(y)
                    pending.append(y)
        remaining.difference_update(found)
        result.append(found)
    return result


def projected_order(data):
    gens = [tuple(c + [2 + w for w in h]) for h, c in data]
    identity = tuple(range(8))
    found = {identity}
    pending = [identity]
    while pending:
        x = pending.pop()
        for g in gens:
            y = tuple(g[x[v]] for v in range(8))
            if y not in found:
                found.add(y)
                pending.append(y)
    return len(found)


def connected_components(adj, removed):
    remaining = set(range(len(adj))) - set(removed)
    result = []
    while remaining:
        first = min(remaining)
        found = {first}
        pending = [first]
        while pending:
            u = pending.pop()
            for v in adj[u] & remaining:
                if v not in found:
                    found.add(v)
                    pending.append(v)
        result.append(found)
        remaining.difference_update(found)
    return result


def internally_disjoint_paths(adj, source, sink, count=6):
    n = len(adj)
    assert sink not in adj[source] and source != sink
    graph = [[] for _ in range(2 * n)]

    def add(u, v, capacity):
        a = [v, len(graph[v]), capacity, capacity]
        b = [u, len(graph[u]), 0, 0]
        graph[u].append(a)
        graph[v].append(b)

    for v in range(n):
        add(2 * v, 2 * v + 1, n if v in (source, sink) else 1)
    for u in range(n):
        for v in sorted(adj[u]):
            add(2 * u + 1, 2 * v, n)
    start, finish = 2 * source + 1, 2 * sink
    flow = 0
    while flow < count:
        previous = [None] * (2 * n)
        previous[start] = (-1, -1)
        queue = deque([start])
        while queue and previous[finish] is None:
            u = queue.popleft()
            for i, e in enumerate(graph[u]):
                if e[2] and previous[e[0]] is None:
                    previous[e[0]] = (u, i)
                    queue.append(e[0])
        assert previous[finish] is not None, (source, sink, flow)
        v = finish
        while v != start:
            u, i = previous[v]
            e = graph[u][i]
            e[2] -= 1
            graph[v][e[1]][2] += 1
            v = u
        flow += 1

    # Extract the resulting integral paths using only original directed arcs.
    positive = [[max(0, e[3] - e[2]) if e[3] else 0 for e in row]
                for row in graph]
    paths = []
    for _ in range(count):
        previous = [None] * (2 * n)
        previous[start] = (-1, -1)
        queue = deque([start])
        while queue and previous[finish] is None:
            u = queue.popleft()
            for i, e in enumerate(graph[u]):
                if positive[u][i] and previous[e[0]] is None:
                    previous[e[0]] = (u, i)
                    queue.append(e[0])
        assert previous[finish] is not None
        network_path = []
        v = finish
        while v != start:
            u, i = previous[v]
            network_path.append((u, v))
            positive[u][i] -= 1
            v = u
        network_path.reverse()
        path = [source]
        for u, v in network_path:
            if u % 2 == 1 and v % 2 == 0:
                path.append(v // 2)
        paths.append(path)

    # Direct certificate check independent of the residual-network mechanics.
    internal = set()
    for path in paths:
        assert path[0] == source and path[-1] == sink
        assert len(set(path)) == len(path)
        assert all(v in adj[u] for u, v in zip(path, path[1:]))
        middle = set(path[1:-1])
        assert not internal.intersection(middle)
        internal.update(middle)
    return paths


def verify(t, twisted):
    adj, matchings, core = build(t, twisted)
    n = len(adj)
    assert all(len(row) == 2 * t for row in adj)
    triangles = [sum(v in adj[w] for v in adj[u] for w in adj[u] if v < w)
                 for u in range(n)]
    assert triangles[:6 * t] == [(t - 1) * (t - 2)] * (6 * t)
    assert triangles[6 * t:] == [0] * 6
    gens, projected = generators(t, twisted, matchings, core)
    for g in gens:
        assert sorted(g) == list(range(n))
        assert all((v in adj[u]) == (g[v] in adj[g[u]])
                   for u in range(n) for v in range(u + 1, n))
    vo = orbits(range(n), gens, lambda g, x: g[x])
    edges = [(u, v) for u in range(n) for v in sorted(adj[u]) if u < v]
    eo = orbits(edges, gens, lambda g, e: tuple(sorted((g[e[0]], g[e[1]]))))
    assert sorted(map(len, vo)) == [6, 6 * t]
    assert sorted(map(len, eo)) == sorted([12 * t, 6 * t * (t - 1)])
    cut = list(range(6 * t, n))
    components = connected_components(adj, cut)
    assert sorted(map(len, components)) == [3 * t, 3 * t]
    twins = [(u - 6 * t, v - 6 * t) for u in cut for v in cut
             if u < v and adj[u] == adj[v]]
    assert len(twins) == (0 if twisted else 3)
    stream = hashlib.sha256()
    pair_count = 0
    path_count = 0
    maximum_length = 0
    for u in range(n):
        for v in range(u + 1, n):
            if v in adj[u]:
                continue
            paths = internally_disjoint_paths(adj, u, v)
            stream.update((json.dumps([u, v, paths], separators=(",", ":")) + "\n").encode())
            pair_count += 1
            path_count += len(paths)
            maximum_length = max(maximum_length, max(len(path) - 1 for path in paths))
    po = projected_order(projected)
    assert po == (12 if twisted else 96)
    return {"family": "twisted" if twisted else "aligned", "T": t,
            "vertices": n, "edges": len(edges), "degree": 2 * t,
            "triangle_counts": {"core": triangles[0], "hubs": 0},
            "generator_count": len(gens), "vertex_orbit_sizes": sorted(map(len, vo)),
            "edge_orbit_sizes": sorted(map(len, eo)), "projected_group_order": po,
            "full_group_order_from_structural_proof": po * factorial(t) ** 2,
            "hub_twin_pairs": twins, "six_hub_cut_components": sorted(map(len, components)),
            "nonadjacent_pairs_with_six_validated_paths": pair_count,
            "validated_paths": path_count, "maximum_path_length_edges": maximum_length,
            "validated_path_stream_sha256": stream.hexdigest(), "connectivity": 6}


if __name__ == "__main__":
    print(json.dumps({"scope": "Literal witnesses and exact path certificates; classification analytic",
                      "results": [verify(7, False), verify(7, True)]}, indent=2, sort_keys=True))
