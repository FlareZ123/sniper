#!/usr/bin/env python3
"""Independent replay using NetworkX's nonisomorphic-tree generator."""
import networkx as nx
from itertools import combinations

def contains_c6(G):
    for s in G:
        def walk(path):
            if len(path) == 6:
                return G.has_edge(path[-1], s)
            for w in G[path[-1]]:
                if w > s and w not in path and walk(path + [w]):
                    return True
            return False
        if walk([s]):
            return True
    return False

def has_simple_5_path(G, u, v):
    def walk(path):
        if len(path) == 6:
            return path[-1] == v
        for w in G[path[-1]]:
            if w not in path and walk(path + [w]):
                return True
        return False
    return walk([u])

def is_c6_saturated(G):
    if contains_c6(G):
        return False
    return all(
        G.has_edge(u, v) or has_simple_5_path(G, u, v)
        for u, v in combinations(G.nodes, 2)
    )

stats = {c: [0, 0, 0] for c in range(4)}
for tree in nx.nonisomorphic_trees(9):
    tree = nx.convert_node_labels_to_integers(tree)
    chords = [e for e in combinations(range(9), 2) if not tree.has_edge(*e)]
    for c in range(4):
        for extra in combinations(chords, c):
            graph = tree.copy()
            graph.add_edges_from(extra)
            stats[c][0] += 1
            if not contains_c6(graph):
                stats[c][1] += 1
            if is_c6_saturated(graph):
                stats[c][2] += 1

print(stats)
print("totals", [sum(row[i] for row in stats.values()) for i in range(3)])
assert stats == {
    0: [47, 47, 0],
    1: [1316, 1220, 0],
    2: [17766, 12858, 0],
    3: [153972, 63712, 0],
}
