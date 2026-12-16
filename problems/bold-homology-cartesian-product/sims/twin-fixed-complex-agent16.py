#!/usr/bin/env python3
"""Finite diagnostics for the twin quotient and distance-hereditary lemmas.
Requires NetworkX's graph atlas. The proofs do not depend on these tests.
"""
import networkx as nx
from itertools import combinations


def neighbors(G):
    n = len(G)
    return [sum(1 << v for v in G[u]) for u in range(n)]


def cd(mask, adj):
    if not mask:
        return False
    n = len(adj)
    reached = mask & -mask
    todo = reached
    closed = reached
    while todo:
        v = (todo & -todo).bit_length() - 1
        todo ^= 1 << v
        closed |= adj[v]
        new = adj[v] & mask & ~reached
        reached |= new
        todo |= new
    return reached == mask and closed == (1 << n) - 1


def twins(H, x, y):
    return set(H[x]) - {y} == set(H[y]) - {x}


def product_adj(G, H):
    n, m = len(G), len(H)
    out = []
    for g in range(n):
        for h in range(m):
            out.append(sum(1 << (u*m+h) for u in G[g]) |
                       sum(1 << (g*m+v) for v in H[h]))
    return out


def twin_diagnostic(G, H, x, y):
    keep = [h for h in H if h != y]
    ren = {h:i for i,h in enumerate(keep)}
    Q = nx.relabel_nodes(H.subgraph(keep), ren)
    n, m, l = len(G), len(H), len(Q)
    q = ren[x]
    adj, qadj = product_adj(G,H), product_adj(G,Q)
    exceptional = not H.has_edge(x,y) and Q.degree(q) == l-1
    full_layer = sum(1 << (g*l+q) for g in range(n))
    lifts = [(1 << (g*m+h)) | ((1 << (g*m+y)) if h == x else 0)
             for g in range(n) for h in keep]
    checked = 0
    for s in range(1 << (n*l)):
        lift = 0
        z = s
        while z:
            j = (z & -z).bit_length()-1
            lift |= lifts[j]
            z ^= 1 << j
        expect = cd(s, qadj) and not (exceptional and s == full_layer)
        assert cd(lift, adj) == expect, (G.edges(),H.edges(),x,y,s)
        checked += 1
    if exceptional and l >= 3:
        h = next(v for v in Q if v != q)
        w = 1 << h # G-coordinate zero
        for t in range(1 << n):
            if t == (1 << n) - 1:
                continue
            a = sum(1 << (g*l+q) for g in range(n) if t >> g & 1)
            assert not cd(a | w, qadj)
    return checked, exceptional


def rank_f2(columns):
    basis = {}
    for col in columns:
        while col:
            pivot = col.bit_length()-1
            if pivot in basis:
                col ^= basis[pivot]
            else:
                basis[pivot] = col
                break
    return len(basis)


def bold_betti(G):
    n, adj = len(G), neighbors(G)
    levels = [[s for s in range(1 << n) if s.bit_count() == k and not cd(s,adj)]
              for k in range(n+1)]
    ranks = [0]*(n+2)
    for k in range(1,n+1):
        rows = {s:i for i,s in enumerate(levels[k-1])}
        cols = []
        for s in levels[k]:
            cols.append(sum(1 << rows[s ^ (1 << v)] for v in range(n) if s >> v & 1))
        ranks[k] = rank_f2(cols)
    return [len(levels[k])-ranks[k]-ranks[k+1] for k in range(n+1)]


def distance_hereditary(H):
    # Definition: connected induced subgraphs preserve all pairwise distances.
    dist = dict(nx.all_pairs_shortest_path_length(H))
    verts = list(H)
    for k in range(2,len(H)+1):
        for vs in combinations(verts,k):
            Q = H.subgraph(vs)
            if nx.is_connected(Q):
                for u, ds in nx.all_pairs_shortest_path_length(Q):
                    if any(d != dist[u][v] for v,d in ds.items()):
                        return False
    return True


def main():
    atlas = [g for g in nx.graph_atlas_g() if len(g) and nx.is_connected(g)]
    count = cases = exc = 0
    for G in atlas:
        if not 2 <= len(G) <= 3:
            continue
        for H in atlas:
            if not 3 <= len(H) <= 5:
                continue
            for x,y in combinations(H,2):
                if twins(H,x,y):
                    c,e = twin_diagnostic(G,H,x,y)
                    count += c
                    cases += 1
                    exc += e
    dh = nonzero = 0
    for H in atlas:
        if not distance_hereditary(H):
            continue
        dh += 1
        b = bold_betti(H)
        if H.number_of_edges() == len(H)*(len(H)-1)//2:
            assert b[0] == 1 and sum(b) == 1
        else:
            k = sum(len(c) >= 2 for c in nx.connected_components(nx.complement(H)))
            assert b[1] == k-1 and sum(b) == k-1, (H.edges(),b,k)
        nonzero += bool(sum(b))
    print('twin cases',cases,'exceptional',exc,'invariant masks',count)
    print('distance-hereditary atlas graphs',dh,'nonzero bold',nonzero)


if __name__ == '__main__':
    main()
