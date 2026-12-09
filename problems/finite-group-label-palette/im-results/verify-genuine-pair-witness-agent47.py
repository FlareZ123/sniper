#!/usr/bin/env python3
"""Reproduce the finite checks for Agent 92's 20-vertex two-root witness."""
from collections import deque

VERTICES = tuple(range(20))
EDGES = [
    (0, 1), (0, 2), (2, 3), (3, 4), (4, 5), (5, 1),
    (2, 6), (6, 7), (7, 3), (4, 8), (8, 9), (9, 5),
    (3, 10), (10, 11), (11, 3),
    (0, 12), (12, 13), (13, 14), (14, 15), (15, 1),
    (12, 16), (16, 17), (17, 13), (14, 18), (18, 19), (19, 15),
]
BITS = [
    0, 1, 1, 0, 1, 0, 0, 0, 1, 0, 0, 1, 0,
    0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1,
]
CLAIMED_WEIGHTS = [5, 3, 7, 3, 5, 7, 2, 4, 2, 4, 2, 4, 3, 5, 3, 5, 2, 4, 2, 4]
K = {0, 1, 2, 3, 4, 5, 12, 13, 14, 15}
NORMAL_COMPONENTS = [{6, 7}, {8, 9}, {10, 11}, {16, 17}, {18, 19}]


def adjacency(vertices, edges):
    adj = {v: [] for v in vertices}
    for i, (u, v) in enumerate(edges):
        adj[u].append((v, i))
        adj[v].append((u, i))
    return adj


def components(vertices, edges, removed_vertices=frozenset(), removed_edge=None):
    vertices = [v for v in vertices if v not in removed_vertices]
    filtered_edges = [
        e for i, e in enumerate(edges)
        if i != removed_edge and e[0] not in removed_vertices and e[1] not in removed_vertices
    ]
    adj = adjacency(vertices, filtered_edges)
    seen, out = set(), []
    for start in vertices:
        if start in seen:
            continue
        seen.add(start)
        q, comp = [start], []
        while q:
            x = q.pop()
            comp.append(x)
            for y, _ in adj[x]:
                if y not in seen:
                    seen.add(y)
                    q.append(y)
        out.append(comp)
    return out


def bridges(vertices, edges):
    return [
        (u, v) for i, (u, v) in enumerate(edges)
        if len(components(vertices, edges, removed_edge=i)) > 1
    ]


def articulations(vertices, edges):
    base_count = len(components(vertices, edges))
    return [v for v in vertices if len(components(vertices, edges, {v})) > base_count]


def edge_connectivity(vertices, edges, source, target):
    others = [v for v in vertices if v not in (source, target)]
    best = len(edges) + 1
    for mask in range(1 << len(others)):
        side = {source}
        side.update(v for i, v in enumerate(others) if (mask >> i) & 1)
        cut = sum((u in side) != (v in side) for u, v in edges)
        best = min(best, cut)
    return best


def main():
    assert len(EDGES) == len(BITS) == 26
    assert len({tuple(sorted(e)) for e in EDGES}) == len(EDGES)
    assert all(u != v for u, v in EDGES)

    deg = [0] * 20
    red = [0] * 20
    for (u, v), bit in zip(EDGES, BITS):
        assert bit in (0, 1)
        deg[u] += 1
        deg[v] += 1
        red[u] += bit
        red[v] += bit
    weights = [(deg[v] + 2 * red[v]) % 8 for v in VERTICES]
    assert weights == CLAIMED_WEIGHTS
    assert all(weights[u] != weights[v] for u, v in EDGES)
    assert len(components(VERTICES, EDGES)) == 1
    assert not bridges(VERTICES, EDGES)

    hadj = {v: [] for v in VERTICES}
    for u, v in EDGES:
        if deg[u] % 2 == deg[v] % 2:
            hadj[u].append(v)
            hadj[v].append(u)
    seen, hcomps, colors = set(), [], {}
    for start in VERTICES:
        if start in seen:
            continue
        seen.add(start)
        colors[start] = 0
        q, comp = deque([start]), []
        while q:
            x = q.popleft()
            comp.append(x)
            for y in hadj[x]:
                if y not in seen:
                    seen.add(y)
                    colors[y] = 1 - colors[x]
                    q.append(y)
                else:
                    assert colors[y] != colors[x]
        hcomps.append(comp)
    assert sorted(map(len, hcomps)) == [2, 2, 2, 2, 2, 10]
    assert all(len(c) % 2 == 0 for c in hcomps)
    assert sum(colors.values()) % 2 == 0
    B_total = sum((d // 2) % 2 for d in deg) % 2
    assert B_total == 1
    assert {v for v in VERTICES if deg[v] % 2 == 1} == K

    normal_node = {v: 20 + i for i, comp in enumerate(NORMAL_COMPONENTS) for v in comp}
    qvertices = sorted(K | set(range(20, 25)))
    qedges = []
    for u, v in EDGES:
        if u in K and v in K:
            qedges.append((u, v))
        elif u in K:
            qedges.append((u, normal_node[v]))
        elif v in K:
            qedges.append((v, normal_node[u]))
    assert len(qvertices) == 15 and len(qedges) == 21
    assert len(components(qvertices, qedges)) == 1
    assert not bridges(qvertices, qedges)
    assert edge_connectivity(qvertices, qedges, 0, 1) == 3
    assert all(edge_connectivity(qvertices, qedges, 0, v) == 2
               for v in qvertices if v not in (0, 1))

    g_art = articulations(VERTICES, EDGES)
    q_art = articulations(qvertices, qedges)
    assert g_art == [3]
    assert q_art == [3]

    print("G: 20 vertices, 26 edges, degree sum 52; simple and connected")
    print("weights:", weights)
    print("all 26 edge comparisons: proper")
    print("H component sizes:", sorted(map(len, hcomps)), "; c0 total parity: 0")
    print("B total parity: 1; odd-degree K vertices:", sorted(K))
    print("Q: 15 vertices, 21 edges; bridgeless")
    print("mincut_Q(0,1)=3; mincut_Q(0,v)=2 for every other v")
    print("G articulation points:", g_art, "; Q articulation points:", q_art)


if __name__ == "__main__":
    main()
