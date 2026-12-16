#!/usr/bin/env python3
"""Generate the 78-vertex two-fragment indicated-domination witness.

Standard library only. Prints exact graph JSON, including adjacency and
edge lists. Checks only elementary graph structure, connectedness, and
girth; no game computation or cut-subset census is performed.
"""

from collections import deque
from itertools import combinations
import json


K4_EDGES = tuple(combinations(range(4), 2))


def fragment_edges():
    edges = []
    ports = []
    for core in range(3):
        base = 13 * core
        for index, edge in enumerate(K4_EDGES):
            edges.extend((base + endpoint, base + 4 + index) for endpoint in edge)
        edges.extend([
            (base + 11, base + 5), (base + 11, base + 8),
            (base + 12, base + 6), (base + 12, base + 7),
            (base + 10, base + 9),
            (base + 10, 13 * ((core + 1) % 3) + 4),
        ])
        ports.extend([base + 10, base + 11, base + 12])
    assert len(edges) == 54 and len(ports) == 9
    return edges, ports


def girth(adjacency):
    shortest = len(adjacency) + 1
    for source in range(len(adjacency)):
        distance = [-1] * len(adjacency)
        parent = [-1] * len(adjacency)
        distance[source] = 0
        queue = deque([source])
        while queue:
            u = queue.popleft()
            for v in adjacency[u]:
                if distance[v] < 0:
                    distance[v] = distance[u] + 1
                    parent[v] = u
                    queue.append(v)
                elif parent[u] != v and parent[v] != u:
                    shortest = min(shortest, distance[u] + distance[v] + 1)
    return shortest


def build():
    local_edges, local_ports = fragment_edges()
    raw_edges = [(39 * copy + u, 39 * copy + v)
                 for copy in range(2) for u, v in local_edges]
    matching = [(p, 39 + p) for p in local_ports]
    raw_edges.extend(matching)
    edges = sorted(tuple(sorted(edge)) for edge in raw_edges)
    assert len(edges) == len(set(edges)) == 117
    assert all(0 <= u < v < 78 for u, v in edges)

    adjacency = [[] for _ in range(78)]
    for u, v in edges:
        adjacency[u].append(v)
        adjacency[v].append(u)
    adjacency = [sorted(neighbors) for neighbors in adjacency]
    assert all(len(neighbors) == 3 for neighbors in adjacency)

    vertices = []
    colors = []
    for vertex in range(78):
        copy, local = divmod(vertex, 39)
        core, offset = divmod(local, 13)
        if offset < 4:
            kind = "original"
            label = f"a[{copy},{core},{offset}]"
        elif offset < 10:
            kind = "subdivision"
            u, v = K4_EDGES[offset - 4]
            label = f"b[{copy},{core},{u}{v}]"
        elif offset == 10:
            kind = "cross_port"
            label = f"p[{copy},{core}]"
        else:
            kind = "opposite_port"
            label = f"q[{copy},{core},{offset - 10}]"
        color = copy ^ int(4 <= offset < 10)
        colors.append(color)
        vertices.append({"id": vertex, "copy": copy, "core": core,
                         "kind": kind, "label": label, "bipartition": color})
    assert all(colors[u] != colors[v] for u, v in edges)
    assert [colors.count(0), colors.count(1)] == [39, 39]

    seen = {0}
    queue = deque([0])
    while queue:
        u = queue.popleft()
        for v in adjacency[u]:
            if v not in seen:
                seen.add(v)
                queue.append(v)
    assert len(seen) == 78

    computed_girth = girth(adjacency)
    assert computed_girth == 6
    six_cycle = [0, 4, 1, 7, 2, 5]
    assert len(set(six_cycle)) == 6
    assert all(six_cycle[(i + 1) % 6] in adjacency[six_cycle[i]] for i in range(6))

    return {
        "name": "two-fragment 78-vertex witness",
        "construction": "Two F3 copies; match all nine corresponding ports; reverse the second bipartition.",
        "statistics": {
            "order": 78, "edges": 117, "regular_degree": 3,
            "simple": True, "connected": True, "bipartite": True,
            "bipartition_sizes": [39, 39], "girth": computed_girth,
            "fragment_count": 2, "internal_edges_per_fragment": 54,
            "external_matching_edges": 9,
        },
        "validation_scope": "Basic structure and girth only; no exponential game or cut census.",
        "analytic_claims_in_companion_note": {
            "cyclic_edge_connectivity": 4,
            "indicated_domination_lower_bound": 40,
            "excess_above_half_order_at_least": 1,
            "exact_game_value_claimed": False,
            "global_minimality_claimed": False,
        },
        "vertices": vertices,
        "edges": [list(edge) for edge in edges],
        "adjacency": adjacency,
        "port_ids_by_copy": [local_ports, [39 + p for p in local_ports]],
        "external_matching": [list(edge) for edge in matching],
        "six_cycle_witness": six_cycle,
    }


if __name__ == "__main__":
    print(json.dumps(build(), indent=2, sort_keys=True))
