#!/usr/bin/env python3
"""Independent exact enumeration of a 10-vertex planar counterexample."""
from itertools import combinations
import networkx as nx

E = [(0,1),(0,2),(0,7),(0,8),(0,9),(1,2),(1,8),(2,3),(2,5),(2,7),(2,8),
     (3,4),(3,5),(3,8),(4,5),(4,8),(4,9),(5,6),(5,7),(5,9),(6,7),(6,9),(7,9),(8,9)]
V = set(range(10))
G = nx.Graph()
G.add_nodes_from(V)
G.add_edges_from(E)
assert len(G.edges) == 24 and nx.is_connected(G) and nx.check_planarity(G)[0]
assert all(set(G[v]) & {8,9} for v in V)
assert not any(all(u in G[v] for v in V) for u in V)
rows = []
for q in range(6):
    maxima = []
    feasible = 0
    for S in combinations(range(10),q):
        H = G.subgraph(V - set(S))
        mx = max(map(len,nx.connected_components(H)))
        maxima.append(mx)
        feasible += mx <= (11-q)//2
        if q <= 4:
            assert any(len(nx.single_source_shortest_path_length(H,a,cutoff=2)) > (11-q)//2 for a in H)
    rows.append((q,len(maxima),min(maxima),feasible))
assert rows == [(0,1,10,0),(1,10,9,0),(2,45,8,0),(3,120,6,0),(4,210,4,0),(5,252,2,16)]
assert sorted(map(len,nx.connected_components(G.subgraph(V-{0,1,2,5,9})))) == [2,3]
print('q, number of subsets, minimum largest component, feasible subsets')
for row in rows:
    print(*row)
print('PASS: planar, connected, total domination 2, well-splitting 5')
