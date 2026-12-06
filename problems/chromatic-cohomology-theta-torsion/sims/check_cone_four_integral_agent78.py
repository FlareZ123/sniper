#!/usr/bin/env python3
"""Exact integral diagnostics for A4 cone isogeny and degree-six scaling.
Imports the original-monomial checker, disables its 2-local row normalization
and odd-factor extraction. No translated A4 relations used in these checks.
"""
import argparse
import itertools as it
import math
from collections import Counter, defaultdict
import networkx as nx
import check_cone_four_odd_agent78 as c

# Exact full integer SNF; no division by 2 is permitted in row elimination.
c.normalize = lambda row: row
c.odd = lambda factors: factors


def p_exp(factors, p):
    out = []
    for d, n in factors.items():
        k = 0
        while d % p == 0:
            k += 1
            d //= p
        if k:
            out.extend([k] * n)
    return sorted(out, reverse=True)


def compare_2(a, b):
    aa, bb = p_exp(a, 2), p_exp(b, 2)
    for x, y in it.zip_longest(aa, bb, fillvalue=0):
        assert abs(x-y) <= 4, (a, b, x, y)


def m_ranks(G):
    out = Counter()
    for size in range(len(G)+1):
        for s in it.combinations(G, size):
            cc = nx.number_connected_components(G.subgraph(s))
            for k in range(cc+1):
                out[size+k] += math.comb(cc, k)
    return out


def compare(G, degree_only=False):
    G = nx.convert_node_labels_to_integers(G)
    rb, rr = c.cone_four(G)
    tb, tr = c.cubic_quotient(G)
    bip = nx.is_bipartite(G)
    mr = m_ranks(G) if bip else {}
    count = 0
    for d in ([6] if degree_only else sorted(rb)):
        rank, actual = c.smith_profile(rb[d], rr[d])
        rank3, torsion3 = c.smith_profile(tb[d-3], tr[d-3])
        compare_2(actual, torsion3)
        if bip:
            assert rank-rank3 == sum(mr[d-h] for h in range(3)), (G.edges(), d, rank, rank3)
            if d == 6:
                expected = Counter({4*k:v for k,v in torsion3.items()})
                n = mr[d-3]-rank3-sum(torsion3.values())
                assert n >= 0
                if n:
                    expected[4] = n
                assert actual == expected, (G.edges(), d, actual, expected)
        count += 1
    return count


def moore_triangles(m):
    # Mapping cone of the degree-m simplicial map C_(3m) -> C_3.
    # Vertices b0,b1,b2=0,1,2; a_i=3+i; cap center=3+3m.
    ts=[]
    for i in range(3*m):
        a, b = 3+i, 3+(i+1)%(3*m)
        u, v = i%3, (i+1)%3
        ts.extend([(a,b,v),(a,u,v),(3+3*m,a,b)])
    return 3*m+4, ts


def incidence_graph(N, faces):
    G=nx.Graph()
    G.add_nodes_from(range(N+len(faces)))
    for i, face in enumerate(faces):
        G.add_edges_from((v,N+i) for v in face)
    return G


def square_smith(G, N):
    # Oriented edges point from the vertex part to the face part. Every
    # 4-cycle is a pair of left vertices with two common right neighbors.
    edges=sorted((u,v) for u in range(N) for v in G[u])
    rows=[]
    for u,v in it.combinations(range(N),2):
        for f,g in it.combinations(sorted(set(G[u])&set(G[v])),2):
            rows.append({(u,f):1,(v,f):-1,(v,g):1,(u,g):-1})
    return c.smith_profile(edges,rows)


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--atlas-max',type=int,default=5)
    p.add_argument('--degree-six-extra',action='store_true')
    args=p.parse_args()
    graphs=grades=bip=0
    for G in nx.graph_atlas_g():
        if len(G)>args.atlas_max:
            continue
        grades += compare(G)
        graphs += 1
        bip += nx.is_bipartite(G)
    print('full integer atlas PASS',graphs,'graphs',grades,'grades',bip,'bipartite',flush=True)
    if args.degree_six_extra:
        extras=[nx.cycle_graph(6),nx.complete_bipartite_graph(3,3),nx.complete_bipartite_graph(2,4),nx.path_graph(6)]
        for g in extras:
            compare(g,True)
            print('extra degree-six PASS',len(g),len(g.edges()),flush=True)
    for m in [2,3,4,5,8,9,16,25]:
        n,ts=moore_triangles(m)
        g=incidence_graph(n,ts)
        _,tor=square_smith(g,n)
        assert tor==Counter({m:1}), (m,tor)
        print('bipartite realization PASS',m,'vertices',len(g),'edges',len(g.edges()),flush=True)
