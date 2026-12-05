"""Diagnostic only: four-layer witnesses for the eventual starred depth-two extremum."""
from itertools import combinations, zip_longest

import networkx as nx


def witness(n):
    assert n >= 10
    a, b = (n - 3) // 2, (n - 4) // 2
    A = list(range(2, 2 + a))
    B = list(range(2 + a, 2 + a + b))
    Q = [n - 2, n - 1]
    G = nx.Graph()
    G.add_nodes_from(range(n))
    path = [v for pair in zip_longest(A, B) for v in pair if v is not None]
    G.add_edges_from(zip(path, path[1:]))
    G.add_edges_from((i % 2, v) for i, v in enumerate(A))
    G.add_edges_from((Q[i % 2], v) for i, v in enumerate(B))
    assert nx.is_connected(G) and nx.is_bipartite(G)
    assert G.number_of_edges() == 2 * n - 9
    seen = set()
    for v in G:
        for p in combinations(sorted(G[v]), 2):
            assert p not in seen, (n, p)
            seen.add(p)
    # The three windows are two star forests and a path, respectively.
    for window in [[0, 1] + A, A + B, B + Q]:
        for c in nx.connected_components(G.subgraph(window)):
            H = G.subgraph(c)
            assert nx.is_tree(H)
            high = [v for v in H if H.degree(v) >= 3]
            assert len(high) <= 1
            if high:
                assert nx.eccentricity(H, high[0]) <= 2
    return G


if __name__ == "__main__":
    for n in range(10, 501):
        witness(n)
    print("PASS 491 explicit witnesses, n=10..500")
