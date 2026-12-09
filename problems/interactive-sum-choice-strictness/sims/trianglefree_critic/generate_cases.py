"""Generate every finite component/extension obligation, with exact isomorphism."""
from collections import defaultdict, Counter
from itertools import combinations
from graphs import (graph, add_vertex, unique_add, flat, theta, core_vertices,
                    encode, vertices)


def is_bipartite(adjacency):
    colors = [-1] * len(adjacency)
    for root in range(len(adjacency)):
        if colors[root] >= 0:
            continue
        colors[root] = 0
        queue = [root]
        for u in queue:
            for v in vertices(adjacency[u]):
                if colors[v] < 0:
                    colors[v] = 1 - colors[u]
                    queue.append(v)
                elif colors[v] == colors[u]:
                    return False
    return True


def validate(adjacency):
    """The block bounds require finite simple triangle-free subcubic graphs."""
    n = len(adjacency)
    assert 1 <= n <= 14
    for u, mask in enumerate(adjacency):
        assert not (mask >> u & 1)
        assert mask < 1 << n and mask.bit_count() <= 3
        for v in vertices(mask):
            assert adjacency[v] >> u & 1
            assert not (mask & adjacency[v]), "triangle detected"


def components():
    """Theta cores (2,2,2k), all required attachments, and pure cores to13."""
    by_order = defaultdict(lambda: defaultdict(list))
    for k in range(1, 6):
        unique_add(by_order[2 * k + 3], theta(k))
    for n in range(5, 10):
        for adjacency in flat(by_order[n]):
            for vertex in range(n):
                if adjacency[vertex].bit_count() < 3:
                    unique_add(by_order[n + 1], add_vertex(adjacency, [vertex]))
    result = []
    for n in sorted(by_order):
        for adjacency in flat(by_order[n]):
            pure = core_vertices(adjacency) == (1 << n) - 1
            if n not in (5, 6, 7, 8, 10) and not pure:
                continue
            elementary_bound = 9 if n == 5 else 3 * n // 2 + (3 if pure else 2)
            if elementary_bound > 5 * n // 3:
                validate(adjacency)
                result.append(adjacency)
    assert len(result) == 52
    return result


def extensions(adjacency, family, base_budget, seen):
    """Enumerate all independent neighbor subsets, including both-side sets."""
    h = len(adjacency)
    eligible = [v for v in range(h) if adjacency[v].bit_count() <= 2]
    for k in (1, 2, 3):
        for neighbors in combinations(eligible, k):
            if any(adjacency[u] >> v & 1 for u, v in combinations(neighbors, 2)):
                continue
            extended = add_vertex(adjacency, neighbors)
            validate(extended)
            if unique_add(seen[family, h, k], extended):
                yield ((family, h, k, base_budget + k, *encode(extended)),
                       extended)


def all_cases():
    seen = defaultdict(lambda: defaultdict(list))
    rows = []
    nonbipartite = 0
    strong_cores = []
    for adjacency in components():
        h = len(adjacency)
        rows.append(("H", h, 0, 5 * h // 3 + 1, *encode(adjacency)))
        if h in (9, 11, 13):
            strong_cores.append(("P", h, 0, 5 * h // 3, *encode(adjacency)))
        for row, extended in extensions(adjacency, "T", 5 * h // 3 + 1, seen):
            rows.append(row)
            nonbipartite += not is_bipartite(extended)

    c4_edges = [(i, (i + 1) % 4) for i in range(4)]
    for row, extended in extensions(graph(4, c4_edges), "C4", 7, seen):
        rows.append(row)
        nonbipartite += not is_bipartite(extended)

    # All even-unicyclic subcubic order6 types, including attached C4 cases.
    unicyclic = [
        graph(6, [(i, (i + 1) % 6) for i in range(6)]),
        graph(6, c4_edges + [(0, 4), (4, 5)]),
        graph(6, c4_edges + [(0, 4), (1, 5)]),
        graph(6, c4_edges + [(0, 4), (2, 5)]),
    ]
    for adjacency in unicyclic:
        for row, extended in extensions(adjacency, "U6", 10, seen):
            rows.append(row)
            nonbipartite += not is_bipartite(extended)

    counts = dict(Counter(row[0] for row in rows))
    assert counts == {"H": 52, "T": 706, "C4": 2, "U6": 18}, counts
    assert len(rows) == 778 and len(strong_cores) == 3
    assert nonbipartite == 332
    return rows, strong_cores, counts


if __name__ == "__main__":
    for case in all_cases()[0]:
        print(*case)
