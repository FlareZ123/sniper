#!/usr/bin/env python3
"""Check the all-radius permutation sharpness family; networkx required."""
import networkx as nx
from itertools import combinations
def example(r):
    k=r-2
    pts={"a0":(-16,8),"b0":(8,-16),"x0":(-8,-24),"x1":(-7,-23),
         "y0":(-24,-8),"y1":(-23,-7)}
    for i in range(1,k+1):
        H=16*i; L=0 if i==1 else H-18
        pts[f'a{i}']=(L,H); pts[f'b{i}']=(H,L); pts[f'w{i}']=(H-6,H-6)
    H=16*k if k else 8; c=H-1
    p={**{f'L{x}':v for x,v in pts.items()},
       **{f'R{x}':(2*c-v[0],2*c-v[1]) for x,v in pts.items()},'z':(c,c)}
    assert len({x for x,y in p.values()})==len(p)
    assert len({y for x,y in p.values()})==len(p)
    G=nx.Graph(); G.add_nodes_from(p)
    for a,b in combinations(p,2):
        x,y=p[a];u,v=p[b]
        if (x-u)*(y-v)<0: G.add_edge(a,b)
    for s in 'LR':
        part={s+t for t in ('a0','b0','x0','x1','y0','y1')}
        private={s+t for t in ('x0','x1','y0','y1')}
        assert all(set(G[v])<=part for v in private)
        assert not any(private<=(set(G[v])|{v}) for v in part)
        for i in range(1,k+1):
            assert set(G[s+f'w{i}'])=={s+f'a{i}',s+f'b{i}'}
    D={f'{s}{t}0' for s in 'LR' for t in 'ab'}|{f'{s}a{i}' for s in 'LR' for i in range(1,k+1)}
    assert len(D)==2*r and nx.is_dominating_set(G,D)
    assert nx.eccentricity(G,'z')==r
    return G,p
if __name__=='__main__':
    for r in range(2,20):
        G,p=example(r)
        print(r,len(G),nx.eccentricity(G,'z'))
