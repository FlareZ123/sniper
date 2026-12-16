#!/usr/bin/env python3
"""Explicit 3-arm construction with radius r and well-splitting number 3*r+1.
The manuscript gives a proof for every r. This script checks the graph,
rail paths, planarity, center and cut for specified finite parameters.
Requires Python 3 and NetworkX for the independent planarity check.
"""
from collections import Counter
from itertools import combinations
import sys
import networkx as nx


def construct(r, L=None):
    assert r >= 1
    if L is None:
        L = 8*r+1
    assert L >= 2*r
    G = nx.Graph()
    apex = ('apex',)

    def rad(i, p):
        return ('radial', i % 3, p)

    def v(i, side, p, q):
        assert 0 <= q <= p < r
        return rad(i+side, p) if q == 0 else ('sector', i, side, p, q)

    def port(i, side, q):
        return v(i, side, r-1, q)

    def col(side, q):
        return q if side == 0 else 2*r-1-q

    def arm(i, h, c):
        return ('arm', i, h, c)

    for i in range(3):
        for side in range(2):
            for p in range(r):
                for q in range(p+1):
                    u = v(i, side, p, q)
                    G.add_node(u)
                    for p2,q2 in ((p+1,q),(p,q+1),(p+1,q+1)):
                        if 0 <= q2 <= p2 < r:
                            G.add_edge(u, v(i,side,p2,q2))
        for p in range(r):
            G.add_edge(v(i,0,p,p), v(i,1,p,p))
        for side in range(2):
            for q in range(r):
                G.add_edge(port(i,side,q), arm(i,0,col(side,q)))
        for h in range(L):
            for c in range(2*r):
                u = arm(i,h,c)
                G.add_node(u)
                if h+1 < L:
                    G.add_edge(u, arm(i,h+1,c))
                if c+1 < 2*r:
                    G.add_edge(u, arm(i,h,c+1))
            G.add_edge(apex,arm(i,h,0))
            G.add_edge(apex,arm(i,h,2*r-1))
        G.add_edge(apex,rad(i,r-1))

    # Rails indexed by the common radial path i and its position p.
    rails = {}
    for i in range(3):
        for p in range(r):
            q = r-1-p
            # The side 1 of sector i-1, and side 0 of sector i, meet R_i.
            prev = (i-1)%3
            route = [arm(prev,h,col(1,q)) for h in reversed(range(L))]
            route += [v(prev,1,p+t,t) for t in reversed(range(q+1))]
            route += [v(i,0,p+t,t) for t in range(1,q+1)]
            route += [arm(i,h,col(0,q)) for h in range(L)]
            rails[i,p] = route
    cut = {apex} | {rad(i,p) for i in range(3) for p in range(r)}
    return G, apex, rails, cut


def check(r, L=None):
    L = 8*r+1 if L is None else L
    G, apex, rails, cut = construct(r,L)
    n = 3*r*r+6*r*L+1
    assert len(G) == n
    assert nx.is_connected(G)
    assert nx.check_planarity(G)[0]
    assert max(nx.single_source_shortest_path_length(G,apex).values()) == r
    assert len(rails) == 3*r
    C = Counter(v for path in rails.values() for v in path)
    assert set(C) == set(G)-{apex} and set(C.values()) == {1}
    for (i,p),path in rails.items():
        assert all(G.has_edge(u,v) for u,v in zip(path,path[1:]))
        assert {v[1] for v in path if v[0] == 'arm'} == {(i-1)%3,i}
    assert len(cut) == 3*r+1
    component_sizes = sorted(map(len,nx.connected_components(G.subgraph(set(G)-cut))))
    assert max(component_sizes) <= (n-len(cut)+1)//2
    assert 2*r*(2*L-3*r) > (n+1)//2
    print(f'r={r} L={L} n={n} m={G.number_of_edges()} rails={len(rails)} cut={len(cut)} components={component_sizes}')
    return G

if __name__ == '__main__':
    for r in map(int,sys.argv[1:] or range(1,9)):
        check(r)
