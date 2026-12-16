#!/usr/bin/env python3
"""Exact all-star cographic SZF classification and diagnostic.
Graph H simple connected; M=M(H)*. Each vertex star must be circuit-flat.
Uses networkx only for atlas/planarity/vertex connectivity, not the proof.
"""
from itertools import combinations
import networkx as nx

def components(n,E,keep):
    p=list(range(n))
    def root(a):
        while p[a]!=a:a=p[a]
        return a
    for i in keep:
        a,b=E[i];p[root(a)]=root(b)
    return [root(i) for i in range(n)]

def flat_bonds(n,E):
    m=len(E);all_e=set(range(m));out=set()
    for mask in range(1,1<<(n-1)):
        X={v for v in range(n) if mask>>v&1};Y=set(range(n))-X
        cut=frozenset(i for i,(u,v) in enumerate(E) if (u in X)!=(v in X))
        keep=all_e-cut;cc=components(n,E,keep)
        if len(set(cc))!=2:continue
        if any(len(set(components(n,E,keep-{i})))>2 for i in keep):continue
        out.add(cut)
    return out

def hamilton_cycles(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    def go(path,used):
        if len(path)==n:
            if 0 in adj[path[-1]] and path[1]<path[-1]:yield tuple(path)
            return
        for v in sorted(adj[path[-1]]-used):yield from go(path+[v],used|{v})
    yield from go([0],{0})

def rows(n,E,S,kind,k):
    m=len(E);ix={frozenset(e):i for i,e in enumerate(E)}
    ring=[ix[frozenset((S[i],S[(i+1)%n]))] for i in range(n)]
    p=lambda i:(k-i)%n if kind=='reflection' else (i+k)%n
    r={v:ring[p(i)] for i,v in enumerate(S)}
    assert len(set(r.values()))==n
    out=[]
    for u,v in E:
        removed={r[u],r[v]};assert len(removed)==2
        cc=components(n,E,set(ring)-removed);assert len(set(cc))==2
        out.append(frozenset(i for i,(a,b) in enumerate(E) if cc[a]!=cc[b]))
    assert all(out[r[v]]==frozenset(i for i,e in enumerate(E) if v in e) for v in range(n))
    assert all(i in out[j] for i,R in enumerate(out) for j in R)
    for R in out:
        cc=components(n,E,set(range(m))-R)
        assert len(set(cc))==2 and all(cc[u]!=cc[v] for j,(u,v) in enumerate(E) if j in R)
    return out

def classify(n,E):
    C=flat_bonds(n,E);m=len(E)
    stars={frozenset(i for i,e in enumerate(E) if v in e) for v in range(n)}
    assert len(stars)==n and stars<=C
    if len(C)>m:return None,'count',len(C),0
    hams=0
    for S in hamilton_cycles(n,E):
        hams+=1
        types=[('reflection',a) for a in range(n)]
        if n%2:types.append(('halfturn',(n-1)//2))
        for kind,k in types:
            R=rows(n,E,S,kind,k)
            if C<=set(R):return (S,kind,k,R),'yes',len(C),hams
    return None,'hamilton' if not hams else 'coverage',len(C),hams

def exact(n,E):
    # Independent exhaustive mandatory-row assignment, no Hamiltonian restriction.
    m=len(E);C=list(flat_bonds(n,E));s=m-len(C)
    if s<0:return False
    M=[sum(1<<j for j in c) for c in C];allbits=(1<<m)-1
    inc=[sum((x>>u)&1 for x in M) for u in range(m)]
    cand=[{u for u in range(m) if inc[u]<=len(c)<=inc[u]+s} for c in C]
    def cyclic_part(R):
        keep={u for u in range(m) if not (R>>u)&1};cc=components(n,E,keep)
        return sum(1<<i for i,(a,b) in enumerate(E) if cc[a]!=cc[b])
    def finish(A):
        R=[None]*m;used=set(A.values());free=set(range(m))-used
        for j,u in A.items():R[u]=M[j]
        fmask=sum(1<<u for u in free)
        for u in free:R[u]=fmask|sum(1<<v for v in used if (R[v]>>u)&1)
        while True:
            change=False
            for u in range(m):
                bad=R[u]^cyclic_part(R[u])
                for v in range(m):
                    if (bad>>v)&1:
                        if u in used or v in used:return False
                        R[u]&=~(1<<v);R[v]&=~(1<<u);change=True
            if not change:return True
    def dfs(A,used,K):
        if len(A)==len(C):return finish(A)
        j=min((j for j in range(len(C)) if j not in A),key=lambda j:len(K[j]-used))
        for u in K[j]-used:
            N=list(K);good=True
            for i in range(len(C)):
                if i==j or i in A:continue
                N[i]={v for v in N[i] if v!=u and ((M[j]>>v)&1)==((M[i]>>u)&1)}
                if not N[i]-used:good=False;break
            if good:
                A[j]=u
                if dfs(A,used|{u},N):return True
                del A[j]
        return False
    return dfs({},set(),cand)

if __name__=='__main__':
    from collections import Counter
    stat=Counter();examples={};test=0
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<4 or nx.node_connectivity(G)<3:continue
        E=list(G.edges());v,reason,c,h=classify(n,E);pl=nx.check_planarity(G)[0]
        stat[(n,pl,reason)]+=1
        examples.setdefault((pl,reason),(n,E,c,h))
        if n<=6:
            assert bool(v)==exact(n,E),(E,reason);test+=1
    print('atlas results',dict(stat),flush=True)
    print('independent exact crosschecks',test,flush=True)
    print('examples',examples,flush=True)
