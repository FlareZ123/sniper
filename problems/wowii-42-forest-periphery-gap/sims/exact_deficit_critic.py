"""Supplementary exact atlas regression; requires networkx (graph_atlas_g)."""
from collections import Counter
from itertools import combinations
import networkx as nx

def main():
    counts = Counter()
    for G in nx.graph_atlas_g():
        n = len(G)
        if n < 2 or not nx.is_connected(G):
            continue
        dist = dict(nx.all_pairs_shortest_path_length(G))
        D = max(max(row.values()) for row in dist.values())
        B = [v for v in G if max(dist[v].values()) == D]
        M = sum(sum(dist[v].values()) for v in B)
        den = len(B)*(n-1)
        f = next(k for k in range(n, 0, -1)
                 if any(nx.is_forest(G.subgraph(S))
                        for S in combinations(G, k)))
        assert (2*M+den-1)//den-f <= max(0,D-3)
        if D >= 3 and f == D+1:
            assert M <= (D-1)*den
        if D >= 3 and f == D+2:
            assert 2*M <= (2*D-1)*den
        if D == 2 and f == 3:
            assert 2*M <= 3*den
        counts[D] += 1
    assert dict(counts) == {1:6,2:451,3:436,4:91,5:10,6:1}
    print("PASS:", sum(counts.values()), sorted(counts.items()))

if __name__ == "__main__":
    main()
