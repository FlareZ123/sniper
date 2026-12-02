#!/usr/bin/env python3
"""Exact regression for the rank bound and equality certificate (NetworkX atlas).
Run: python3 semicut_rank_agent50.py
Integer edge lengths in randomized multigraph tests; no floating point.
"""
from itertools import combinations
from heapq import heappop, heappush
from random import Random
import networkx as nx

INF=10**12

def distances(V,E,skip=False):
    A={v:[] for v in V}
    for i,(u,v,w,f) in E.items():
        if skip and f: continue
        A[u].append((v,w)); A[v].append((u,w))
    D={}
    for s in V:
        d=dict.fromkeys(V,INF);d[s]=0;Q=[(0,s)]
        while Q:
            x,u=heappop(Q)
            if x!=d[u]:continue
            for v,w in A[u]:
                if x+w<d[v]:d[v]=x+w;heappush(Q,(x+w,v))
        D[s]=d
    return D

def basis(V,E):
    p={v:v for v in V}; B=set()
    def root(v):
        while p[v]!=v:v=p[v]
        return v
    for i,(u,v,w,f) in E.items():
        if not f:continue
        a,b=root(u),root(v)
        if a!=b:p[a]=b;B.add(i)
    C={}
    for v in V:C.setdefault(root(v),set()).add(v)
    return B,list(C.values())

def check_reduction(V,E,T,B,rng=None):
    # Track original IDs and tree edges used to join vertex fibers.
    orig=E; OT=T; V=set(V);E=dict(E);T=set(T); chosen=set()
    while len(T)>1:
        oldr=len(basis(V,E)[0]);assert oldr==len(T)-1
        Fends={x for u,v,w,f in E.values() if f for x in (u,v)}
        clean=sorted(T-Fends)
        if clean:
            t=rng.choice(clean) if rng else clean[0]
            eps=min(w for u,v,w,f in E.values() if t in (u,v))
            W={t};star={}
            for i,(u,v,w,f) in E.items():
                if t in (u,v) and w==eps:
                    q=v if u==t else u;W.add(q);star[q]=i
            assert T&W=={t}
            chosen.update(star.values())
            E={i:(u,v,w-eps if t in (u,v) else w,f) for i,(u,v,w,f) in E.items()}
            kdrop=0
        else:
            pure=[C for C in basis(V,E)[1] if len(C)>1 and C<=T]
            assert pure
            W=rng.choice(pure) if rng else pure[0];t=min(W);kdrop=len(W)-1
            bb={i for i,(u,v,w,f) in E.items() if f and u in W and v in W and i in B}
            assert len(bb)==kdrop;chosen.update(bb)
        T=(T-W)|{t};V=(V-W)|{t}
        E2={}
        for i,(u,v,w,f) in E.items():
            a=t if u in W else u;b=t if v in W else v
            if a!=b:
                assert w>0;E2[i]=(a,b,w,f)
        E=E2
        assert len(basis(V,E)[0])==oldr-kdrop
        D,H=distances(V,E),distances(V,E,True)
        assert all(D[a][b]<H[a][b] for a,b in combinations(T,2))
    assert not any(f for u,v,w,f in E.values())
    assert {i for i in chosen if orig[i][3]}==B
    vertices={x for i in chosen for x in orig[i][:2]}|OT
    assert len(chosen)==len(vertices)-1
    S={i:(u,v,w,False) for i,(u,v,w,f) in orig.items() if i in chosen}
    D=distances(vertices,S);assert all(D[a][b]<INF for a,b in combinations(vertices,2))
    H=distances(vertices,{i:e for i,e in S.items() if i not in B})
    assert all(H[a][b]==INF for a,b in combinations(OT,2))

def connected_criterion(V,E,T,H,ports):
    # Each terminal has a distinct unique nearest marked endpoint in the clean metric.
    nearest={};radius={}
    for t in T:
        r=min(H[t][v] for v in ports)
        if r==INF:return False
        a=[v for v in ports if H[t][v]==r]
        if len(a)!=1:return False
        nearest[t]=a[0];radius[t]=r
    if len(set(nearest.values()))!=len(T):return False
    Df=distances(ports,{i:e for i,e in E.items() if e[3]})
    return all(H[t][u]>radius[t]+radius[u]+Df[nearest[t]][nearest[u]] for t,u in combinations(T,2))

def run():
    rng=Random(20261202);counts=[0,0,0,0,0,0]
    def test(V,E,all_t=True):
        D,H=distances(V,E),distances(V,E,True); B,C=basis(V,E);r=len(B)
        ports={x for u,v,w,f in E.values() if f for x in (u,v)}
        conn=bool(ports) and len(ports)==r+1
        if all_t:
            ts=(set(t) for k in range(2,len(V)+1) for t in combinations(sorted(V),k))
        else:
            ts=[set(rng.sample(sorted(V),rng.randint(2,len(V)))) for _ in range(4)]
        counts[0]+=1
        for T in ts:
            semi=all(D[a][b]<H[a][b] for a,b in combinations(T,2))
            if semi:
                counts[1]+=1;assert r>=len(T)-1
                if r==len(T)-1:
                    counts[2]+=1;check_reduction(V,E,T,B,rng)
                    if len(B)==sum(f for u,v,w,f in E.values()):counts[3]+=1
                    # Independent randomly ordered basis.
                    ids=list(E);rng.shuffle(ids);B2,_=basis(V,{i:E[i] for i in ids})
                    check_reduction(V,E,T,B2,rng)
            if conn and r==len(T)-1:
                counts[4]+=1
                assert connected_criterion(V,E,T,H,ports)==semi,(V,E,T,semi)
                if semi:counts[5]+=1
    for G in nx.graph_atlas_g():
        n=len(G)
        if not 2<=n<=6 or not nx.is_connected(G):continue
        es=list(G.edges());V=set(G)
        for mask in range(1<<len(es)):
            test(V,{i:(u,v,1,bool(mask>>i&1)) for i,(u,v) in enumerate(es)})
    print('atlas [marked graphs, semi, rank tight, size tight, connected iff tests, connected tight]',counts,flush=True)
    before=counts[:]
    for _ in range(10000):
        n=rng.randrange(2,9);V=set(range(n));es=[]
        for v in range(1,n):es.append((v,rng.randrange(v),rng.randrange(1,10),rng.random()<.5))
        for j in range(rng.randrange(0,n*2)):
            u,v=rng.sample(range(n),2);es.append((u,v,rng.randrange(1,10),rng.random()<.5))
        test(V,dict(enumerate(es)),False)
    print('weighted multigraphs', [a-b for a,b in zip(counts,before)],flush=True)
    # Explicit nonexistence of a single tree simultaneously improving all pairs.
    es=[(0,1),(0,4),(1,4),(2,3),(2,4),(3,4)];V=set(range(5));T={0,1,2}
    E={i:(u,v,1,i in (0,4)) for i,(u,v) in enumerate(es)}
    D,H=distances(V,E),distances(V,E,True)
    assert all(D[a][b]<H[a][b] for a,b in combinations(T,2))
    for ids in combinations(E,4):
        S={i:E[i] for i in ids};d=distances(V,S)
        if all(d[0][v]<INF for v in V):
            assert not all(d[a][b]<H[a][b] for a,b in combinations(T,2))
    print('counterexample PASS')
if __name__=='__main__':run()
