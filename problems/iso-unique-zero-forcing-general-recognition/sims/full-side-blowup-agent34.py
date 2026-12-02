#!/usr/bin/env python3
"""Independent finite checks for the full-side-saturated bipartite blowup theorem."""
from itertools import combinations, combinations_with_replacement
import networkx as nx


def peel(W, neighborhoods):
    W = set(W)
    while W:
        hit = next((W & s for s in neighborhoods if len(W & s) == 1), None)
        if hit is None:
            return False
        W -= hit
    return True


def max_bases(side, neighborhoods):
    for k in range(len(side), -1, -1):
        bs = [frozenset(s) for s in combinations(side, k) if peel(s, neighborhoods)]
        if bs:
            return bs


def exchange_connected(bases):
    h = nx.Graph()
    h.add_nodes_from(bases)
    h.add_edges_from((x, y) for x, y in combinations(bases, 2) if len(x ^ y) == 2)
    return nx.is_connected(h)


def closure(g, blue):
    blue = set(blue)
    while True:
        white = [set(g[v])-blue for v in blue]
        v = next((next(iter(s)) for s in white if len(s) == 1), None)
        if v is None:
            return blue
        blue.add(v)


def construct(A, B):
    g = nx.Graph()
    L = [('r', i) for i in range(4)]
    C = [('c', i) for i in range(5)]
    a, b, c, d, e = C
    g.add_nodes_from(L+C)
    for x, I in zip(C, [(0,1,2), (0,1,3), (1,2,3), (2,), (3,)]):
        g.add_edges_from((L[i], x) for i in I)
    for s, H in enumerate((A, B)):
        for v in H:
            row, col = ('V', s, v), ('v', s, v)
            L.append(row); C.append(col)
            g.add_edges_from([(row, col), (('r', s+2), col)])
        for u,v in H.edges():
            row,col = ('E', s, u, v), ('e', s, u, v)
            L.append(row); C.append(col)
            g.add_edges_from([(row,col), (('V',s,u),col), (('V',s,v),col), (('r',s+2),col)])
    return g, L, C, a, b


def blow(g, t):
    h = nx.Graph()
    h.add_nodes_from((v, i) for v in g for i in range(t))
    h.add_edges_from(((u,i),(v,j)) for u,v in g.edges() for i in range(t) for j in range(t))
    return h


def check_gadget(A,B):
    g, L, C, a, b = construct(A,B)
    assert nx.is_connected(g) and nx.is_bipartite(g) and len(C)==len(L)+1
    assert len({frozenset(g[v]) for v in g})==len(g)
    for x in C:
        W = set(C)-{x}
        p = peel(W,[set(g[v]) for v in L])
        q = peel(L,[set(g[v]) for v in W])
        assert p==q==(x in (a,b))
    h = blow(g,2)
    for x in (a,b):
        S=set(h)-{(v,0) for v in set(g)-{x}}
        assert len(closure(h,S))==len(h)
        nx.set_node_attributes(g,{v:int(v==x) for v in g},'mark')
        if x==a: ga=g.copy()
    assert nx.is_isomorphic(ga,g,node_match=lambda x,y:x['mark']==y['mark'])==nx.is_isomorphic(A,B)


def check_matrix(n,m,rows):
    L=list(range(n));C=list(range(m))
    Cneigh=[{i for i in L if rows[i]>>j&1} for j in C]
    Lneigh=[{j for j in C if r>>j&1} for r in rows]
    Lb=max_bases(L,Cneigh);Cb=max_bases(C,Lneigh)
    assert len(Lb[0])==len(Cb[0])
    if len(Lb[0])==n:
        assert exchange_connected(Cb)
        return 1
    return 0

if __name__=='__main__':
    atlas=[g for g in nx.graph_atlas_g() if 2<=len(g)<=4]
    k=0
    for a,b in combinations_with_replacement(atlas,2):
        check_gadget(a,b);k+=1
    print('gadget pairs:',k,flush=True)
    matrices=saturated=0
    for n,m in [(2,3),(3,3),(3,4),(4,4),(4,5)]:
        for rows in combinations_with_replacement(range(1<<m),n):
            saturated+=check_matrix(n,m,rows)
            matrices+=1
    print('matrices:',matrices,'full-side-saturated:',saturated,flush=True)
