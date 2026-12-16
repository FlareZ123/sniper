#!/usr/bin/env python3
"""Exact reduced phase model for triangle-capped NBRW-gap extremizers."""
from collections import Counter
from fractions import Fraction as Q
from math import lcm
from heapq import heapify, heappop, heappush

def penalty(d):
    return Q((d-2)*(d-3),6*d)

def dp(k):
    """All degree sequences, all rooted positive compositions, exact."""
    assert k>=3
    den=6*k*k*lcm(*range(1,k+1))
    p=[0]*(k+1)
    for d in range(3,k+1):
        p[d]=(d-2)*(d-3)*(den//(6*d))
    c=[2*s*(k-s)*(den//(k*k)) for s in range(k+1)]
    H=[0]*(k+1)
    B=[[None]*(k+1) for _ in range(k+1)]
    B[1][1]=0
    for s in range(2,k+1):
        for r in range(2,s+1):
            B[s][r]=min(H[t]+B[s-t][r-1] for t in range(1,s-r+2))
        if s<k:
            H[s]=min(c[s]+p[r+1]+B[s][r] for r in range(2,s+1))
            B[s][1]=H[s]
    value,r=min((p[r]+B[k][r],r) for r in range(3,k+1))
    return Q(value,den)+1-Q(1,k),r

def high_types(budget=43,lo=2):
    """Sorted lists of d-2 for degrees 4..22; budget <= 43."""
    yield ()
    for a in range(lo,min(20,budget)+1):
        for rest in high_types(budget-a,a):
            yield (a,)+rest

def binary_prefix(k,count):
    """Batch equal-leaf binary Huffman; return cluster counts and integer cost."""
    C=Counter({1:k});W=0
    while count:
        a=min(C);q=min(count,C[a]//2)
        if q:
            C[a]-=2*q
            if not C[a]:del C[a]
            C[2*a]+=q;W+=q*(2*a)*(k-2*a);count-=q
        else:
            assert C[a]==1
            del C[a];b=min(C);C[b]-=1
            if not C[b]:del C[b]
            C[a+b]+=1;W+=(a+b)*(k-a-b);count-=1
        assert len(C)<=3
    return C,W

def huffman(k):
    """All possible optimal degree types, exact fixed-type Huffman cuts."""
    prefix={};best=None;arg=None
    for typ in high_types(min(43,k-2)):
        B=k-3 if not typ else k-2-sum(typ)
        if B<0:continue
        if B not in prefix:prefix[B]=binary_prefix(k,B)
        C,W=prefix[B]
        if typ:
            heap=list(C.elements());heapify(heap)
            for a in typ[:-1]:
                s=sum(heappop(heap) for _ in range(a+1))
                W+=s*(k-s);heappush(heap,s)
            assert len(heap)==typ[-1]+2
        else:assert sum(C.values())==3
        val=sum((penalty(a+2) for a in typ),Q(0))+1-Q(1,k)+Q(2*W,k*k)
        if best is None or val<best:best,arg=val,typ
    return best,arg

def main():
    from time import perf_counter
    start=perf_counter()
    cases=list(range(3,33))+[45,46,48,63,64,65,90,92,96,126,128,130]
    data={}
    for k in cases:
        d,r=dp(k);h,t=huffman(k)
        assert d==h,(k,d,h,t)
        data[k]=d
        if 45<=k<90:print('k',k,'C',d,'high_degrees',[a+2 for a in t],'root',r)
    for k in [45,46,48,63,64,65]:
        assert data[2*k]==data[k]+2-Q(3,2*k),(k,data[k],data[2*k])
    ncases=0
    for k in range(3,101):
        heap=[1]*k;W=0
        for s in range(k-2):
            C,w=binary_prefix(k,s)
            assert C==Counter(heap) and w==W,(k,s,C,w)
            a,b=heappop(heap),heappop(heap)
            W+=(a+b)*(k-a-b);heappush(heap,a+b);ncases+=1
    print('PASS exact DP/Huffman',len(cases),'dyadic identities',6,'binary prefixes',ncases)
    print('seconds',round(perf_counter()-start,2))
if __name__=='__main__':main()
