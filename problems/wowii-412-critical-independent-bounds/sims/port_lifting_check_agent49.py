#!/usr/bin/env python3
"""Finite diagnostics for the analytic four-vertex port lemma (no proof premise)."""
from itertools import product
import networkx as nx


def measures(g, port=None):
    n = len(g)
    assert set(g) == set(range(n))
    neighborhoods = [sum(1 << j for j in g[i]) for i in range(n)]
    alpha, core, corona, td = -1, 0, 0, n + 1
    relaxed = [n + 1, n + 1]
    for mask in range(1 << n):
        size = mask.bit_count()
        if all(not (mask & (1 << i) and mask & neighborhoods[i]) for i in range(n)):
            if size > alpha:
                alpha, core, corona = size, mask, mask
            elif size == alpha:
                core &= mask
                corona |= mask
        if all(mask & neighborhoods[i] for i in range(n)):
            td = min(td, size)
        if port is not None and all(i == port or mask & neighborhoods[i] for i in range(n)):
            k = (mask >> port) & 1
            relaxed[k] = min(relaxed[k], size)
    C = {i for i in range(n) if core >> i & 1}
    K = {i for i in range(n) if corona >> i & 1}
    W = K - C
    B = set(g) - K - {j for i in W for j in g[i]}
    aux = nx.Graph()
    aux.add_nodes_from(C | B)
    aux.add_edges_from((i, j) for i in C for j in g[i] if j in B)
    m = len(nx.algorithms.bipartite.maximum_matching(aux, top_nodes=C)) // 2
    return alpha, C, K, td, len(B) - m, relaxed


def attach(g, r):
    h = g.copy()
    u = len(g)
    h.add_edges_from([(r, u), (u, u + 1), (u + 1, u + 2), (u + 2, u + 3)])
    return h, u


def base():
    g = nx.Graph()
    for j in range(2):
        a, c, x, y, z = range(1 + 5*j, 6 + 5*j)
        g.add_edges_from([(a,x),(x,y),(y,c),(c,z),(z,a),(0,x),(0,y)])
    return g


def main():
    g = base()
    a, C, K, td, d, _ = measures(g)
    assert (a, C, K, td, d) == (5, {0,1,2,6,7}, {0,1,2,6,7}, 6, 1)
    h, u = attach(g, 0)
    a, C, K, td, d, relaxed = measures(h, u)
    assert (a, C, K, td, d, relaxed) == (7, {0,1,2,6,7,12,14}, {0,1,2,6,7,12,14}, 8, 1, [8,8])
    count = 0
    for g in nx.graph_atlas_g():
        if not len(g) or any(g.degree(i) == 0 for i in g):
            continue
        a, C, K, td, d, _ = measures(g)
        for r in C:
            h, u = attach(g, r)
            b, CC, KK, tt, dd, relaxed = measures(h, u)
            assert (b, CC, KK, tt, dd) == (a+2, C|{u+1,u+3}, K|{u+1,u+3}, td+2, d)
            assert min(relaxed) == td+2
            count += 1
    print(f'PASS: exact 11/15-vertex certificates and {count} atlas graph/core-port lifts')

if __name__ == '__main__':
    main()
