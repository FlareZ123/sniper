#!/usr/bin/env python3
"""Exact replay of constructive shelling for induced-(C4,diamond)-free complements."""
from collections import defaultdict
from itertools import combinations
from random import Random
import networkx as nx

def no_c4_diamond(H):
    return all(H.has_edge(a,b) or len(set(H[a]) & set(H[b]))<=1 for a,b in combinations(H,2))

def connected(G,T):
    return bool(T) and nx.is_connected(G.subgraph(T))

def order(H,r):
    """Return exact order of connected r-sets in complement H."""
    if len(H)<r:return []
    G=nx.complement(H)
    Q=tuple(sorted(max(nx.find_cliques(H), key=lambda a:(len(a),tuple(sorted(a))))))
    qset=set(Q); P=set(H)-qset
    f={p:next(iter(set(H[p]) & qset),None) for p in P}
    assert all(len(set(H[p]) & qset)<=1 for p in P)
    result=order(H.subgraph(P).copy(),r)
    other=[]
    for B in combinations(sorted(H),r):
        T=tuple(v for v in B if v in qset)
        if not T or not connected(G,B):continue
        R=tuple(v for v in B if v in P)
        t=len(T)
        assert R
        if t==1:
            h=G.subgraph(R); e=h.number_of_edges()
            if not e:
                key=(1,2,-sum(f[p] is None for p in R),T,R)
            elif nx.is_connected(h):key=(1,0,0,T,R)
            else:
                C=sorted(map(len,nx.connected_components(h)))
                assert C==[1,len(R)-1]
                key=(1,1,0,T,R)
        else:key=(t,0,0,T,R)
        other.append((key,B))
    result.extend(B for _,B in sorted(other))
    return result

def verify(H,r):
    G=nx.complement(H); V=sorted(H); index={v:i for i,v in enumerate(V)}
    S=order(H,r)
    assert len(S)==len(set(S))
    assert set(S)=={B for B in combinations(V,r) if connected(G,B)}
    earlier=[]; partial=defaultdict(list); checks=0
    for B in S:
        m=sum(1<<index[v] for v in B)
        U=0
        for v in B:
            q=m^(1<<index[v])
            for A in partial[q]: U|=A^q
        assert all(A&U for A in earlier),(H.edges,r,B,U,next(A for A in earlier if not A&U))
        checks+=len(earlier)
        for v in B:partial[m^(1<<index[v])].append(m)
        earlier.append(m)
    return len(S),checks

def main():
    total=gens=pairs=0
    for H in nx.graph_atlas_g():
        if not no_c4_diamond(H):continue
        for r in range(3,len(H)+1):
            n,k=verify(H,r);total+=1;gens+=n;pairs+=k
    print('atlas PASS',total,gens,pairs)
    # Randomly build (C4,diamond)-free graphs by adding admissible edges.
    rng=Random(3689);total=gens=pairs=0
    for rep in range(120):
        H=nx.empty_graph(rng.randrange(8,15)); E=list(combinations(H,2));rng.shuffle(E)
        for a,b in E:
            if rng.random()<.30:continue
            H.add_edge(a,b)
            if not no_c4_diamond(H):H.remove_edge(a,b)
        for r in range(3,min(7,len(H))+1):
            n,k=verify(H,r);total+=1;gens+=n;pairs+=k
    print('seeded larger PASS',total,gens,pairs)
if __name__=='__main__':main()
