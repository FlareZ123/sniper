#!/usr/bin/env python3
"""Exact rational packing bounds for four-rainbow total domination counterexamples.
No external dependencies. Python >=3.8, run without -O.
"""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod, ceil
import sys

@lru_cache(None)
def partitions(n,lo=1):
    if n==0: return ((),)
    return tuple((i,)+p for i in range(lo,n+1) for p in partitions(n-i,i))

@lru_cache(None)
def colors(c,d,a,iso):
    # c star components, d vertices beyond two per star (including isolates).
    if c+d<a or 2*c+d==0: return ()
    out=[]
    for i in range(d+1 if iso else 1):
        for p in partitions(d-i):
            if len(p)<=c:
                out.append(((2,)*(c-len(p))+tuple(x+2 for x in p),i))
    return tuple(out)

def exceptions(W):
    """All profiles for which selecting a full color and the other star centers fails."""
    q=4*W//7;out=[]
    for M in range(W+1):
        if M==1 or W-M<4:continue
        S=W-M
        for h in range((M+3)//4,M//2+1):
            for d in range(S+1):
                if (S-d)%2:continue
                c=(S-d)//2;a=q+1-h-c
                if 4*a>S-c:continue
                P=sorted((p,ci,di) for ci in range(c+1) for di in range(d+1)
                         for p in colors(ci,di,a,h>0))
                def go(start,cr,dr,chosen):
                    if len(chosen)==4:
                        if cr==0 and dr==0:out.append((M,h,tuple(chosen)))
                        return
                    for j in range(start,len(P)):
                        p,ci,di=P[j]
                        if ci<=cr and di<=dr:go(j,cr-ci,dr-di,chosen+[p])
                go(0,c,d,[])
    assert len(set(out))==len(out)
    return out

def compositions(n,k):
    if k==1:
        yield (n,);return
    for i in range(n+1):
        for x in compositions(n-i,k-1):yield (i,)+x

@lru_cache(None)
def local(p,i):
    """(omitted count, probabilities for vertex orbits) in one color."""
    opts=[]
    for s,m in sorted(Counter(p).items()):
        if s==2:opts.append([(j,(F(j,2*m),)) for j in range(m+1)])
        else:
            # Star omitted set: empty, center-only, or j leaves (1<=j<s).
            opts.append([(a[1]+sum(j*a[j+1] for j in range(1,s)),
                           (F(a[1],m),F(sum(j*a[j+1] for j in range(1,s)),(s-1)*m)))
                          for a in compositions(m,s+1)])
    if i:opts.append([(j,(F(j,i),)) for j in range(i+1)])
    return tuple((sum(x[0] for x in z),sum((x[1] for x in z),())) for z in product(*opts))

def matrix(W,M,h,P):
    K=W-M-(4*W//7-h)
    L=[local(p,i) for p,i in P]
    types=list(product(*[range(len(z[0][1])) for z in L]))
    cand=[z for z in product(*L) if sum(x[0] for x in z)==K]
    assert cand
    # Each column is a product distribution on four independent color orbits.
    # Each row is the probability that a fixed empty-neighborhood type is missed.
    cols=tuple(dict.fromkeys(tuple(prod(z[i][1][t[i]] for i in range(4)) for t in types) for z in cand))
    assert all(any(c) for c in cols)
    return cols

def pack(cols,threshold):
    """Produce nonnegative rational weights of total >threshold with A w<=1.
    Exact primal simplex, slack start, Bland's rule. Verify returned certificate
    from the original matrix (not from the final tableau).
    """
    n=len(cols);m=len(cols[0]);N=n+m
    tab=[[c[i] for c in cols]+[F(i==j) for j in range(m)]+[F(1)] for i in range(m)]
    cost=[F(1)]*n+[F(0)]*m+[F(0)]
    basis=list(range(n,N));pivots=0
    while cost[-1]<=threshold:
        j=next((j for j in range(N) if cost[j]>0),None)
        assert j is not None, ('no feasible packing above threshold',cost[-1],threshold)
        eligible=[i for i in range(m) if tab[i][j]>0]
        assert eligible
        k=min(eligible,key=lambda i:(tab[i][-1]/tab[i][j],basis[i]))
        p=tab[k][j];tab[k]=row=[x/p for x in tab[k]];basis[k]=j
        nz=[(l,x) for l,x in enumerate(row[:-1]) if x]
        for i,r in enumerate(tab):
            if i==k:continue
            v=r[j]
            if v:
                for l,x in nz:r[l]-=v*x
                r[-1]-=v*row[-1]
        v=cost[j]
        for l,x in nz:cost[l]-=v*x
        cost[-1]+=v*row[-1]
        pivots+=1
    w={j:tab[i][-1] for i,j in enumerate(basis) if j<n and tab[i][-1]}
    assert all(x>0 for x in w.values())
    total=sum(w.values());assert total==cost[-1] and total>threshold
    assert all(sum(x*cols[j][i] for j,x in w.items())<=1 for i in range(m))
    return total,pivots,len(w)

def main():
    assert __debug__
    expected=(0,0,0,0,0,0,0,1,0,2,0,4,0,0,1,1,4,2,11,4,0,9,1,23,4,51,11,4,27,10,70,25,165,55,11,120,28,271,74,590)
    counts=[];total_pivots=0
    for W in range(1,41):
        ee=exceptions(W);assert len(ee)==expected[W-1]
        smallest=1000;cnt=0
        for M,h,P in ee:
            if W<=16 or W in (18,21):continue
            threshold=23 if W==17 or (W==19 and M>0) else (42 if W==19 else 47)-(W-M+h)
            cols=matrix(W,M,h,P)
            total,pivots,nw=pack(cols,threshold)
            cnt+=1;total_pivots+=pivots
            order=W-M+h+ceil(total);smallest=min(smallest,order)
            assert (ceil(total)>=24 if W==17 or (W==19 and M>0) else order>=(43 if W==19 else 48))
        counts.append(cnt)
        print('W=%2d profiles=%3d packings=%3d min_order_bound=%s'%(W,len(ee),cnt,smallest if cnt else '-'),flush=True)
    print('PASS: %d profiles, %d exact packing certificates, %d rational simplex pivots'%(sum(expected),sum(counts),total_pivots),flush=True)

if __name__=='__main__':main()
