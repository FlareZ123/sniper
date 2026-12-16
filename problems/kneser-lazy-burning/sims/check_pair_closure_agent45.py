#!/usr/bin/env python3
from itertools import combinations
from functools import lru_cache
from collections import Counter
import networkx as nx, random

def literal(n,edges):
    E=set(tuple(sorted(e)) for e in edges);t=0
    sizes=[len(E)]
    while True:
        adj=[0]*n
        for i,j in E:adj[i]|=1<<j;adj[j]|=1<<i
        @lru_cache(None)
        def pm(mask):
            if not mask:return True
            i=(mask&-mask).bit_length()-1
            rest=mask^(1<<i);xs=rest&adj[i]
            while xs:
                b=xs&-xs;xs^=b
                if pm(rest^b):return True
            return False
        F=E|{(i,j) for i in range(n) for j in range(i+1,n)
             if pm(((1<<n)-1)^(1<<i)^(1<<j))}
        if F==E:return E,t,sizes
        E=F;t+=1;sizes.append(len(E))

def graph(n,edges):
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(edges);return G

def prediction(n,edges):
    G=graph(n,edges);r=n//2
    nu=len(nx.max_weight_matching(G,maxcardinality=True))
    if nu<r-1:return False
    comps=list(nx.connected_components(G))
    if len(comps)==1:
        if not nx.is_bipartite(G):return True
        col=nx.bipartite.color(G)
        return abs(sum(1 if x else -1 for x in col.values()))==2
    if len(comps)!=2:return False
    for C in comps:
        if len(C)%2==0:return False
        if len(nx.max_weight_matching(G.subgraph(C),maxcardinality=True))*2!=len(C)-1:return False
    return not nx.is_bipartite(G)

def predicted_closure(n,edges):
    G=graph(n,edges);r=n//2
    nu=len(nx.max_weight_matching(G,maxcardinality=True))
    if nu<r-1:return set(edges)
    if nu==r-1:
        old=G.copy()
        for i,j in combinations(range(n),2):
            if len(nx.max_weight_matching(old.subgraph(set(range(n))-{i,j}),maxcardinality=True))==r-1:
                G.add_edge(i,j)
    F=set()
    for C in nx.connected_components(G):
        H=G.subgraph(C)
        col=nx.bipartite.color(H) if nx.is_bipartite(H) else None
        for i,j in combinations(sorted(C),2):
            if col is None or col[i]!=col[j]:F.add((i,j))
    return F

def sharp_family(r):
    E=[(1,3),(2,3),(3,4),(4,5),(3,5)]
    for i in range(6,2*r,2):E.extend([(3,i),(i,i+1)])
    return E

if __name__=='__main__':
    rng=random.Random(7894);hist=Counter();N=0
    cases=[]
    for G in nx.graph_atlas_g():
        n=G.number_of_nodes()
        if n in (4,6):cases.append((n,list(G.edges())))
    for n in (8,10,12,14):
        E=list(combinations(range(n),2))
        for m in (n-1,n,n+2,2*n,3*n,len(E)//2):
            for i in range(40):
                cases.append((n,rng.sample(E,min(m,len(E)))))
        for i,G in enumerate(nx.nonisomorphic_trees(n)):
            if i>=300:break
            cases.append((n,list(G.edges())))
    for r in range(3,10):
        E=sharp_family(r); F,t,s=literal(2*r,E)
        assert len(E)==2*r-1 and len(F)==r*(2*r-1) and t==4,(r,t,s)
        cases.append((2*r,E))
    for n,E in cases:
        F,t,s=literal(n,E)
        full=len(F)==n*(n-1)//2
        assert full==prediction(n,E),(n,E,t,s)
        assert F==predicted_closure(n,{tuple(sorted(e)) for e in E}),(n,E,F)
        G=graph(n,E);nu=len(nx.max_weight_matching(G,maxcardinality=True))
        if nu>=n//2-1:assert t<=3+(nu==n//2-1)
        else:assert t==0
        hist[(nu==n//2,full,t)]+=1
        N+=1
    print('PASS',N,hist)
