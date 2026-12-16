#!/usr/bin/env python3
"""Exact diagnostics for full base-degree subdivision lower bound."""
import argparse
import random
from collections import Counter
from itertools import combinations
import networkx as nx

def comps(adj,rem):
    out=[]
    while rem:
        front=rem&-rem; group=front; rem^=front
        while front:
            y=0
            while front:
                b=front&-front;front^=b;y|=adj[b.bit_length()-1]
            front=y&rem;rem^=front;group|=front
        out.append(group)
    return out

def bits(s):
    while s:
        b=s&-s;s^=b;yield b.bit_length()-1

def choose_packet(H,marked):
    n=len(H);allv=(1<<n)-1;m=len(marked)
    low=[0]*n
    for u,v in marked:low[u]|=1<<v;low[v]|=1<<u
    ha=[sum(1<<j for j in H[i]) for i in range(n)]
    fa=[x^y for x,y in zip(ha,low)]
    if len(comps(fa,allv))!=1:return None
    trees=[U for U in comps(low,allv) if sum((low[v]&U).bit_count() for v in bits(U))==2*(U.bit_count()-1)]
    assert len(trees)>=n-m>=2
    for U in trees:
        R=allv^U
        if len(comps(fa,R))==1:return set(bits(U)),'connected'
    U=min(trees,key=lambda U:U.bit_count());u=U.bit_count();R=allv^U;mp=m-u+1
    assert u>=2
    cc=comps(fa,R);assert len(cc)==2
    assert all((ha[v]&U)==U for v in bits(R))
    assert all(any((C>>x&1)!=(C>>y&1) for C in cc) for x,y in marked if not(U>>x&1 or U>>y&1))
    q=min(C.bit_count() for C in cc)
    if q==1:
        assert R.bit_count()==mp+1 and all(ha[v]==allv^(1<<v) for v in range(n));kind='star'
    else:
        assert q==mp and u==2 and all(C.bit_count()==mp for C in cc);kind='matching'
    return set(bits(U)),kind

def closure(g,seeds):
    n=len(g);adj=[sum(1<<j for j in g[i]) for i in range(n)];allv=(1<<n)-1;B=sum(1<<i for i in seeds)
    while True:
        add=0
        for Q in comps(adj,allv^B):
            for b in bits(B):
                row=adj[b]&Q
                if row and row&(row-1)==0:add|=row
        if not add:return set(bits(B))
        B|=add

def subdivision(H,marks):
    G=nx.Graph();G.add_nodes_from(H);S=set();paths={}
    for u,v in sorted(H.edges()):
        P=[u]+list(range(len(G),len(G)+marks.get(tuple(sorted((u,v))),0)))+[v]
        G.add_edges_from(zip(P,P[1:]));S.update(P[1:-1]);paths[u,v]=P
    return G,S,paths

def activated(H,paths,S):
    L=nx.Graph();L.add_nodes_from(H);multi=set()
    for (u,v),P in paths.items():
        c=len(set(P[1:-1])&S)
        if c:L.add_edge(u,v)
        if c>=2:multi.update((u,v))
    A=set()
    for U in nx.connected_components(L):
        if U&(S|multi):A.update(U)
    F=H.subgraph(set(H)-A).copy();F.remove_edges_from(L.edges())
    return A,L,F

def saturated_candidate(H,G,S,paths,stats):
    d=min(dict(H.degree()).values());k=len(S)
    assert k==d-1
    B=closure(G,S);Ccs=list(nx.connected_components(G.subgraph(set(G)-B)))
    assert Ccs
    if any(len(set.union(*(set(G[v]) for v in C))-C)<k for C in Ccs):return
    A,L,F=activated(H,paths,S);a=len(A);m=L.subgraph(F).number_of_edges();assert a+m==k
    if nx.is_connected(F):
        V=sorted(F);idx={v:i for i,v in enumerate(V)};J=nx.relabel_nodes(H.subgraph(V),idx,copy=True)
        U,kind=choose_packet(J,[(idx[u],idx[v]) for u,v in L.subgraph(V).edges()]);U={V[v] for v in U};x=min(U)
    else:
        kind='disconnected';C=min(Ccs,key=lambda C:(len(C),min(C)));assert C<=set(H)
        x=next(v for v in sorted(C) if len(C)>1 and nx.is_connected(G.subgraph(C-{v})))
        assert L.degree(x)==0
    assert x not in B
    for s in S:
        T=(S-{s})|{x};aT,LT,FT=activated(H,paths,T)
        assert nx.is_connected(FT),(H.edges(),paths,S,x,s,kind,list(FT.edges()))
        expected=T|aT
        for (u,v),P in paths.items():
            if u in aT and v in aT:expected.update(P)
        assert closure(G,T)==expected
        assert s not in expected or s in closure(G,S-{s})
        stats['replacement']+=1
    stats[kind]+=1

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=418904);ap.add_argument('--trials',type=int,default=400);ap.add_argument('--atlas-max',type=int,default=7);a=ap.parse_args();rng=random.Random(a.seed);stats=Counter()
    for H in nx.graph_atlas_g():
        if not 2<=len(H)<=a.atlas_max or not nx.is_connected(H):continue
        d=min(dict(H.degree()).values());E=list(H.edges())
        for m in range(d):
            for marked in combinations(E,m):
                z=choose_packet(H,marked)
                if z:stats['packet_'+z[1]]+=1
    for _ in range(a.trials):
        n=rng.randrange(3,13);H=nx.gnp_random_graph(n,rng.uniform(.25,1),seed=rng.randrange(1<<32))
        if not nx.is_connected(H):continue
        d=min(dict(H.degree()).values());k=d-1
        marks=Counter(tuple(sorted(rng.choice(list(H.edges())))) for _ in range(k)) if k else {}
        G,S,paths=subdivision(H,marks)
        for s in list(S):
            if rng.random()<.3:S.remove(s);S.add(rng.choice([v for v in H if v not in S]))
        if len(S)!=k:continue
        newmarks={e:len(set(P[1:-1])&S) for e,P in paths.items()};branch=S&set(H);G,S,paths=subdivision(H,newmarks);S|=branch
        saturated_candidate(H,G,S,paths,stats)
    for m in range(1,9):
        for a0 in range(5):
            p=m+2;H=nx.disjoint_union(nx.complete_graph(p),nx.complete_graph(p));H.add_edges_from((i,p+i) for i in range(m));H.add_nodes_from(range(2*p,2*p+a0))
            H.add_edges_from((v,w) for v in range(2*p,2*p+a0) for w in range(v))
            G,S,paths=subdivision(H,{(i,p+i):1 for i in range(m)});S.update(range(2*p,2*p+a0));saturated_candidate(H,G,S,paths,stats)
    for m in range(1,9):
        for a0 in range(5):
            H=nx.complete_graph(m+2+a0);V=list(range(m+2));U=V[:2];R=V[2:]
            marks={(0,1):1}
            if m>=2:marks.update({(R[0],v):1 for v in R[1:]})
            G,S,paths=subdivision(H,marks);S.update(range(m+2,m+2+a0));saturated_candidate(H,G,S,paths,stats)
    for m in range(0,7):
        for a0 in range(2,7):
            p=m+2
            for connect in (False,True):
                H=nx.disjoint_union(nx.complete_graph(p),nx.complete_graph(p))
                H.add_edges_from((i,p+i) for i in range(m));H.add_nodes_from(range(2*p,2*p+a0))
                H.add_edges_from((v,w) for v in range(2*p,2*p+a0) for w in range(v))
                if connect:H.add_edge(p-1,2*p-1)
                marks={(i,p+i):1 for i in range(m)}
                if connect:marks={(0,i+1):1 for i in range(m)}
                for i in range(2*p,2*p+a0-1):marks[i,i+1]=1
                for double in (False,True):
                    newmarks=dict(marks)
                    if double:newmarks[2*p,2*p+1]=2
                    G,S,paths=subdivision(H,newmarks)
                    if not double:S.add(2*p)
                    saturated_candidate(H,G,S,paths,stats)
    print('seed',a.seed,'atlas max',a.atlas_max,'random trials',a.trials,dict(stats),'PASS')
if __name__=='__main__':main()
