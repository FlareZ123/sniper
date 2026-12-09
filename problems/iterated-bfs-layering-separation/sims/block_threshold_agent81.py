#!/usr/bin/env python3
"""Finite diagnostics for the cycle-span and block-gluing lemmas.
Requires networkx for its graph atlas and biconnected components.
The proofs do not rely on any finite enumeration.
"""
import networkx as nx
from functools import lru_cache


def rank_functions(g):
    n=len(g); nb=[sum(1<<j for j in g[i]) for i in range(n)]
    def bits(a):
        while a:
            b=a&-a; yield b.bit_length()-1; a-=b
    @lru_cache(None)
    def comps(a):
        C=[]
        while a:
            b=a&-a; a-=b; x=b; q=b
            while q:
                z=q&-q; q-=z; u=z.bit_length()-1
                t=nb[u]&a; a^=t; q|=t; x|=t
            C.append(x)
        return tuple(C)
    def clique(a): return all((nb[i]&a).bit_count()==a.bit_count()-1 for i in bits(a))
    @lru_cache(None)
    def D(a,star):
        if not a: return 0
        cc=comps(a)
        if len(cc)>1: return max(D(c,star) for c in cc)
        if clique(a): return 0 if star else a.bit_count()
        return 1+min(D(a^(1<<i),star) for i in bits(a))
    return D,bits,comps


def labelings(g):
    # Fix vertex 0 at 0; a spanning-tree parent bounds each next label.
    edges=list(nx.bfs_edges(g,0)); order=[v for _,v in edges]; parents=dict((v,u) for u,v in edges)
    lab={0:0}
    def go(t):
        if t==len(order):
            lo=min(lab.values()); yield tuple(lab[i]-lo for i in range(len(g))); return
        u=order[t]; a=lab[parents[u]]
        for b in (a-1,a,a+1):
            if all(abs(b-lab[v])<=1 for v in g[u] if v in lab):
                lab[u]=b; yield from go(t+1); del lab[u]
    yield from go(0)


def wmasks(lab,m):
    return tuple(sum(1<<v for v,a in enumerate(lab) if lo<=a<lo+m) for lo in range(max(lab)+1))


def check_bags(g,blocks,dist,m,mask):
    retained={v for v in g if mask>>v&1}; W=g.subgraph(retained)
    bags=[]
    for B in blocks:
        for C in nx.connected_components(g.subgraph(B&retained)):
            if len(C)>=2: bags.append(set(C))
    I=nx.Graph(); I.add_nodes_from(('b',i) for i in range(len(bags)))
    count={v:sum(v in B for B in bags) for v in retained}
    for i,B in enumerate(bags):
        for v in B:
            if count[v]>1: I.add_edge(('b',i),('v',v))
    assert nx.is_forest(I) if I else True
    for C in nx.connected_components(I):
        H=I.subgraph(C)
        # The number of bag nodes on any simple tree path is bounded.
        for u in C:
            for v,path in nx.single_source_shortest_path(H,u).items():
                assert sum(x[0]=='b' for x in path)<=2*m+1
    assert all(max(dist[v] for v in C)-min(dist[v] for v in C)<m for C in nx.connected_components(W))


def main():
    graphs=assignments=admissible=bag_checks=0
    # Width gaps: ordinary 3,5,6; starred 4,5,7.
    for g in nx.graph_atlas_g():
        if len(g)<2 or not nx.is_connected(g): continue
        D,bits,comps=rank_functions(g); blocks=[set(B) for B in nx.biconnected_components(g)]
        graphs+=1
        for lab in labelings(g):
            assignments+=1
            for m,star,r in [(3,False,2),(5,False,3),(6,False,3),(4,True,1),(5,True,1),(7,True,2)]:
                if max(lab)<m-1: continue
                if any(D(a,star)>r for a in wmasks(lab,m)): continue
                admissible+=1
                assert all(max(lab[v] for v in B)-min(lab[v] for v in B)<=m-2 for B in blocks)
        for root in g:
            d=nx.single_source_shortest_path_length(g,root); lab=[d[v] for v in g]
            for m in (2,3,4,5):
                for a in wmasks(lab,m):
                    check_bags(g,blocks,d,m,a); bag_checks+=1
    coronas=0
    for q in range(2,8):
        for k in range(q,9):
            H=nx.complete_graph(k); H.add_edges_from((i,k+i) for i in range(q)); D,_,_=rank_functions(H)
            assert D((1<<len(H))-1,True)>=q-1; coronas+=1
    print('PASS',graphs,'connected atlas graphs,',assignments,'normalized Lipschitz labelings,',admissible,'admissible nontrivial gap-window cases,',bag_checks,'BFS bag forests,',coronas,'clique coronas')

if __name__=='__main__': main()
