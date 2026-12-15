#!/usr/bin/env python3
"""Exact small instances of the tight-support classification and hashing lemma."""
from itertools import product
from fractions import Fraction
from collections import Counter
from math import isqrt, ceil, log
import random


def rank(mat, p=None):
    """Row rank over Q, or F_p if p is given."""
    if not mat: return 0
    a = [[Fraction(x) for x in row] if p is None else [x % p for x in row] for row in mat]
    h, w = len(a), len(a[0]); r = 0
    for j in range(w):
        i = next((i for i in range(r,h) if a[i][j]),None)
        if i is None: continue
        a[r],a[i] = a[i],a[r]
        v = a[r][j]
        a[r] = [x/v for x in a[r]] if p is None else [x*pow(v,-1,p)%p for x in a[r]]
        for k in range(h):
            if k != r and a[k][j]:
                v = a[k][j]
                a[k] = [x-v*y for x,y in zip(a[k],a[r])] if p is None else [(x-v*y)%p for x,y in zip(a[k],a[r])]
        r += 1
        if r == h: break
    return r


def rref_nullspace(mat, w):
    a=[[Fraction(x) for x in row] for row in mat]; r=0; piv=[]
    for j in range(w):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None: continue
        a[r],a[i]=a[i],a[r]; v=a[r][j]; a[r]=[x/v for x in a[r]]
        for k in range(len(a)):
            if k!=r and a[k][j]:
                v=a[k][j];a[k]=[x-v*y for x,y in zip(a[k],a[r])]
        piv.append(j);r+=1
        if r==len(a):break
    out=[]
    for j in range(w):
        if j in piv:continue
        x=[Fraction(0)]*w;x[j]=1
        for i,k in enumerate(piv):x[k]=-a[i][j]
        out.append(x)
    return out


def classification(p,r):
    V=list(product(range(p),repeat=r)); q=len(V); idx={x:i for i,x in enumerate(V)}
    add=lambda x,d,k=1:tuple((a+k*b)%p for a,b in zip(x,d))
    allrows=[]
    for d in V[1:]:
        rows=[]
        for x in V:
            row=[0]*(2*q);y=add(x,d);z=add(x,d,2)
            row[idx[x]]+=1;row[idx[z]]-=1;row[q+idx[y]]+=1;row[q+idx[z]]-=1
            rows.append(row)
        allrows.append(rows)
    good_values=[tuple(sum(a*b for a,b in zip(ell,d))%p for d in V) for ell in V]
    count=0
    for mask in range(1<<(q-1)):
        inds=[0]+[j+1 for j in range(q-1) if mask>>j&1]
        good=[ell for ell,vals in zip(V,good_values) if len({vals[j] for j in inds})<=2]
        predicted=rank(good,p)==r
        mat=[row for j in inds[1:] for row in allrows[j-1]]
        N=rref_nullspace(mat,2*q)
        # A finite union of proper linear subspaces cannot cover a Q-vector space.
        signatures=[{tuple(v[i] for v in N) for i in range(q)},
                    {tuple(v[q+i] for v in N) for i in range(q)},
                    {tuple(-v[i]-v[q+i] for v in N) for i in range(q)}]
        actual=all(len(s)==q for s in signatures)
        assert predicted==actual,(p,r,inds,predicted,actual)
        count+=actual
    print('tight classification',p,r,'checked',1<<(q-1),'tight',count,flush=True)


def prime_above(n):
    m=n+1
    while True:
        if m>1 and all(m%d for d in range(2,isqrt(m)+1)):return m
        m+=1


def apfree(M):
    best=[]
    for k in range(1,1+int(log(M,2))):
        L=1
        while (2*(L+1))**k<M//2:L+=1
        if L<2:continue
        buckets={}
        for x in product(range(L),repeat=k):
            buckets.setdefault(sum(t*t for t in x),[]).append(sum(t*(2*L)**i for i,t in enumerate(x)))
        B=max(buckets.values(),key=len)
        if len(B)>len(best):best=B
    B=set(best or [0]);assert all((2*b-a)%M not in B for a in B for b in B if a!=b)
    return B


def hashing(p,r,n,S):
    V=list(product(range(p),repeat=r));q=len(V);D=len(S)**n
    wts={x:tuple(sum(v*(2*p)**i for i,v in enumerate(vals)) for vals in
                [x,tuple(-(t+(t-1)%p) for t in x),tuple((t-1)%p for t in x)]) for x in V}
    for i in range(3):assert len({v[i] for v in wts.values()})==q
    add=lambda x,d,k=1:tuple((a+k*b)%p for a,b in zip(x,d))
    for x,d in product(V,S):assert wts[x][0]+wts[add(x,d)][1]+wts[add(x,d,2)][2]==0
    M=prime_above(max(12*D,4*max(abs(v) for x in wts.values() for v in x)))
    B=apfree(M);F=list(product(V,repeat=n));idx={x:i for i,x in enumerate(F)}
    edges=[]
    for i,x in enumerate(F):
        for d in product(S,repeat=n):
            y=tuple(add(a,b) for a,b in zip(x,d));z=tuple(add(a,b,2) for a,b in zip(x,d))
            edges.append((i,idx[y],idx[z]))
    assert len(edges)==q**n*D
    rng=random.Random(62);best=[]
    for trial in range(16):
        w=[rng.randrange(M) for _ in range(n)];u,v=[rng.randrange(M) for _ in range(2)]
        H=[[],[],[]]
        for x in F:
            a,b,c=(sum(t*wts[s][j] for t,s in zip(w,x)) for j in range(3))
            H[0].append((u+a)%M);H[1].append((v+b)%M);H[2].append((u+v-c)*pow(2,-1,M)%M)
        good=[e for e in edges if all(H[j][e[j]] in B for j in range(3))]
        counts=[Counter(e[j] for e in good) for j in range(3)]
        iso=[e for e in good if all(counts[j][e[j]]==1 for j in range(3))]
        if len(iso)>len(best):best=iso
    parts=[{e[j] for e in best} for j in range(3)]
    assert all(len(s)==len(best) for s in parts)
    # Independently recompute all edges induced by the retained vertex sets.
    induced=[]
    for i,j in product(parts[0],parts[1]):
        x,y=F[i],F[j];d=tuple(add(b,a,-1) for a,b in zip(x,y))
        if all(a in S for a in d):
            z=tuple(add(a,b,2) for a,b in zip(x,d))
            k=idx[z]
            if k in parts[2]:induced.append((i,j,k))
    assert set(induced)==set(best) and best
    print('hashing',p,r,n,'D',D,'M',M,'B',len(B),'induced matching',len(best),flush=True)

if __name__=='__main__':
    for p,r in [(3,1),(5,1),(7,1),(3,2)]:classification(p,r)
    hashing(3,1,6,[(0,),(1,)])
    hashing(3,2,3,list(product(range(2),repeat=2)))
