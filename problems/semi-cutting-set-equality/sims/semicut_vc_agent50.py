#!/usr/bin/env python3
"""Exact replay of vertex-cover-terminal formulas."""
from semicut_rank_agent50 import *
from itertools import combinations

def rank(V,edges):
    p={v:v for v in V}
    def root(v):
        while p[v]!=v:v=p[v]
        return v
    r=0
    for u,v in edges:
        a,b=root(u),root(v)
        if a!=b:p[a]=b;r+=1
    return r,{v:root(v) for v in V}

def check(G,T):
    V=set(G);U=V-T;es=list(G.edges());m=len(es)
    E={i:(u,v,1,False) for i,(u,v) in enumerate(es)}
    D=distances(V,E);t_edges={i for i,(u,v) in enumerate(es) if u in T and v in T}
    N={x:set(G[x]) for x in U};r,comp=rank(T,[es[i] for i in t_edges]);beta_T=len(t_edges)-r
    optimum=len(t_edges)
    for x,A in N.items():
        omega=max(len(S) for k in range(len(A)+1) for S in combinations(A,k) if all(G.has_edge(u,v) for u,v in combinations(S,2)))
        optimum+=len(A)-omega
    pairs=list(combinations(T,2));best=m+1;cnt=0;tight=0
    # Graph-level classification and exact number of tight F.
    possibilities=1;Qedges=[];good=beta_T==0
    for x,A in N.items():
        by={}
        for v in A:by.setdefault(comp[v],[]).append(v)
        dup=[B for B in by.values() if len(B)>1]
        if len(dup)>1 or (dup and (len(dup[0])!=2 or not G.has_edge(*dup[0]))):good=False
        possibilities*=1 if dup else len(A)
        Qedges.extend((x,z) for z in by)
    Qverts=set(comp.values())|U
    if len(Qedges)!=len(Qverts)-1:good=False
    for mask in range(1<<m):
        F={i for i in range(m) if mask>>i&1}
        H=distances(V,{i:(u,v,1,i in F) for i,(u,v) in enumerate(es)},True)
        semi=all(D[u][v]<H[u][v] for u,v in pairs)
        keep={x:set() for x in U}
        for i,(u,v) in enumerate(es):
            if i in F:continue
            if u in U:keep[u].add(v)
            if v in U:keep[v].add(u)
        local=t_edges<=F and all(all(G.has_edge(a,b) for a,b in combinations(A,2)) for A in keep.values())
        assert semi==local
        if semi:
            cnt+=1;best=min(best,len(F));tight+=len(F)==len(T)-1
            q0=sum(not A for A in keep.values())
            beta_Q=len(F)-len(t_edges)+len(U)-q0-len(Qverts)+1
            assert beta_Q>=0 and len(F)-len(T)+1==beta_T+beta_Q+q0
    assert best==optimum
    assert tight==(possibilities if good else 0),(G.edges(),T,tight,possibilities,good)
    return cnt,tight,1<<m

def run():
    total=[0,0,0,0]
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 2<=n<=6 or not nx.is_connected(G):continue
        V=set(G)
        for k in range(2,n+1):
            for T in combinations(V,k):
                T=set(T)
                if any(u not in T and v not in T for u,v in G.edges()):continue
                a,b,c=check(G,T);total[0]+=1;total[1]+=a;total[2]+=b;total[3]+=c
    print('vertex-cover atlas: (T,G), feasible F, tight F, all F',total)
if __name__=='__main__':run()
