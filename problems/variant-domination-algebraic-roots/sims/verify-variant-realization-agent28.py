#!/usr/bin/env python3
"""Exact small-graph checks and compressed affine-fill construction."""
from itertools import combinations
from math import comb

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def one_plus(n): return [comb(n,j) for j in range(n+1)]

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a

def rootfloor(m,j):
    lo,hi=0,1
    while hi**j<=m: hi*=2
    while hi-lo>1:
        k=(hi+lo)//2
        if k**j<=m: lo=k
        else: hi=k
    return lo

def affine_blocks(a,M):
    # Block types: (number of cliques, order of each clique, multiplicity).
    # All blocks are joined; within each block the cliques are disjoint.
    desired=mul(a,[1,M]); remain=desired[:]; blocks=[]
    for j in range(len(desired)-1,1,-1):
        m=remain[j]
        if m<=0: return None
        while m:
            q=rootfloor(m,j); t=m//(q**j)
            blocks.append((j,q,t))
            m-=t*q**j
            for i in range(1,j+1): remain[i]-=t*comb(j,i)*q**i
    if remain[1]<4: return None
    blocks.append((1,1,remain[1])); actual=[1]+[0]*(len(desired)-1)
    for j,q,t in blocks:
        for i in range(1,j+1): actual[i]+=t*comb(j,i)*q**i
    assert actual==desired
    return blocks,actual

def construction(p):
    # p ascending, monic, positive on the nonnegative axis.
    assert p[-1]==1 and p[0]>0
    a=p[::-1]; s=0
    while not all(c>0 for c in a): a=mul(a,[1,1]); s+=1
    M=1
    while (res:=affine_blocks(a,M)) is None: M*=2
    blocks,I=res; n=sum(j*q*t for j,q,t in blocks)
    # All cross-block pairs are edges; inside a block only clique pairs.
    m=comb(n,2)-sum(t*comb(j,2)*q*q for j,q,t in blocks)
    assert n==I[1] and n>=len(I)-1 and m>0
    assert I[::-1]==mul(mul(p,one_plus(s)),[M,1])
    # Compressed D=x^a(1+x)^b(x+2)(x+M)p.
    return s,M,n,m,blocks,(n-len(I)+2,s+m+2)

def polys(n,edges):
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v; adj[v]|=1<<u
    dt=[0]*(n+1); dc=dt[:]; di=dt[:]
    for s in range(1,1<<n):
        k=s.bit_count(); closed=all((s>>i)&1 or adj[i]&s for i in range(n))
        if all(adj[i]&s for i in range(n)): dt[k]+=1
        if not closed: continue
        if all(not ((s>>i)&1 and adj[i]&s) for i in range(n)): di[k]+=1
        reached=s&-s
        while True:
            nxt=reached
            for i in range(n):
                if (reached>>i)&1: nxt|=adj[i]&s
            if nxt==reached: break
            reached=nxt
        if reached==s: dc[k]+=1
    return trim(dt),trim(dc),trim(di)

def bipartite(U,E,r):
    m=len(E); N=U+m+2*r
    edges=[(u,c) for u in range(U+r) for c in range(U+r+m,N)]
    edges.extend((u,U+r+i) for i,e in enumerate(E) for u in e)
    T=[0]*(U+1)
    for s in range(1<<U):
        if all(any(s>>u&1 for u in e) for e in E): T[s.bit_count()]+=1
    center=one_plus(r); center[0]=0
    target=mul(mul(center,one_plus(m+r)),T)
    dt,dc,_=polys(N,edges)
    assert dt==target==dc
    adj=[set() for _ in range(N)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    for k in range(r):
        for deleted in combinations(range(N),k):
            alive=set(range(N))-set(deleted); seen={next(iter(alive))}; todo=list(seen)
            while todo:
                for v in (adj[todo.pop()]&alive)-seen: seen.add(v); todo.append(v)
            assert seen==alive
    print('bipartite verified:',U,E,r,N,target)

def threshold(P):
    d=len(P)-1; types=[j for j,c in enumerate(P) for _ in range(c-(j==d))]
    n=d+1+len(types)
    edges=list(combinations(range(d+1,n),2))
    edges += [(d+1+i,v) for i,j in enumerate(types) for v in range(d+1-j)]
    assert polys(n,edges)[2]==[0]+P
    print('threshold verified:',P,n)

if __name__=='__main__':
    for p in ([7,1],[2,-2,1],[1,1,0,1],[1,-1,1],[1],[1,0,0,0,1]):
        s,M,n,m,blocks,powers=construction(p)
        print('exact factor construction:',p,'s,M,n,m=',s,M,n,m,'blocks=',blocks,'exponents=',powers)
    bipartite(3,[(0,1),(1,2),(0,2)],2)
    bipartite(4,[(0,1,2),(1,2,3)],3)
    bipartite(3,[(0,1,2)],3)
    for p in ([1],[2],[1,0,3],[2,1,1],[3,0,1,2]): threshold(p)
