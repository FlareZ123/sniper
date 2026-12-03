"""Seeded constructive diagnostic, not a proof. Python 3.13.5, networkx 3.6.1."""
import itertools
import random
from collections import Counter
import networkx as nx


def test_case(k, d, seed):
    rng = random.Random(seed)
    n = k + rng.randrange(1, d * k + 1)
    G = nx.Graph()
    G.add_nodes_from(range(n))
    slots = list(range(k)) * d
    rng.shuffle(slots)
    assigned = {}
    for v, s in zip(range(k, n), slots):
        G.add_edge(s, v)
        assigned[v] = s
    edges = list(itertools.combinations(range(k, n), 2))
    edges += list(itertools.product(range(k), range(k, n)))
    rng.shuffle(edges)
    for u, v in edges:
        if G.degree(u) < d and G.degree(v) < d and rng.random() < 0.45:
            G.add_edge(u, v)
    if not nx.is_connected(G):
        return None

    F = G.copy()
    for s in range(k):
        for _ in range(d - sum(x == s for x in assigned.values())):
            v = len(F)
            F.add_edge(s, v)
            assigned[v] = s
    J = F.copy()
    comps = list(nx.connected_components(F.subgraph(range(k, len(F)))))
    w = [(len(C) + d - 1) // d for C in comps]
    for C in comps:
        J.add_edges_from(itertools.combinations(C, 2))
        j = len(J)
        J.add_node(j)
        J.add_edges_from((j, v) for v in C)
    D = sum(w) - len(comps)
    # Large weight prioritizes covering all original vertices of F;
    # then maximizes cardinality among these matchings.
    for u, v in J.edges():
        J[u][v]["weight"] = (
            (int(u < len(F)) + int(v < len(F))) * (len(J) + 1) + 1
        )
    M = nx.max_weight_matching(J, weight="weight")
    covered = {v for edge in M for v in edge}
    assert set(F) <= covered
    Q = len(covered - set(F))
    assert Q >= k - 1 - D

    R = set()
    for u, v in M:
        if u < k or v < k:
            if u < len(F) and v < len(F):
                R.add((u, v))
    used = {v for e in R for v in e}
    for C in comps:
        for u, v in F.subgraph(C - used).edges:
            if u not in used and v not in used:
                R.add((u, v))
                used.update([u, v])
    R = {e for e in R if all(v < n for v in e)}
    used = {v for e in R for v in e}
    for u, v in G.edges:
        if u not in used and v not in used:
            R.add((u, v))
            used.update([u, v])
    assert len(used) == 2 * len(R)
    assert all(G.has_edge(u, v) for u, v in R)
    assert all(u in used or v in used for u, v in G.edges)
    assert len(R) <= (d * k + D + 1) // 2
    return D, len(J), len(R)


if __name__ == "__main__":
    stats = Counter()
    for d in range(2, 7):
        for k in range(2, 9):
            for seed in range(100):
                res = test_case(k, d, seed + 1000 * k + 10000 * d)
                if res:
                    stats["connected"] += 1
                    stats["zero_defect"] += res[0] == 0
                    stats["positive_defect"] += res[0] > 0
    print(stats)
