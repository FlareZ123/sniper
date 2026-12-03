#!/usr/bin/env python3
"""Independent exact diagnostics for WOWII 302/304. Requires networkx for atlas."""
from functools import lru_cache
from itertools import combinations
import networkx as nx


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


def parameters(G):
    G = nx.convert_node_labels_to_integers(G)
    n = len(G)
    full = (1 << n) - 1
    adj = [sum(1 << j for j in G[i]) for i in range(n)]
    assert nx.is_connected(G) and n >= 3
    even = [sum(d % 2 == 0 for d in nx.single_source_shortest_path_length(G, i).values())
            for i in range(n)]

    @lru_cache(None)
    def clique(U):
        if not U:
            return 0
        i = next(bits(U))
        R = U ^ (1 << i)
        return max(clique(R), 1 + clique(R & adj[i]))

    local = [clique(full ^ ((1 << i) | adj[i])) for i in range(n)]
    k = max(local)
    f = local.count(k)

    @lru_cache(None)
    def cover(U):
        if not U:
            return 0
        i = min(bits(U), key=lambda j: adj[j].bit_count())
        return 1 + min(cover(U & ~adj[j]) for j in bits(adj[i]))

    g = cover(full)
    nonedges = list(nx.non_edges(G))
    q = n - min((adj[i] & adj[j]).bit_count() for i, j in nonedges) if nonedges else None
    return g, min(even), f, k, q, even, local


def equality_type(G, p):
    g, e, f, k, q, _, local = p
    if k < 3:
        return None
    F = {i for i in G if local[i] == k}
    for C in nx.find_cliques(G):
        if len(C) != k:
            continue
        Q = set(C)
        A = {v for v in G if not (set(G[v]) & Q)}
        B = set(G) - Q - A
        if A != F or len(B) != k:
            continue
        if not all(len(set(G[b]) & Q) == 1 for b in B):
            continue
        if len({next(iter(set(G[b]) & Q)) for b in B}) != k:
            continue
        if all(len(set(G[v]) & (A | B)) <= 1 for v in G):
            return 1
        if k == 3 and len(A) == 1:
            a = next(iter(A))
            outside = G.subgraph(A | B)
            if outside.number_of_edges() == 2 and outside.degree(a) == 2 and sorted(dict(outside.degree()).values()) == [0, 1, 1, 2]:
                return 2
    return 0


def main():
    checked = classified = equality = exceptional = 0
    for G in nx.graph_atlas_g():
        if len(G) < 3 or not nx.is_connected(G):
            continue
        G = nx.convert_node_labels_to_integers(G)
        p = parameters(G)
        g, e, f, k, q, _, _ = p
        assert g <= 2 * e - (e >= 2)
        if f == 1 and e >= 3:
            assert g <= 2 * e - 2
        assert 2 * g <= len(G) + f
        if q is not None:
            assert 2 * g <= q + f
        if k >= 3:
            t = equality_type(G, p)
            assert (2 * g == len(G) + f) == (t != 0)
            if t:
                assert q == len(G)
            classified += 1
            equality += bool(t)
            exceptional += t == 2
        checked += 1
    print('atlas connected', checked, 'classified k>=3', classified, 'equalities', equality, 'exceptional', exceptional)
    models = 0
    for k in range(3, 9):
        for a in range(1, k + 1):
            for p in range((k - a) // 2 + 1):
                G = nx.complete_graph(k)
                G.add_nodes_from(range(k, 2*k+a))
                G.add_edges_from((i, k+i) for i in range(k))
                G.add_edges_from((k+i, 2*k+i) for i in range(a))
                G.add_edges_from((k+a+2*j, k+a+2*j+1) for j in range(p))
                par = parameters(G)
                assert par[:5] == (k+a, par[1], a, k, len(G))
                assert par[1] >= k and equality_type(G, par) == 1
                models += 1
    G = nx.complete_graph(3)
    G.add_nodes_from(range(3, 7))
    G.add_edges_from([(0,3),(1,4),(2,5),(3,6),(4,6)])
    par = parameters(G)
    assert par[:5] == (4,3,1,3,7) and equality_type(G, par) == 2
    print('ordinary models', models, 'exceptional', par[:5])
    for t in (2,3,4):
        G = nx.Graph()
        G.add_nodes_from(range(5*t+3))
        Q = [1] + [3+5*i+j for i in range(t) for j in (3,4)]
        G.add_edges_from(combinations(Q, 2))
        G.add_edge(1,2)
        for i in range(t):
            a = 3+5*i
            G.add_edges_from([(0,a),(1,a),(a,a+1),(a+1,a+2),(a+1,a+3),(a+2,a+4)])
        par = parameters(G)
        assert par[:4] == (2*t+1,t+2,1,2*t+1)
        assert par[5] == [t+2,2*t+2,3*t+1] + [3*t+2,2*t+2,2*t+2,3*t+1,3*t+1]*t
    print('original 302 family exact checks PASS')


if __name__ == '__main__':
    main()
