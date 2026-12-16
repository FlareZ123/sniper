#!/usr/bin/env python3
"""Finite checks of the hitting-set and positive-offset constructions."""
from itertools import combinations, product
from math import isqrt, comb
from random import Random
from dd2_vertex_cover_agent18 import cert_vc


def new(g):
    g.append(set()); return len(g)-1


def connect(g,u,v):
    g[u].add(v); g[v].add(u)


def hitting_graph(m, edges):
    g=[set() for _ in range(m+1)]; A=set(range(m+1)); s=m
    for _ in range(2):
        u=new(g); connect(g,s,u)
        u=new(g)
        for v in A: connect(g,u,v)
    for E in edges:
        assert len(E)>=2
        for _ in range(m+1):
            b=new(g)
            for v in E: connect(g,v,b)
    return g,A,s


def pad(g,A,e,s):
    if e==0: return
    r=1+isqrt(e+1); d=r-1
    q,rem=divmod(e+1,d)
    t=[q+1]*rem+[q]*(d-rem)
    t=[max(t)]+t
    L=sum(t); assert L-max(t)-1==e and min(t)>=1
    hubs=[new(g) for _ in range(r)]; A.update(hubs)
    first=None
    for h,k in zip(hubs,t):
        for _ in range(k):
            leaf=new(g); A.add(leaf); w=new(g); connect(g,w,leaf); connect(g,w,h)
            if first is None: first=w
    M=r+L+1
    for u,v in combinations(hubs,2):
        for _ in range(M):
            b=new(g); connect(g,u,b); connect(g,v,b)
    connect(g,s,first)


def hs(m,edges):
    return min(k for k in range(m+1) if any(all(set(X)&E for E in edges) for X in combinations(range(m),k)))


def codes_to_edges(n, p, r, t, clauses):
    """Signed 1-based literals; p-bit blocks, unused trailing variables are free."""
    assert comb(r,t)>=2**p and r-t>=2
    l=(n+p-1)//p; m=l*r; k=l*t
    codes=[set(c) for c in combinations(range(r),t)][:2**p]
    all_codes=list(map(set,combinations(range(r),t))); E=[]
    blocks=[set(range(i*r,(i+1)*r)) for i in range(l)]
    for i,B in enumerate(blocks):
        E.extend(map(set, combinations(B,r-t+1)))
        for c in all_codes[2**p:]:
            E.append(B-{i*r+j for j in c})
    for clause in clauses:
        involved=sorted({(abs(v)-1)//p for v in clause})
        for tup in product(range(2**p),repeat=len(involved)):
            vals=dict(zip(involved,tup))
            if any(bool(vals[(abs(v)-1)//p]>>((abs(v)-1)%p)&1)==(v>0) for v in clause): continue
            E.append(set.union(*(blocks[i]-{i*r+j for j in codes[vals[i]]} for i in involved)))
    return m,k,E


def verify():
    rng=Random(18); count=0
    for m in range(2,8):
        for _ in range(12):
            E=[set(rng.sample(range(m),rng.randrange(2,m+1))) for _ in range(rng.randrange(1,8))]
            tau=hs(m,E); g,A,s=hitting_graph(m,E); value=1+min(m,tau+1)
            assert cert_vc(g,A)==value
            for e in range(1, min(5,m)+1):
                g2=[set(x) for x in g]; A2=set(A); pad(g2,A2,e,s)
                assert cert_vc(g2,A2)==value+(len(A2)-len(A))+e
                assert len(A2)<=len(g2)-len(A2)
                assert all(len(g2[v])>=2 or (len(g2[v])==1 and any(len(g2[w])>=2 for w in g2[v])) for v in range(len(g2)))
                # DD2 recognition via each weak support having a non-leaf, non-support neighbor.
                leaves={v for v in range(len(g2)) if len(g2[v])==1}
                S=set.union(*(g2[v] for v in leaves))
                assert all(len(g2[w]&leaves)!=1 or g2[w]-(leaves|S) for w in S)
                count+=1
    print('positive-offset and connected hitting-set instances',count,'PASS')
    count=0
    for n in range(2,5):
        for _ in range(30):
            clauses=[[(v+1)*(1 if rng.randrange(2) else -1) for v in rng.sample(range(n),rng.randrange(1,n+1))] for j in range(rng.randrange(1,9))]
            sat=any(all(any(bool(x>>(abs(v)-1)&1)==(v>0) for v in c) for x in range(1<<n))
            m,k,E=codes_to_edges(n,2,4,2,clauses); tau=hs(m,E)
            assert tau>=k and (tau==k)==sat
            count+=1
    print('constant-weight code reductions',count,'PASS')


if __name__=='__main__': verify()
