#!/usr/bin/env python3
"""Exact test of first-coefficient fixed-t criterion, with random simple linear matroids.
Ranks enumerated over F_3 or F_5; all Tutte coefficients evaluated over Q.
"""
from itertools import combinations
from fractions import Fraction as Q
from math import comb
from random import Random
import sys
rng=Random(12020261212)
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def ranks(points,q):
    n=len(points); bases=[() for _ in range(1<<n)]; out=[0]*(1<<n)
    for mask in range(1,1<<n):
        l=mask&-mask; idx=l.bit_length()-1
        basis=bases[mask^l]; v=list(points[idx]);
        for p,row in basis:
            if v[p]:
                b=v[p]; v=[(a-b*c)%q for a,c in zip(v,row)]
        if any(v):
            p=next(i for i,a in enumerate(v) if a); u=pow(v[p],-1,q)
            row=tuple(a*u%q for a in v); basis=tuple(sorted(basis+((p,row),)))
        bases[mask]=basis;out[mask]=len(basis)
    return out

def polynomial(rank,n):
    r=rank[-1]; hist={}
    for i,rr in enumerate(rank):
        d=r-rr;j=i.bit_count()-rr
        hist[d,j]=hist.get((d,j),0)+1
    g=min(i.bit_count() for i,rr in enumerate(rank) if i.bit_count()>rr) if r<n else r+1
    if g>r:return None
    c=sum(1 for i,rr in enumerate(rank) if i.bit_count()==g and rr==g-1)
    d=g-1;flats=set()
    for I in combinations(range(n),d):
        mask=sum(1<<i for i in I)
        flat=sum(1<<i for i in range(n) if rank[mask|(1<<i)]==d)
        flats.add(flat)
    hs=[f.bit_count() for f in flats if f.bit_count()>=g]
    return r,g,c,hs,hist

def verify(r,g,c,hs,hist,n,nums=range(16),den=16):
    m=n-r;s=min(c,m);b=sum(C(h-1,g-1) for h in hs)
    for num in nums:
        t=Q(num,den);p=1-t
        F=sum(sum(C(h-j-1,g-1)*t**j for j in range(h-g+1)) for h in hs)
        a=[Q(0)]*(r+1)
        for (d,j),v in hist.items():
            w=v*(-p)**j
            for k in range(d+1):a[k]+=w*C(d,k)*(-1)**(d-k)
        def bound(k):
            l=r-k-g+2
            sigma=(t if k==r-g+1 else 1 if k==r-g+2 else 0) if c>=m else 0
            return C(n-k-1,r-k)-C(n-k-g+1,l)+C(n-c-k-g+1,l)+t*(C(n-k-g,l)-C(n-c-k-g,l))+sigma
        assert a[r-g+1]==C(m+g-2,g-1)-p*F, (r,g,c,hs,t,a)
        crit=F>=s or t==1
        bad=[k for k in range(r+1) if a[k]>bound(k)]
        if (not bad)!=crit:
            return (t,F,b,s,bad,a,[bound(k) for k in range(r+1)])
    return None

def main(N=2000):
    cases=0;paving=0;exc=0
    for z in range(N):
        q=rng.choice([3,5]);r=rng.randint(3,6);n=rng.randint(r+1,13)
        points=[tuple(int(i==j) for i in range(r)) for j in range(r)]
        if n>=r+2:
            points += [(1,1)+(0,)*(r-2),(1,2)+(0,)*(r-2)]
        while len(points)<n:
            dim=rng.choice([r,r,max(2,r-1),2]);v=[rng.randrange(q) for _ in range(dim)]+[0]*(r-dim)
            if not any(v):continue
            u=pow(next(a for a in v if a),-1,q);v=tuple(a*u%q for a in v)
            if v not in points:points.append(v)
        rank=ranks(points,q);data=polynomial(rank,n)
        if data is None:continue
        rr,g,c,hs,hist=data
        if sum(C(h-1,g-1) for h in hs)>=min(c,n-rr):continue
        exc+=1
        res=verify(*data,n,nums=range(17))
        cases+=1;paving+=int(g==rr)
        if res:
            print('COUNTEREXAMPLE',q,r,n,points,'g,c,hs',g,c,hs,res,flush=True)
            return
        if z%100==0:print('at',z,'exceptional',exc,flush=True)
    print('PASS',cases,'of which paving',paving,'exceptional',exc,flush=True)
def flat_examples():
    # Rank-r truncation of U_(d,h) plus a free set: exact rank, no representation needed.
    cases=0
    for d,h in ((2,4),(2,5),(2,6),(3,5),(3,6)):
        for n in range(h+1,min(h+7,16)):
            for r in range(d+1,min(d+n-h,n-1)+1):
                rank=[min(r,min(d,(mask&((1<<h)-1)).bit_count())+(mask>>h).bit_count()) for mask in range(1<<n)]
                data=polynomial(rank,n)
                if data is None:continue
                rr,g,c,hs,hist=data
                res=verify(*data,n,nums=range(17))
                assert res is None,(d,h,n,r,res)
                cases+=1
    print('PASS',cases,'one-flat truncations incl paving and nonpaving, all fixed-t tests')
if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 2000)
    flat_examples()
