#!/usr/bin/env python3
"""Exact finite regression checks, not a proof or independent review."""
import itertools as it
import random
from collections import defaultdict
import networkx as nx

def lines(H):
    V=list(H); D=dict(nx.all_pairs_shortest_path_length(H)); L={}
    for x,y in it.combinations(V,2):
        a=D[x][y]
        L[frozenset((x,y))]=frozenset(v for v in V if D[x][v]+D[y][v]==a or abs(D[x][v]-D[y][v])==a)
    return D,L

def check(H, all_independent=True, rng=None):
    V=list(H); D,L=lines(H); C=set(nx.articulation_points(H)); neighbors={x:set(H[x]) for x in V}
    wedges=defaultdict(list)
    for pair,line in L.items():
        x,y=pair
        if D[x][y]==2: wedges[line].append(pair)
    collisions=0
    for pairs in wedges.values():
        for p,q in it.combinations(pairs,2):
            U=p|q
            if any(H.has_edge(a,b) for a,b in it.combinations(U,2)): continue
            for a,b in (p,q):
                assert a in C or b in C or neighbors[a]<=neighbors[b] or neighbors[b]<=neighbors[a], (H.edges,p,q)
            collisions+=1
    if all_independent:
        Ts=([v for i,v in enumerate(V) if mask>>i&1] for mask in range(1,1<<len(V)))
    else:
        Ts=[]
        for _ in range(12):
            vv=V[:];rng.shuffle(vv);T=[]
            for v in vv:
                if rng.random()<.8 and not any(H.has_edge(v,u) for u in T):T.append(v)
            Ts.append(T)
    checked=0;good=0
    for t0 in Ts:
        T=set(t0)
        if not T or len(T)==len(V) or any(H.has_edge(a,b) for a,b in it.combinations(T,2)):continue
        R=set(V)-T;s=len(R);q=len(T-C)
        assert len(T&C)<=s-1
        selected=[]
        for x,y in it.combinations(T-C,2):
            a,b=neighbors[x],neighbors[y]
            if a==b or (a&b and not (a<=b or b<=a)):
                selected.append(L[frozenset((x,y))])
        assert len(selected)==len(set(selected))
        assert len(selected)*(4*s-2)>=q*q-q*(2*s-1)
        good+=len(selected)
        checked+=1
    return collisions,checked,good

def check_blowup(H,T,rng):
    blobs={v:[(v,i) for i in range(1 if v in T else rng.randrange(2,5))] for v in H}
    G=nx.Graph();G.add_nodes_from(it.chain.from_iterable(blobs.values()))
    for B in blobs.values():G.add_edges_from(it.combinations(B,2))
    for a,b in H.edges:G.add_edges_from(it.product(blobs[a],blobs[b]))
    _,L=lines(G)
    n=len(G);p=n-len(T);s=len(H)-len(T);q=len(set(T)-set(nx.articulation_points(H)))
    actual=len(set(L.values()))
    if frozenset(G) not in L.values():
        assert actual>=p*(p-1)//2+max(0,(q*q-q*(2*s-1))/(4*s-2))
    return 1

def main():
    atlas=[H for H in nx.graph_atlas_g() if len(H)>=2 and nx.is_connected(H) and nx.is_bipartite(H)]
    counts=[0,0,0];blowups=0;rng=random.Random(291201)
    for H in atlas:
        for i,k in enumerate(check(H)):counts[i]+=k
        parts=nx.bipartite.color(H)
        for c in (0,1):blowups+=check_blowup(H,{v for v in H if parts[v]==c},rng)
    print('atlas',len(atlas),'collision comparisons, independent sets, selected pairs',counts,'blowups',blowups,flush=True)
    counts=[0,0,0];sample=0
    for _ in range(600):
        a,b=rng.randrange(2,11),rng.randrange(2,11)
        H=nx.bipartite.random_graph(a,b,rng.uniform(.12,.85),seed=rng.randrange(2**32))
        if not nx.is_connected(H):continue
        for i,k in enumerate(check(H,False,rng)):counts[i]+=k
        sample+=1
    print('random',sample,'collision comparisons, independent sets, selected pairs',counts,flush=True)

if __name__=='__main__':main()
