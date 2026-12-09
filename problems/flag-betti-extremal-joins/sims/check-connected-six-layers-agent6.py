#!/usr/bin/env python3
"""Exact F2 boundary-rank regression, not the proof of the upper bounds."""
from itertools import combinations
from math import comb
import networkx as nx


def rank1(h):
    g = nx.complement(h)
    edges = {tuple(sorted(e)): i for i, e in enumerate(g.edges())}
    basis = {}
    for a, b, c in combinations(sorted(g), 3):
        if (a,b) not in edges or (a,c) not in edges or (b,c) not in edges:
            continue
        v = (1 << edges[a,b]) ^ (1 << edges[a,c]) ^ (1 << edges[b,c])
        while v:
            k = v.bit_length()-1
            if k in basis:
                v ^= basis[k]
            else:
                basis[k] = v
                break
    return len(edges)-len(h)+nx.number_connected_components(g)-len(basis)


def degree_two_formula(h, v):
    x, y = sorted(h[v]); u = set(h)-{x,y}
    a, b = u-set(h[x]), u-set(h[y])
    g = nx.complement(h)
    if h.has_edge(x,y):
        return sum(max(0,nx.number_connected_components(g.subgraph(z))-1) for z in (a,b))
    f = nx.Graph(); f.add_nodes_from(a|b)
    f.add_edges_from(g.subgraph(a).edges()); f.add_edges_from(g.subgraph(b).edges())
    return max(0,nx.number_connected_components(f)-1)


def tri_bound(k):
    r = 1
    while comb(r+1,2) <= k:
        r += 1
    return r


def cost(n,p,r):
    return comb(r+1,2)+p*(n-r-1)-comb(p+1,2)


def r2_bound(n,q):
    r = 2
    while cost(n,2,r+1) <= q:
        r += 1
    return r


def witness(n,q,p,r,connected):
    h = nx.Graph(); h.add_nodes_from(range(n))
    u = list(range(r+1)); x = list(range(r+1,r+1+p)); leaves = list(range(r+1+p,n))
    h.add_edges_from(combinations(u,2)); h.add_edges_from(combinations(x,2))
    h.add_edges_from((a,b) for a in x for b in leaves)
    g = q-h.number_of_edges()
    assert g >= int(connected)
    if connected:
        h.add_edge(u[0],leaves[0]); g -= 1
    assert g+2 <= len(leaves) or g == 0
    h.add_edges_from((leaves[0],leaves[j]) for j in range(1,g+1))
    assert h.number_of_edges()==q and nx.is_connected(h)==connected
    assert rank1(h)==p*r, (n,q,p,r,connected)
    return h


def threshold(e):
    # R2 and connected correction independent of n at q=2n+e.
    R = r2_bound(100,200+e)
    T = R-int(cost(100,2,R)==200+e)
    k = T//2+1
    S = max((2*e+5+r*(r+1))//(2*r-4) for r in range(k,T+1))
    return 2*e+2*S+13,R,T


def main():
    atlas_checks=0
    for h in nx.graph_atlas_g():
        if len(h)<3: continue
        if not any(d==2 for _,d in h.degree()): continue
        actual = rank1(h)
        for v,d in h.degree():
            if d==2:
                assert degree_two_formula(h,v)==actual
                atlas_checks+=1
    print('degree-two atlas vertex checks:', atlas_checks)
    checks=0
    table={5:(7,4),4:(13,6),3:(17,6),2:(21,8),1:(25,8),0:(29,8)}
    for d,(n0,C) in table.items():
        for n in range(n0,41):
            q=2*n-d; t=tri_bound(n+1-d)
            R=r2_bound(n,q); T=R-int(cost(n,2,R)==q)
            assert 2*T==C
            witness(n,q,1,t,True); witness(n,q,2,T,True); checks+=2
    print('six-layer connected constructions:',checks)
    checks=0
    for e in range(11):
        N,R,T=threshold(e)
        for n in (N,N+1):
            q=2*n+e; b=tri_bound(n+2+e); t=tri_bound(n+1+e)
            for p,r,c in ((1,b,False),(1,t,True),(2,R,False),(2,T,True)):
                witness(n,q,p,r,c); checks+=1
    print('effective positive-surplus constructions:',checks)
    for e in (0,1,2,4,5,9,10,20,50,100,1000,10000):
        print('surplus, (threshold, R, Rprime):',e,threshold(e))

if __name__=='__main__': main()
