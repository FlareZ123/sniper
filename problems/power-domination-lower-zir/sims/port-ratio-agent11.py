#!/usr/bin/env python3
"""Deterministic replay of the exact 5/4 subcubic port construction."""
from itertools import combinations
from pathlib import Path
from runpy import run_path
import networkx as nx
base=run_path(str(Path(__file__).with_name('pd-strong-support-agent11.py')))
Masks=base['Masks']; gadget=base['gadget']

def build(q,ring):
    assert q>=2 if ring else q>=1
    G=nx.Graph();S=[];D=[];F=[];X=[];Y=[]
    for j in range(q):
        H,s,d,c=gadget(2,j);G.update(H);D+=d;F.append(c)
        x,y=(j,'x'),(j,'y');X.append(x);Y.append(y)
        S.extend([(j,'s',0),(j,'s',1),(j,'s',3),y])
        G.add_edges_from([(x,(j,'s',0)),(x,(j,'s',2)),(y,(j,'s',1)),(y,(j,'s',3))])
    G.add_edges_from((Y[j],X[j+1]) for j in range(q-1))
    if ring:G.add_edge(Y[-1],X[0])
    else:
        G.add_edge('L',X[0]);G.add_edge(Y[-1],'R');S.append('L')
    return G,S,D,F,X,Y

def main():
    cases=forts=seeds=0
    for ring in (False,True):
        for q in range(2 if ring else 1,13):
            G,S,D,F,X,Y=build(q,ring);M=Masks(G)
            assert len(G)==24*q+(0 if ring else 2)
            assert nx.is_connected(G) and max(dict(G.degree()).values())==3 and nx.girth(G)==6
            if not ring:assert nx.check_planarity(G)[0]
            assert len(S)==4*q+(0 if ring else 1)
            assert M.maximal(M.mask(S));assert M.pd(M.mask(D+X));seeds+=len(S)
            closed=[]
            for f in F:
                assert M.fort(f);forts+=1
                N=f|{u for v in f for u in G[v]}
                assert not N.intersection(D) and all(not N.intersection(h) for h in closed)
                closed.append(N)
            assert sum(sum(G.degree(u)==1 for u in G[v])>=2 for v in G)==4*q
            if q<=3:
                pool=[v for v in G if v not in D and not any(G.degree(v)==1 and u in D for u in G[v])]
                for k in range(q):
                    for E in combinations(pool,k):assert not M.pd(M.mask(D+list(E)))
            cases+=1
    print('PASS:',cases,'ring/chain cases,',forts,'disjoint fort neighborhoods,',seeds,'seed deletions (plus all one-vertex extensions)')
if __name__=='__main__':main()
