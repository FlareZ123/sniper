#!/usr/bin/env python3
"""Exact rational regressions of the simplicial/split obstruction.
Requires NetworkX only for the graph atlas; no floating-point arithmetic.
Run from sims/ beside q1_twin_gadget82.py.
"""
from fractions import Fraction as Q
from itertools import combinations
import random
import networkx as nx
from q1_twin_gadget82 import edge_marginals


def simplicial(G, b):
    return all(G.has_edge(i, j) for i, j in combinations(G[b], 2))


def check(G, split=False):
    n, m = G.number_of_nodes(), G.number_of_edges()
    if n < 3 or not nx.is_connected(G) or min(dict(G.degree()).values()) < 2:
        return None
    if all(d == 2 for _, d in G.degree()):
        if split:
            assert n == 3
        return True
    if any(G.degree(u) == G.degree(v) == 2 for u, v in G.edges()):
        return False
    G = nx.convert_node_labels_to_integers(G)
    adj = [set(G[i]) for i in range(n)]
    p = edge_marginals(adj)
    uniform = all(x == Q(1, len(adj[u]))+Q(1, len(adj[v]))-Q(1,m)
                  for (u,v),x in p.items())
    if not uniform:
        return False
    if split:
        assert 2*m == n*(n-1)
    for b in G:
        if not simplicial(G, b):
            continue
        s = G.degree(b)
        assert s >= 3
        D, = set(G.degree(i) for i in G[b])
        assert 2*m*(s-2) == D*D*(s-1)-2*D
        if 2*m != n*(n-1):
            assert D > s and D*(D+1) < 2*m <= 2*D*(D-1)
            assert all(not simplicial(G, i) for i in G[b])
    return True


def main():
    tested = positive = 0
    for G in nx.graph_atlas_g():
        if not any(simplicial(G,b) and G.degree(b)>=2 for b in G):
            continue
        res = check(G)
        if res is not None:
            tested += 1
            positive += res
    print('atlas eligible graphs with simplicial vertex:', tested,
          'locally uniform:', positive)
    rng = random.Random(8202)
    tested = positive = 0
    for v in range(2,7):
        for b in range(1,5):
            for _ in range(20):
                G = nx.complete_graph(v)
                G.add_nodes_from(range(v,v+b))
                for i in range(v,v+b):
                    for j in rng.sample(range(v),rng.randint(2,v)):
                        G.add_edge(i,j)
                res = check(G, split=True)
                assert res is not None
                tested += 1
                positive += res
    print('seeded split graphs:', tested, 'locally uniform:', positive)
    print('PASS: all-order proof is separate from this finite regression')

if __name__ == '__main__':
    main()
