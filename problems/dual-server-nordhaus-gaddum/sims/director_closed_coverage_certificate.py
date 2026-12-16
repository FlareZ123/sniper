#!/usr/bin/env python3
"""Director: exact finite complement-repair/exception split certificate.
Depends on Agent 2's prior b<=10 thresholds and n>=295 theorem.
All tests are integer exact. No graph enumeration or external dependencies.
Run: python3 certificate.py [first=226] [last=294].
"""
from functools import lru_cache
from math import comb
import sys

@lru_cache(maxsize=300000)
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0

@lru_cache(maxsize=600000)
def prob(x,t,d):
    """Numerator, denominator of U(x,d,t), for 2t<=x."""
    assert 2*t<=x and 0<=d<=x
    c=C(x,t); e=C(x,2*t)
    return 2*C(d,t)*e-C(d,2*t)*c,c*e

def expected_ge(M,x,t,d,g):
    u,v=prob(x,t,min(d,x))
    if x==2*t:
        return (M-x)*u>=g*v
    a,b=prob(x-1,t,min(d-1,x-1))
    return (M-x)*u*b+(x-2*t)*a*v>=g*v*b

@lru_cache(maxsize=500000)
def lower(M,x,b,o):
    """Lower bound for largest available CLOSED coverage; x+1=impossible."""
    assert 1<=x<=M
    d=1
    for t in range(1,min(x//2,(b-o-1)//2)+1):
        g=b-o-2*t
        if not expected_ge(M,x,t,x,g):return x+1
        lo,hi=d,x
        while lo<hi:
            mid=(lo+hi)//2
            if expected_ge(M,x,t,mid,g):hi=mid
            else:lo=mid+1
        d=lo
    return d

def greedy(n,b,o):
    """Upper bound on one color's greedy additions, -1=impossible start."""
    cap=n-o
    if cap==0:return 0
    for r in range(n-o+1):
        M=n-o-r
        cap=min(M,cap)
        if cap<=0:return r
        if r==0:
            d=lower(M,cap,b,o)
            if d>cap:return -1
            cap-=d
            continue
        nxt=0
        for x in range(cap,0,-1):
            if x-1<=nxt:break
            d=lower(M,x,b,o)
            if d<=x:nxt=max(nxt,x-d)
        cap=nxt
    raise AssertionError((n,b,o))

def pair(n,b):
    """Upper bound on a if complement invariant is at least b; -1=impossible."""
    r=greedy(n,b,0)
    if r<0:return -1
    vals=[]
    for i in range(1,r+1):
        j=greedy(n,b,i)
        if j>=0: vals.append(i+j)
    return max(vals,default=-1)

@lru_cache(maxsize=300000)
def fail(M,q,k):
    r=k//2;s=k-r
    return C(M-r,q)+C(M-s,q)-C(M-k,q),C(M,q)

def good(n,b,M,q,k,e):
    f,g=fail(M,q,k);A=3*(n-1)//b
    assert g>0
    return (k+e)*g+(n-k)*f < (A+1)*g

def dense(n,b,d,e):
    A=3*(n-1)//b
    return any(good(n,b,n-1,d,k,e) for k in range(2,min(n-1,A-e)+1))

def low(n,b,d,q,e):
    A=3*(n-1)//b
    return any(good(n,b,d,q,k,e+1) for k in range(2,min(d,A-e-1)+1))

def paircase(n,b,q,e):
    lo,hi=q,n-1
    if not dense(n,b,hi,e):return False
    while lo<hi:
        m=(lo+hi)//2
        if dense(n,b,m,e):hi=m
        else:lo=m+1
    return all(low(n,b,d,q,e) for d in range(q,lo))

def adaptive(n,b):
    q=(b-3)//2
    return paircase(n,b,q,0) and paircase(n,b,b-4-(q-1),2)

SMALL={4:131,5:66,6:161,7:103,8:166,9:145,10:191}

def scan(first,last):
    assert first>=12 and first<=last<=294
    unresolved=[]; greedy_hits=0; adaptive_hits=0; adaptive_strict=0
    caps=[]
    for n in range(first,last+1):
        bad=[]; cap=(n+2)//2
        for b in range(4,cap+1):
            if b in SMALL and n>=SMALL[b]:continue
            a=pair(n,b)
            if a<b:
                cap=b-1
                break  # lower-bound b applies to every actual b' >= b
            if a*b<=3*(n-1):
                greedy_hits+=1
                continue
            if b>=5 and adaptive(n,b):
                adaptive_hits+=1
                if not paircase(n,b,(b-3)//2,2):adaptive_strict+=1
                continue
            bad.append(b)
        caps.append(cap)
        if bad:unresolved.append((n,bad))
        print(f'n={n} smaller-invariant-cap={cap} unresolved={bad}')
    print(f'orders={last-first+1} cap-range={min(caps)}..{max(caps)} greedy-product={greedy_hits} adaptive-pair={adaptive_hits} strictly-improved-pair-test={adaptive_strict}')
    print('UNRESOLVED',unresolved)
    if first==226 and last==294:
        assert not unresolved
        print('PASS: sharp maximum 3(n-1) for all 226<=n<=294, conditional on prior small-b bounds')
    return unresolved

if __name__=='__main__':
    scan(int(sys.argv[1]) if len(sys.argv)>1 else 226,int(sys.argv[2]) if len(sys.argv)>2 else 294)
