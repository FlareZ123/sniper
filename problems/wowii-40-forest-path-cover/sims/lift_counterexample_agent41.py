#!/usr/bin/env python3
"""Exact twin-class and explicit path certificates for the LIFT-A counterfamily.
No external dependencies. Profiles enumerate all induced subsets up to graph
isomorphism within five independent twin classes; no floating-point arithmetic.
"""
from itertools import product
import sys

# D_A, D_C, R_A, R_C, T. B is the first four groups.
PAIRS = ((0,1),(0,3),(1,2),(0,4),(1,4))

def graph(sizes):
    groups=[]; adj=[]
    for size in sizes:
        groups.append(list(range(len(adj),len(adj)+size)))
        adj.extend(set() for _ in range(size))
    for i,j in PAIRS:
        for a in groups[i]:
            for b in groups[j]:
                adj[a].add(b);adj[b].add(a)
    return groups,adj

def properties(adj):
    unseen=set(range(len(adj)));forest=bip=True
    while unseen:
        v=unseen.pop();stack=[v];color={v:0};edges=0
        while stack:
            u=stack.pop();edges+=len(adj[u])
            for w in adj[u]:
                if w not in color:
                    color[w]=1-color[u];unseen.remove(w);stack.append(w)
                elif color[w]==color[u]:bip=False
        forest &= edges//2==len(color)-1
    return forest,bip

def maxima(sizes):
    f=b=0;best_b=[];count=0
    for prof in product(*(range(s+1) for s in sizes)):
        _,adj=graph(prof);nf,nb=properties(adj);total=sum(prof);count+=1
        if nf:f=max(f,total)
        if nb:
            if total>b:b=total;best_b=[]
            if total==b:best_b.append(prof)
    return f,b,best_b,count

def witness(m,k):
    assert m>=k>=4
    sizes=(m,m,m-1,m-1,k)
    groups,adj=graph(sizes)
    fB,bB,_,cB=maxima(sizes[:-1]+(0,))
    fG,bG,bs,cG=maxima(sizes)
    nB=sum(sizes[:-1]);nG=sum(sizes)
    assert fB==2*m and bB==nB and nB-fB==2*m-2
    assert fG==2*m+k-1 and nG-fG==2*m-1
    assert bG==nB and nG-bG==k
    if k<m:assert bs==[sizes[:-1]+(0,)]
    # Two vertex-disjoint paths, each with 2m edges, use four distinct T's.
    D0,D1,R0,R1,T=groups
    def path(D,R,t0,t1):
        out=[t0]
        for i,d in enumerate(D):
            out.append(d)
            if i<len(R):out.append(R[i])
        return out+[t1]
    paths=[path(D0,R1,T[0],T[1]),path(D1,R0,T[2],T[3])]
    vertices=[u for P in paths for u in P]
    assert len(set(vertices))==len(vertices)
    assert all(v in adj[u] for P in paths for u,v in zip(P,P[1:]))
    assert all(len(P)-1==2*m for P in paths)
    cover=set(D0+D1)
    assert all(u in cover or v in cover for u in range(nG) for v in adj[u])
    ell=sum(len(P)-1 for P in paths)
    assert ell==2*len(cover)==4*m
    lift=2*(nB-fB)+k+1
    assert lift-ell==k-3>0
    assert ell+k-(2*(nG-fG)+1)==k+1
    print(f'm={m} k={k} n={nG} fB={fB} tauB={nB-fB} tauG={nG-fG} oct={k} ell={ell} lift={lift} deficiency={lift-ell} uniqueT={len(bs)==1} profiles={cB+cG}')
    return paths

if __name__=='__main__':
    tests=[(4,4),(5,4),(6,4),(6,5),(7,6),(8,7),(10,4)] if len(sys.argv)==1 else [(int(sys.argv[1]),int(sys.argv[2]))]
    for m,k in tests:witness(m,k)
