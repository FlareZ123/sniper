#!/usr/bin/env python3
"""Prepare edge-list inputs for the exact order-eight and order-nine checkers."""
from pathlib import Path
import networkx as nx

seeds = []
for line in Path("connected8.g6").read_text().splitlines():
    g6 = line.strip()
    if not g6:
        continue
    G = nx.from_graph6_bytes(g6.encode("ascii"))
    assert len(G) == 8 and nx.is_connected(G)
    E = sorted((u, v) for u, v in G.edges)
    seeds.append((g6, E, G))
assert len(seeds) == 11117

bad = []
elementary = mod4good = 0
for g6, E, G in seeds:
    H = nx.Graph()
    H.add_nodes_from(range(8))
    d = dict(G.degree())
    H.add_edges_from((u, v) for u, v in E if d[u] % 2 == d[v] % 2)
    if not nx.is_bipartite(H):
        continue
    c = nx.bipartite.color(H)
    comps = list(nx.connected_components(H))
    if sum(c.values()) % 2:
        odd = next((C for C in comps if len(C) % 2), None)
        if odd is None:
            continue
        for v in odd:
            c[v] ^= 1
    p = [c[v] ^ (d[v] // 2 % 2) for v in range(8)]
    elementary += 1
    if sum(p) % 2:
        bad.append((g6, E))
    else:
        mod4good += 1

with open("connected8_edges.txt", "w") as f:
    for g6, E, G in seeds:
        f.write(g6 + " " + str(len(E)) + " " + " ".join(f"{u}-{v}" for u, v in E) + "\n")
with open("parity_bad8.txt", "w") as f:
    f.write(str(len(bad)) + "\n")
    for g6, E in bad:
        f.write("8 " + str(len(E)) + "\n")
        for u, v in E:
            f.write(f"{u} {v}\n")
with open("parity_bad8.g6", "w") as f:
    for g6, E in bad:
        f.write(g6 + "\n")

print(f"order8_representatives={len(seeds)} elementary={elementary} "
      f"mod4_good={mod4good} parity_bad={len(bad)}")
