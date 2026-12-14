"""Exact local rectangle certificate; no full-saturation claim.

Stdlib only. The recorded output in rectangle_certificate36.json comes from
the already completed run of this graph/path enumeration during the session.
"""

import json
from itertools import combinations


def certificate():
    far = [f"f{i}{j}" for i in range(2) for j in range(2)]
    b_vertices = [f"b{h}{i}" for h in "hy" for i in range(2)]
    marks = [f"{h}{i}" for h in "hy" for i in range(2)]
    edges = []
    for i in range(2):
        for j in range(2):
            edges.extend([(f"f{i}{j}", f"bh{i}"),
                          (f"f{i}{j}", f"by{j}")])
    for hue in "hy":
        for i in range(2):
            edges.append((f"b{hue}{i}", f"{hue}{i}"))
    edges.extend([("h0", "h1"), ("y0", "y1")])
    peripheral = far + b_vertices + marks
    adjacency = {v: set() for v in peripheral + ["x", "y"]}
    hub_edges = [("x", "h0"), ("x", "h1"),
                 ("y", "y0"), ("y", "y1"), ("x", "y")]
    for a, b in edges + hub_edges:
        adjacency[a].add(b)
        adjacency[b].add(a)

    def paths(a, b, length, allowed):
        found = []

        def extend(path):
            if len(path) == length + 1:
                if path[-1] == b:
                    found.append(path)
                return
            for vertex in adjacency[path[-1]]:
                if vertex in allowed and vertex not in path:
                    extend(path + [vertex])

        extend([a])
        return found

    oriented_six_cycles = []
    for start in adjacency:
        def extend_cycle(path):
            if len(path) == 6:
                if start in adjacency[path[-1]]:
                    oriented_six_cycles.append(tuple(path))
                return
            for vertex in adjacency[path[-1]]:
                if vertex not in path:
                    extend_cycle(path + [vertex])

        extend_cycle([start])

    return {
        "vertices_with_hubs": len(adjacency),
        "edges_with_hubs": sum(map(len, adjacency.values())) // 2,
        "six_cycles": len(oriented_six_cycles) // 12,
        "forbidden_same_hue_four_paths": sum(
            len(paths(a, b, 4, set(peripheral)))
            for a, b in [("h0", "h1"), ("y0", "y1")]
        ),
        "far_pairs_with_five_path": sum(
            bool(paths(a, b, 5, set(peripheral)))
            for a, b in combinations(far, 2)
        ),
    }


if __name__ == "__main__":
    print(json.dumps(certificate(), indent=2, sort_keys=True))
