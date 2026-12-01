#!/usr/bin/env python3
"""Finite diagnostics for the unbounded cubic-factor arm-grid theorem.
Dependency: NetworkX. Imports only the cheap-cut enumeration helper from
cubic-three-cut-factors-agent9.py (same directory in the repository).
"""
import itertools as it
import importlib.util
import math
from pathlib import Path
import random
import networkx as nx

p=Path(__file__).with_name('cubic-three-cut-factors-agent9.py')
spec=importlib.util.spec_from_file_location('factor_check',p)
mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
edge_cut_list=mod.edge_cut_list


def substitute(G,owner,v,F,rng):
    n=max(G)+1; base=list(F); z=base[0]
    fports=list(F[z]); gports=list(G[v]); rng.shuffle(gports)
    assert len(fports)==len(gports)==3
    mp={x:n+i for i,x in enumerate(x for x in base if x!=z)}
    b=owner.pop(v);G.remove_node(v)
    for w in mp.values():G.add_node(w);owner[w]=b
    for a,c in F.edges():
        if a!=z and c!=z:G.add_edge(mp[a],mp[c])
    for a,c in zip(fports,gports):G.add_edge(mp[a],c)


def canon(U,V):
    return frozenset(U if min(V) in U else V-U)


def delta(G,S):
    return sum((u in S)!=(v in S) for u,v in G.edges())


def diagnostic(P,G,owner):
    assert nx.is_connected(G) and nx.edge_connectivity(G)==3
    V=set(G);B={u:{x for x in G if owner[x]==u} for u in P}
    for u in P:
        assert nx.is_connected(G.subgraph(B[u])) and delta(G,B[u])==3
    ports={}
    for u,v in G.edges():
        a,b=owner[u],owner[v]
        if a!=b:
            assert (a,b) not in ports and P.has_edge(a,b)
            ports[a,b]=u;ports[b,a]=v
    assert len(ports)==2*P.number_of_edges()
    m3=edge_cut_list(G,(3,)); allcuts=edge_cut_list(G,(3,4))
    chains={e:[] for e in ports}
    for U in m3:
        for S in (set(U),V-set(U)):
            a=owner[next(iter(S))]
            if not S<B[a]:continue
            ends=[b for b in P[a] if ports[a,b] in S]
            if len(ends)==1:chains[a,ends[0]].append(frozenset(S))
    armmax=0; layers=0; maxfront=0
    for a in P:
        seen=set()
        for b in P[a]:
            chain=sorted(set(chains[a,b]),key=len);chains[a,b]=chain
            assert all(x<y for x,y in zip(chain,chain[1:]))
            if len(B[a])>1:assert chain and chain[0]=={ports[a,b]}
            if not chain:continue
            A=set(chain[-1]);assert not seen&A;seen|=A
            assert delta(G,A)==3
            armmax=max(armmax,len(chain));layers+=len(chain)
            previous=set()
            for C in chain:
                L=set(C)-previous
                assert delta(G,L)<=6
                c=sum((u in C)!=(v in C) for u,v in G.subgraph(A).edges())
                assert c<=2;maxfront=max(maxfront,c)
                previous=set(C)
    grids=set();npairs=0
    for a,b in P.edges():
        for C,D in it.product(chains[a,b]+[frozenset(B[a])],chains[b,a]+[frozenset(B[b])]):
            U=set(C|D);assert delta(G,U)==4 and nx.is_connected(G.subgraph(U))
            cut=canon(U,V);assert cut in allcuts
            grids.add(cut);npairs+=1
    split=forced=grid=whole=0
    for U in allcuts:
        U=set(U);D=V-U
        respects=all(X<=U or X<=D for X in B.values())
        if not respects:split+=1
        if any(U<=X or D<=X for X in B.values()):forced+=1
        elif canon(U,V) in grids:grid+=1
        else:
            assert respects,(P.edges(),U,B)
            whole+=1
    assert forced+grid+whole==len(allcuts)
    return len(m3),len(allcuts),split,forced,grid,whole,npairs,layers,armmax,maxfront


def check_shuffles():
    total=0
    for m in range(1,6):
        for n in range(1,6):
            encoded=set()
            for xplaces in it.combinations(range(m+n),m):
                t=tuple(i-j for j,i in enumerate(xplaces))
                assert all(0<=a<=n for a in t)
                encoded.add(t)
            monotone=set(it.combinations_with_replacement(range(n+1),m))
            assert encoded==monotone and len(encoded)==math.comb(m+n,m)
            total+=len(encoded)
    return total


def main():
    rng=random.Random(920261201)
    F=[nx.complete_graph(4),nx.complete_bipartite_graph(3,3),nx.cubical_graph(),nx.petersen_graph()]
    Pset=F+[nx.circular_ladder_graph(5),nx.circular_ladder_graph(6)]
    totals=[0]*8;maxarm=maxfront=0;count=0
    for P in Pset:
        for trial in range(5):
            G=P.copy();owner={u:u for u in P}
            for step in range(1+trial):
                if trial%2==0:
                    v=rng.choice(list(G));f=rng.choice(F[:2])
                else:
                    v=rng.choice(list(G));f=rng.choice(F)
                substitute(G,owner,v,f,rng)
            result=diagnostic(P,G,owner)
            totals=[a+b for a,b in zip(totals,result[:8])];maxarm=max(maxarm,result[8]);maxfront=max(maxfront,result[9]);count+=1
            print('case',count,'quotient',len(P),'original',len(G),'counts',result,flush=True)
    print('TOTAL',count,'graphs','mincuts/allcuts/split/forced/grid/whole/pairs/layers',totals,'maxarm',maxarm,'maxfront',maxfront)
    print('monotone grid patterns',check_shuffles())
    print('PASS')

if __name__=='__main__':main()
