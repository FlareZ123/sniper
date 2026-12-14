"""Reproduce a 40-vertex sharp example for Chu--Fujita Problem 5.1.

Uses the 8-vertex J-cell obtained from the Petersen graph by deleting
adjacent vertices 0 and 1, with terminals (a,b,c,d)=(4,2,6,5).
The supplied spanning tree has three leaves; choosing one edge from each
nontrivial component of G-T gives an 18-edge matching whose deletion
leaves a connected graph. This verifies the lower-bound witness only;
optimality (no tree with fewer than three leaves) is supplied by the
published J-cell theorem, not by this script.
"""
import networkx as nx

P = nx.Graph()
P.add_nodes_from(range(10))
for i in range(5):
    P.add_edge(i, (i + 1) % 5)
    P.add_edge(i + 5, ((i + 2) % 5) + 5)
    P.add_edge(i, i + 5)

cell = P.copy()
cell.remove_nodes_from([0, 1])
a, b, c, d = 2, 0, 4, 3

k = 5
G = nx.disjoint_union_all([cell.copy() for _ in range(k)])
for i in range(k):
    j = (i + 1) % k
    G.add_edge(8 * i + b, 8 * j + a)
    G.add_edge(8 * i + c, 8 * j + d)

assert G.number_of_nodes() == 40
assert G.number_of_edges() == 60
assert all(degree == 3 for _, degree in G.degree())
assert nx.node_connectivity(G) == 3

tree_edges = [
    (0, 1), (0, 10), (2, 7), (2, 32), (3, 5), (3, 6), (4, 6), (4, 11),
    (5, 7), (8, 9), (8, 13), (9, 10), (11, 14), (12, 14), (12, 15),
    (13, 15), (16, 17), (16, 26), (17, 18), (18, 23), (19, 21), (19, 22),
    (20, 22), (20, 27), (21, 23), (24, 25), (24, 34), (25, 26), (27, 29),
    (28, 30), (28, 31), (29, 31), (32, 37), (33, 34), (33, 38), (35, 37),
    (36, 38), (36, 39), (37, 39),
]
T = nx.Graph()
T.add_nodes_from(G)
T.add_edges_from(tree_edges)
assert nx.is_tree(T)
leaves = [v for v in T if T.degree(v) == 1]
assert len(leaves) == 3

Q = G.copy()
Q.remove_edges_from(tree_edges)
matching = []
for component in nx.connected_components(Q):
    edges = sorted(tuple(sorted(e)) for e in Q.subgraph(component).edges())
    if edges:
        matching.append(edges[0])

assert len(matching) == 18
ends = [v for e in matching for v in e]
assert len(ends) == len(set(ends))
R = G.copy()
R.remove_edges_from(matching)
assert nx.is_connected(R)
assert len(matching) == (7 * 40 + 8) // 16

print({
    "order": G.number_of_nodes(),
    "edges": G.number_of_edges(),
    "vertex_connectivity": nx.node_connectivity(G),
    "spanning_tree_leaves": leaves,
    "matching_size": len(matching),
    "problem_5_1_threshold": (7 * 40 + 8) // 16,
    "complement_connected": nx.is_connected(R),
    "complement_bridges": len(list(nx.bridges(R))),
    "matching_edges": matching,
})
