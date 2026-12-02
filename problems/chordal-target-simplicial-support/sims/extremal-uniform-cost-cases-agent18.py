#!/usr/bin/env python3
"""Generate the exact atlas test cases for extremal-uniform-cost-agent18.cpp."""
import networkx as nx
from math import comb
cases=[]
for G in nx.graph_atlas_g():
    n=len(G)
    if not 2<=n<=6 or not nx.is_connected(G): continue
    ds=dict(nx.all_pairs_shortest_path_length(G))
    for q in (2,3,4):
        Ds=([1]*n,[2]*n)+tuple([1+(v==w) for v in G] for w in G)
        for D in Ds:
            W=[sum(D[v]*q**ds[s][v] for v in G) for s in G]
            N=max(W)-1
            if comb(N+n-1,n-1)>150000 or (n==6 and (q!=2 or D!=[1]*n)): continue
            assert N<512
            cases.append((n,q,N,list(G.edges),D,W))
print(len(cases))
for n,q,N,edges,D,W in cases:
    print(n,q,N,len(edges))
    print(*D)
    print(*W)
    for a,b in edges: print(a,b)
