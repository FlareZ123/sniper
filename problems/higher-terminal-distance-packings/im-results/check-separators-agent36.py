"""Check conjectured separator bound on all connected graph-atlas choices."""
import itertools as it
import networkx as nx
from functools import lru_cache
from math import ceil
counts={4:0,"larger":0}
for g in nx.graph_atlas_g():
    n=len(g)
    if n<4 or not nx.is_connected(g):continue
    D=dict(nx.all_pairs_shortest_path_length(g));V=list(g)
    for r in range(4,n+1):
        A=r*(r*r-1)//6;m=r*r//4
        for T in it.combinations(V,r):
            S=sum(D[a][b] for a,b in it.combinations(T,2))
            W=list(set(V)-set(T));q=len(W);cuts=[]
            for mask in sorted(range(1,1<<q),key=int.bit_count):
                if any(c&mask==c for c in cuts):continue
                ex={W[i] for i in range(q) if mask>>i&1}
                H=nx.subgraph_view(g,filter_node=lambda x:x not in ex)
                if not set(T)<=nx.node_connected_component(H,T[0]):
                    cuts.append(mask)
            @lru_cache(None)
            def dp(mask):
                return max([0]+[1+dp(mask^c) for c in cuts if mask&c==c])
            s=dp((1<<q)-1)
            assert s>=max(0,ceil((S-A)/m)),(g,T,S,s)
            counts[4 if r==4 else "larger"]+=1
print(counts)
assert counts=={4:31646,"larger":25542}
