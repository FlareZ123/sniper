#!/usr/bin/env python3
"""Exact diagnostics for the all-root projection-budget proof (no search premise)."""
from fractions import Fraction as F
from math import comb
import random
import networkx as nx

L = F(497, 250)


def polynomial_certificate():
    p = [F(0), F(0), 3*L, -2+L/6+3*L*L/4,
         -F(1,6)-3*L/2, F(3,4)]
    best = F(0)
    for i in range(32):
        lo, h = L*i/32, L/32
        c = [sum(p[j]*comb(j,k)*lo**(j-k)*h**k
                 for j in range(k,6)) for k in range(6)]
        b = [sum(c[k]*F(comb(j,k),comb(5,k))
                 for k in range(j+1)) for j in range(6)]
        assert max(b) < 8
        best = max(best, max(b))
    print('Bernstein:', 32*6, 'coefficients, max', best)


def graph_certificate(g):
    v, m = len(g), g.number_of_edges()
    if v < 2 or not nx.is_connected(g):
        return 0
    ns = {u:set(g[u]) for u in g}
    d = dict(g.degree())
    a = max(d.values())
    mu = F(2*m,v)
    t = {u:g.subgraph(ns[u]).number_of_edges() for u in g}
    roots = [(u,) for u in g] + list(g.edges())
    M = 0
    for root in roots:
        R = set(root)
        N = set.union(*(ns[u] for u in R))-R
        N2 = set.union(*(ns[u] for u in N))-R-N if N else set()
        q = sum(len(ns[u]&N) for u in R)-len(N)
        z = g.subgraph(N).number_of_edges()
        cross = sum(len(ns[u]&N2) for u in N)
        X = q+z+cross-len(N2)
        D = sum(d[u] for u in N)
        assert X == D-z-len(N)-len(N2)
        assert X >= q+z and 2*X >= D+q-v+len(R)
        if len(root)==2:
            u,w = root
            C = ns[u]&ns[w]
            assert q==len(C)
            assert z >= t[u]+t[w]-2*q-g.subgraph(C).number_of_edges()
        M = max(M,X)
    assert max(t.values())<=M
    assert sum(d[u]*d[w] for u,w in g.edges())>=m*mu*mu
    rhs = 2*mu*mu-v-2*a+2-3*M
    if rhs>0:
        assert rhs*rhs*mu*mu<=2*M**3
    assert (v+M+F(2*(a-1),3))**3>L**3*m*m
    return len(roots)


if __name__=='__main__':
    polynomial_certificate()
    atlas=[g for g in nx.graph_atlas_g() if len(g)>=2 and nx.is_connected(g)]
    rng=random.Random(582026)
    samples=[]
    for _ in range(300):
        n=rng.randrange(8,50)
        g=nx.gnp_random_graph(n,rng.uniform(.04,.9),seed=rng.randrange(1<<32))
        for c1,c2 in zip(list(nx.connected_components(g)),list(nx.connected_components(g))[1:]):
            g.add_edge(min(c1),min(c2))
        samples.append(g)
    count=sum(graph_certificate(g) for g in atlas+samples)
    print('Graph diagnostics:',len(atlas),'atlas +',len(samples),'random;',count,'root sets PASS')
