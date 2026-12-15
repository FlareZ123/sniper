#!/usr/bin/env python3
"""Independent graph-atlas check of connected-core counts through order seven."""
import networkx as nx

expected = {1: 1, 2: 1, 3: 2, 4: 6, 5: 21, 6: 112, 7: 853}
counts = {n: 0 for n in expected}
for graph in nx.graph_atlas_g():
    n = graph.number_of_nodes()
    if n in counts and n > 0 and nx.is_connected(graph):
        counts[n] += 1
assert counts == expected, (counts, expected)
print("PASS: NetworkX graph atlas connected counts", counts, flush=True)
