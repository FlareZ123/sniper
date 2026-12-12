#!/usr/bin/env python3
"""Exact scalar certificate for the even-order involution rigidity theorem.
No external libraries. The analytic tail covers M >= 10000; this checker
extends the three stabilizer lists to all even M >= 100.
"""
from collections import Counter
from math import isqrt


def F(m):
    return 1 + (m+1)**2//4


def Q(c,n):
    c=max(c,0)
    t,r=divmod(c,n)
    return 1+(n-r)*(F(t)-1)+r*(F(t+1)-1)


def divisors(n):
    a,b=[],[]
    for i in range(1,isqrt(n)+1):
        if n%i==0:
            a.append(i)
            if i*i<n:b.append(n//i)
    return a+b[::-1]


# These are the only exceptions to the weaker real quadratic comparison
# for N < 32, m >= 140, with N a multiple of 2**r.
RAW = {1:{(2,0),(4,1),(4,2),(6,3)},
       2:{(4,0),(8,3),(8,4)},3:set()}
# Using the missing-point budget removes (4,1) and (6,3).
KEEP = {1:{(2,0),(4,2)},2:{(4,0),(8,3),(8,4)},3:set()}


def small_tail():
    counts=Counter()
    for r in (1,2,3):
        h=2**r
        raw=set()
        for N in range(h,32,h):
            amax=0 if N==h else isqrt(4*N-5)-1
            for a in range(amax+1):
                assert F(a)<N
                if N!=h:assert F(amax+1)>=N
                d=a+2*r
                slope=2*(N-d-1)
                const=d*d-2*N*d+4*N-5
                if slope<0 or 140*slope+const<0:
                    raw.add((N,a))
                else:
                    assert slope>=0 and 140*slope+const>=0
                    counts[r]+=1
        assert raw==RAW[r], (r,raw)
    return counts


def credit_box(M,m,N,r,lo,hi,target,counts):
    if lo>hi:return
    q=M//N;h=2**r
    # z lower bound decreases with occupancy, baseline increases with it.
    z=Q(m-hi-2*r,N)
    b=max(F(lo),N-N//h)
    counts['boxes',r]+=1
    if z>=q or b*q+(N-b)*z>=target:
        counts['covered',r]+=hi-lo+1
        return
    assert lo<hi, (M,m,N,r,lo,z,q,b,target)
    mid=(lo+hi)//2
    credit_box(M,m,N,r,lo,mid,target,counts)
    credit_box(M,m,N,r,mid+1,hi,target,counts)


def finite():
    counts=Counter()
    for M in range(100,10000,2):
        ns=divisors(M)[1:-1]
        for m in range(2,isqrt(4*M)+1):
            if F(m)<=M//2+1 or F(m-1)>=M:continue
            counts['m',0]+=1
            assert m>=14
            target=min(F(m),M)
            for N in ns:
                q=M//N
                B=min(N-1,(F(m)-1)//q)
                assert B>=1
                a0=isqrt(4*B-1)-1
                assert F(a0)<=B<F(a0+1)
                for r in (1,2,3):
                    h=2**r
                    if N%h or m<2*r:continue
                    amax=min(a0,m,N-h)
                    skip=sorted(a for n,a in KEEP[r] if n==N and a<=amax)
                    lo=0
                    for a in skip+[amax+1]:
                        credit_box(M,m,N,r,lo,a-1,target,counts)
                        lo=a+1
                    counts['exception',r]+=len(skip)
        if M%2000==0:print('through',M,dict(counts),flush=True)
    return counts


if __name__=='__main__':
    print('tail nonexception comparisons',dict(small_tail()),flush=True)
    print('finite',dict(finite()),flush=True)
