#!/usr/bin/env python3
"""Exact local-offset and global interval checks for the Agent 23 dual-queen proof."""
from itertools import product
from math import gcd,lcm
from fractions import Fraction
from random import Random

def signed(d):
    return [v for v in product((-1,0,1),repeat=d) if any(v) and next(x for x in v if x)!=-1]

def dot(v,w):return sum(x*y for x,y in zip(v,w))

def primes(n):
    out=[]
    for p in range(2,n+1):
        if p*p>n and n!=p:
            if n>1:out.append(n)
            break
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        if n==1:break
    return out

def vp(n,p):
    assert n!=0
    e=0
    while n%p==0:n//=p;e+=1
    return e

def reverse_top(k,p,m,a):
    x=k//p**(m-a);y=0
    for _ in range(a):y=y*p+x%p;x//=p
    return y

def choose_w(p,d,vs):
    for tail in product(range(p),repeat=d-1):
        w=(0,)+tail
        if all(dot(v,w)%p for v in vs):return w
    raise AssertionError((p,d,vs))

def local(k,p,m,n,d,B,w=None):
    q=p**m;k%=q
    if n%p:return (0,)*d
    if B%p==0:return tuple(k//p**(m-i+1) for i in range(1,d+1))
    e=min(vp(n,p),m)
    rev=reverse_top(k,p,m,e)
    return tuple(x*rev%q for x in w)

def data(d,B=None):
    vs=signed(d)
    if B is None:
        R=max(2,min((3**(d-1)-1)//2,2**(d-1)-1))
        B=1
        for p in range(2,R+1):
            if primes(p)==[p]:B*=p
    a=tuple(B**i for i in range(d)); cs=[dot(v,a) for v in vs]
    assert all(cs)
    M=lcm(*map(abs,cs)); ps=sorted(set(p for c in cs for p in primes(abs(c))))
    loc=[]
    for p in ps:
        m=vp(M,p);D=lcm(*(abs(c) for c in cs if c%p==0));q=p**m
        w=None if B%p==0 else choose_w(p,d,[v for v,c in zip(vs,cs) if c%p==0])
        loc.append((p,m,D,q,w))
    return a,vs,cs,M,loc

def offsets(t,n,d,B,M,loc):
    res=[0]*d
    for p,m,D,q,w in loc:
        if n%p:continue
        k=(D*t//n)%q
        b=local(k,p,m,n,d,B,w)
        z=(M//q)*pow(M//q,-1,q)
        for i in range(d):res[i]+=z*b[i]
    return tuple(x%M for x in res)

def ceil(x):return -((-x.numerator)//x.denominator)

def intervals(n,d,B,M,loc):
    C=((d-1)*(M-1)+B-2)//(B-1)
    grids=sorted({Fraction(j*n,D) for p,m,D,q,w in loc if n%p==0 for j in range(D+1)})
    if not grids:return [(0,n-1,(0,)*d)],C
    ret=[]
    for x,y in zip(grids,grids[1:]):
        lo=(x+C).__floor__()+1;hi=ceil(y-C)-1
        if lo<=hi:
            b=offsets(lo,n,d,B,M,loc)
            assert b==offsets(hi,n,d,B,M,loc)
            ret.append((lo,hi,b))
    return ret,C

def verify(n,vs,cs,intervals):
    for v,c in zip(vs,cs):
        g=gcd(c,n);N=n//g;inv=pow(c//g,-1,N) if N>1 else 0
        buckets={}
        for lo,hi,b in intervals:
            size=hi-lo+1;assert size<=N
            z=dot(v,b);r=z%g;start=(lo+inv*((z-r)//g))%N
            end=start+size-1
            ar=buckets.setdefault(r,[])
            ar.append((start,min(end,N-1)))
            if end>=N:ar.append((0,end-N))
        for ar in buckets.values():
            ar.sort()
            assert all(a[1]<b[0] for a,b in zip(ar,ar[1:])),(n,v,c,ar)

def local_tests():
    rng=Random(231201);cases=0
    for p in (2,3,5,7,11):
        for m in range(1,6):
            if p**m>20000:continue
            for e in range(m+1):
                n=p**e*(p+1)
                for h in range(1,m+1):
                    q=p**h
                    for _ in range(4):
                        k=rng.randrange(p**m);U=rng.randrange(1,p**m)
                        while U%p==0:U=rng.randrange(1,p**m)
                        A=rng.randrange(1,p**m)
                        while A%p==0:A=rng.randrange(1,p**m)
                        for sg in (-1,1):
                            vals={(A*reverse_top((k+p**(m-h)*U*t)%p**m,p,m,e)+sg*n*t)%q for t in range(q)}
                            assert len(vals)==q,(p,m,e,h,k,U,A,sg)
                            cases+=1
    return cases

def main():
    print('local digit-reversal permutation cases:',local_tests())
    for d,B in [(2,2),(3,6)]:
        a,vs,cs,M,loc=data(d,B)
        S=sum(D for p,m,D,q,w in loc);K=(2*(((d-1)*(M-1)+B-2)//(B-1))+1)*S
        print('dimension',d,'a',a,'M',M,'grid sum',S,'safe K',K)
        ps=[p for p,m,D,q,w in loc];rad=1
        for p in ps:rad*=p
        rng=Random(2301+d);cases=[M*10**10,M*10**10+1,rad*(10**20+1)]
        for _ in range(16):
            n=1
            for p in ps:
                n*=p**rng.randrange(4)
            cases.append(n*(10**18+1))
        for n in cases:
            iv,C=intervals(n,d,B,M,loc);verify(n,vs,cs,iv)
            count=sum(hi-lo+1 for lo,hi,b in iv)
            assert n-count<=(2*C+1)*sum(D for p,m,D,q,w in loc if n%p==0),(n,count,C)
        print('exact board cases',len(cases),'last retained intervals',len(iv),'last deficit',n-count)
if __name__=='__main__':main()
