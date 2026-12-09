#!/usr/bin/env python3
"""Construct the LQ order and simplicial certificate under the gap-free common-antineighbor bound."""
from itertools import combinations
from random import Random
from pathlib import Path
import sys
import networkx as nx
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"cochordal-cactus-vertex-decomposability"/"sims"))
from modular_connected_ideals_agent3 import graph, connected, bits, maskset, generators, lq, gapfree
from clique_separator_agent3 import rooted_order
from search_shelling_agent3 import adj_from_nx

def components(adj,m):
    out=[]
    while m:
        todo=seen=m&-m
        while todo:
            x=(todo&-todo).bit_length()-1;todo^=1<<x
            new=adj[x]&m&~seen;todo|=new;seen|=new
        out.append(seen);m^=seen
    return out

def induce(adj,m):
    loc=list(bits(m));a=graph(len(loc),[(i,j) for i,j in combinations(range(len(loc)),2) if adj[loc[i]]>>loc[j]&1])
    return a,loc

def max_common_non_neighbors(adj):
    n=len(adj);full=(1<<n)-1
    return max(((full&~((1<<u)|(1<<v)|adj[u]|adj[v])).bit_count() for u,v in combinations(range(n),2) if adj[u]>>v&1),default=0)

def shell_order(adj,r,rng):
    n=len(adj);full=(1<<n)-1
    gs=generators(adj,r)
    if len(gs)<=1:return gs
    Q=0;vertices=list(range(n));rng.shuffle(vertices)
    for v in vertices:
        if not adj[v]&Q:Q|=1<<v
    P=full^Q
    if not P:return []
    misses={p:Q&~adj[p] for p in bits(P)}
    porder=sorted(bits(P),key=lambda p:(misses[p].bit_count(),p))
    prank={p:i for i,p in enumerate(porder)}
    branch={};independent=[]
    for B in gs:
        R=B&P;T=B&Q
        Ds=[D for D in components(adj,R) if D.bit_count()>1]
        assert len(Ds)<=1
        if Ds:branch.setdefault(Ds[0],set()).add(B)
        else:independent.append(B)
    a,loc=induce(adj,P)
    order=[maskset(loc[i] for i in bits(x)) for x in shell_order(a,r,rng)]
    for D,Bs in sorted(branch.items(),key=lambda x:(-x[0].bit_count(),x[0])):
        if D.bit_count()==r:continue
        neigh=0
        for v in bits(D):neigh|=adj[v]
        allowed=(Q&neigh)|(P&~(D|neigh));verts=list(bits(allowed));m=len(verts)
        es=[(i,j) for i,j in combinations(range(m),2) if adj[verts[i]]>>verts[j]&1]
        es += [(i,m) for i,v in enumerate(verts) if neigh>>v&1]
        a=graph(m+1,es)
        rooted=[D|maskset(verts[i] for i in bits(x)) for x in rooted_order(a,m,r-D.bit_count())]
        assert set(rooted)==Bs,(r,D,rooted,Bs)
        order.extend(rooted)
    U={}
    def key(B):
        R=B&P;T=B&Q
        if R not in U:
            neigh=0
            for v in bits(R):neigh|=adj[v]
            U[R]=P&~neigh
        cov=0
        for q in bits(T):cov|=adj[q]
        return (T.bit_count(),tuple(sorted(prank[p] for p in bits(R))),-(cov&U[R]).bit_count(),tuple(bits(T)))
    order.extend(sorted(independent,key=key))
    assert len(order)==len(gs) and set(order)==set(gs)
    assert lq(order,n),(adj,r,order)
    return order

def main():
    rng=Random(3695);graphs=cases=boundary=gens=0
    atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7]
    for G in atlas:
        adj=adj_from_nx(G)
        if not gapfree(adj,generators(adj,2)):continue
        k=max_common_non_neighbors(adj);graphs+=1
        for r in range(max(3,k+2),len(adj)+1):
            o=shell_order(adj,r,rng);cases+=1;boundary+=(r==k+2);gens+=len(o)
    print('atlas gap-free graphs',graphs,'cases',cases,'boundary',boundary,'generators',gens,flush=True)
    graphs=cases=boundary=gens=0
    for trial in range(500):
        n=rng.randrange(8,15)
        H=nx.empty_graph(n);es=list(combinations(range(n),2));rng.shuffle(es)
        target=rng.uniform(.08,.85)
        for u,v in es:
            if rng.random()>target:continue
            H.add_edge(u,v)
            U=set(H[u])-{v}-set(H[v]);V=set(H[v])-{u}-set(H[u])
            if any(H.has_edge(x,y) for x in U for y in V):H.remove_edge(u,v)
        G=nx.complement(H);adj=adj_from_nx(G)
        assert gapfree(adj,generators(adj,2))
        k=max_common_non_neighbors(adj);graphs+=1
        for r in sorted(set([max(3,k+2),min(n,max(3,k+3)),n])):
            if not max(3,k+2)<=r<=n:continue
            o=shell_order(adj,r,rng);cases+=1;boundary+=(r==k+2);gens+=len(o)
    print('random gap-free graphs',graphs,'cases',cases,'boundary',boundary,'generators',gens,flush=True)

def chordal_certificate(adj,r):
    from degree_ascent_agent3 import delete,subsets
    n=len(adj);full=(1<<n)-1
    C={a for a in subsets(full,r) if not connected(adj,a)}
    initial=len(C);steps=0
    for d in range(r-1,1,-1):
        for D in generators(adj,d):
            nbr=0
            for v in bits(D):nbr|=adj[v]
            A=full&~(D|nbr)
            if A.bit_count()<r-d:continue
            for I in subsets(A,r-d-1):steps+=delete(C,D|I,r)
    H=nx.Graph();H.add_nodes_from(range(n));H.add_edges_from((u,v) for u,v in combinations(range(n),2) if not adj[u]>>v&1)
    assert C=={a for a in subsets(full,r) if all(not adj[v]&a for v in bits(a))}
    for K in nx.find_cliques(H):
        if len(K)<r:continue
        for e in subsets(maskset(K),r-1):steps+=delete(C,e,r)
    assert not C
    return initial,steps

def check_chordality():
    cases=initial=steps=0
    rng=Random(3696)
    atlas=[g for g in nx.graph_atlas_g() if 3<=len(g)<=7]
    for _ in range(100):
        n=rng.randrange(8,13);H=nx.empty_graph(n);es=list(combinations(range(n),2));rng.shuffle(es);p=rng.uniform(.15,.85)
        for u,v in es:
            if rng.random()>p:continue
            H.add_edge(u,v);U=set(H[u])-{v}-set(H[v]);V=set(H[v])-{u}-set(H[u])
            if any(H.has_edge(x,y) for x in U for y in V):H.remove_edge(u,v)
        atlas.append(nx.complement(H))
    for G in atlas:
        adj=adj_from_nx(G)
        if not gapfree(adj,generators(adj,2)):continue
        k=max_common_non_neighbors(adj)
        for r in range(max(2,k+2),len(adj)+1):
            c,s=chordal_certificate(adj,r);cases+=1;initial+=c;steps+=s
    print('cochordality certificate cases',cases,'initial circuits',initial,'simplicial deletions',steps,flush=True)

if __name__=='__main__':
    main()
    check_chordality()
