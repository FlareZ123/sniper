#!/usr/bin/env python3
"""Independent direct-forcing cross-check; requires networkx."""
from itertools import combinations
from collections import Counter
import networkx as nx

def direct(G):
    n=len(G)
    adj=[sum(1<<j for j in G[i]) for i in range(n)]
    full=(1<<n)-1
    tau,r=n,0
    for w in range(1,full+1):
        u=w
        while u:
            forced=0
            for i,a in enumerate(adj):
                if (u>>i)&1: continue
                z=a&u
                if z and not z&(z-1): forced|=z
            if not forced: break
            u&=~forced
        if u: tau=min(tau,w.bit_count())
        else: r=max(r,w.bit_count())
    return tau,r

def characterize(G):
    n=len(G)
    comps=list(nx.connected_components(G))
    if len(comps)!=1:
        nonsingle=[x for x in comps if len(x)>1]
        isolates=len(comps)-len(nonsingle)
        complete=all(G.subgraph(x).number_of_edges()==len(x)*(len(x)-1)//2 for x in nonsingle)
        if complete and ((isolates and len(nonsingle)==1) or (not isolates and len(nonsingle)==2)):
            return 1 if isolates else 2
        return None
    if n<3:return None
    H=nx.complement(G); N=[set(H[i]) for i in range(n)]
    twin=lambda i,j: N[i]-{j}==N[j]-{i}
    pairs=list(combinations(range(n),2))
    if H.number_of_edges() and all(all(twin(i,j) for i,j in combinations(N[v],2)) for v in range(n)):
        return 2
    if any(twin(i,j) for i,j in pairs):return None
    c=max(len(N[i]&N[j]) for i,j in pairs)
    if c<=1:return 3
    if c==2 and all(any(len(N[v]&set(W))==2 for v in range(n) if v not in W) for W in combinations(range(n),3)):
        return 4
    return None

def main():
    counts=Counter(); checked=0
    for G in nx.graph_atlas_g():
        if not len(G):continue
        tau,r=direct(G); pred=characterize(G)
        assert pred==(tau if tau==r else None),(nx.to_graph6_bytes(G,header=False),tau,r,pred)
        checked+=1
        if pred and nx.is_connected(G): counts[len(G),pred]+=1
    print('atlas graphs checked:',checked)
    print('connected equality counts by (n,n-k):',sorted(counts.items()))
    fano=[{i,(i+1)%7,(i+3)%7} for i in range(7)]
    B=nx.Graph(); B.add_nodes_from(range(14)); B.add_edges_from((i,7+j) for j,L in enumerate(fano) for i in range(7) if i not in L)
    Q=nx.convert_node_labels_to_integers(nx.hypercube_graph(3))
    even=[i for i in range(32) if i.bit_count()%2==0]
    C=nx.Graph(); C.add_nodes_from(range(16)); C.add_edges_from((i,j) for i,j in combinations(range(16),2) if (even[i]^even[j]).bit_count()==4)
    S=nx.Graph();S.add_nodes_from(range(16));S.add_edges_from((4*a+b,4*((a+x)%4)+(b+y)%4) for a in range(4) for b in range(4) for x,y in [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)])
    for name,H in [('cube',Q),('Fano-complement biplane',B),('Clebsch',C),('Shrikhande',S)]:
        G=nx.complement(H); assert nx.is_connected(G); assert characterize(G)==4; assert direct(G)==(4,4)
        print(name,len(H),'F=Z=',len(H)-4)

if __name__=='__main__':main()
