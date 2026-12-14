#!/usr/bin/env python3
"""Rigorous exclusion of near-threshold triple overlaps for the corrected
Espinosa highly-abundant-number conjecture (MO 514706).

All threshold endpoints use outward-rounded integer fixed-point intervals.
Floating-point arithmetic is used ONLY to guess an inverse-threshold location;
monotonicity and checked interval endpoints certify the search. Composite
rejection is by Fermat/strong probable-prime witnesses, so no unproved
primality assumption is needed. Default range: 10^6 <= n <= 10^24.
The accompanying analytic theorem reduces every counterexample in this range
to at least three eligible distinct levels k>=2.
"""
from __future__ import annotations
import argparse
from collections import Counter, defaultdict
from functools import lru_cache
from math import exp, isqrt, log
from time import monotonic

SCALE = 1 << 160
TERMS = 48
LOW = 10**6

def ceildiv(a: int, b: int) -> int:
    return -(-a // b)

def atanh_log_bounds(num: int, den: int) -> tuple[int, int]:
    """Scaled bounds for log((den+num)/(den-num)), 0<=num/den<=1/3.
    log((1+z)/(1-z))=2 sum z^(2i+1)/(2i+1).
    The tail after TERMS terms is <=3^(-2*TERMS).
    """
    assert 0 <= 3*num <= den
    zl = SCALE*num // den
    zh = ceildiv(SCALE*num, den)
    z2l = zl*zl // SCALE
    z2h = ceildiv(zh*zh, SCALE)
    pl, ph = zl, zh
    sl = sh = 0
    for i in range(TERMS):
        d = 2*i+1
        sl += pl // d
        sh += ceildiv(ph, d)
        pl = pl*z2l // SCALE
        ph = ceildiv(ph*z2h, SCALE)
    return 2*sl, 2*sh + ceildiv(SCALE, 3**(2*TERMS))

LOG2 = atanh_log_bounds(1,3)

@lru_cache(maxsize=32768)
def log_bounds(p: int) -> tuple[int,int]:
    assert p >= 1
    j = p.bit_length()-1
    q = 1 << j
    a,b = atanh_log_bounds(p-q,p+q)
    return a+j*LOG2[0], b+j*LOG2[1]

def threshold_bounds(p: int,k: int) -> tuple[int,int]:
    """Scaled interval for T_{p,k}=p^(k+1) log(p)/(p-1)."""
    assert p>=2 and k>=1
    a,b = log_bounds(p)
    power=p**(k+1)
    return power*a//(p-1),ceildiv(power*b,p-1)

def log_integer_upper(x: int) -> int:
    """Scaled upper bound for log x (x>=1), via bit length."""
    return x.bit_length()*LOG2[1]

def eligible_interval(p: int,k: int,lo: int,hi: int,
                      bounds: tuple[int,int]|None=None) -> tuple[int,int]|None:
    """Integer n necessary interval for n<T<=n+8 k log n."""
    a,b=bounds if bounds is not None else threshold_bounds(p,k)
    upper = ceildiv(b,SCALE)
    width = ceildiv(8*k*log_integer_upper(upper),SCALE)
    start = max(lo,a//SCALE-width)
    end = min(hi,(b-1)//SCALE)
    return (start,end) if start<=end else None

def primes_to(n: int):
    """Exact sieve; all primes <= n."""
    s=bytearray(b'\x01')*(n+1)
    s[:2]=b'\x00\x00'
    for p in range(2,isqrt(n)+1):
        if s[p]: s[p*p:n+1:p]=b'\x00'*((n-p*p)//p+1)
    for p in range(2,n+1):
        if s[p]: yield p

def could_be_prime(n: int) -> bool:
    """Return False ONLY with a proof of compositeness.
    Strong probable-prime tests may leave composites in the superset; safe.
    """
    if n<2:return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if n%p==0:return n==p
    d=n-1;s=0
    while d%2==0:d//=2;s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        if a>=n:continue
        x=pow(a,d,n)
        if x==1 or x==n-1:continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def approximate_root(t: int,k: int)->int:
    """Heuristic seed ONLY. Exact monotone checks follow."""
    lt=log(t)
    x=exp((lt-log(lt/k))/k)
    for _ in range(5):
        lx=log(x)
        f=k*lx+log(lx)+log(x/(x-1))-lt
        x*=exp(-f/(k+1/lx-1/(x-1)))
    return max(2,int(x))

def nearby_thresholds(a: int,b: int,k: int):
    """All possibly prime p with T_{p,k} in [a,b].
    A checked upper bound at p-1 excludes all smaller p by strict
    monotonicity of T(x,k) for x>=2. A checked lower bound at the
    stopping p excludes all greater p. The seed has no evidentiary role.
    """
    assert 2<=a<=b
    p=approximate_root(a,k)
    while p>2 and threshold_bounds(p-1,k)[1]>=a*SCALE:
        p-=1
    while threshold_bounds(p,k)[1]<a*SCALE:
        p+=1
    assert p==2 or threshold_bounds(p-1,k)[1]<a*SCALE
    while True:
        v=threshold_bounds(p,k)
        if v[0]>b*SCALE:break
        if v[1]>=a*SCALE and could_be_prime(p):yield p,v
        p+=1
    assert threshold_bounds(p,k)[0]>b*SCALE

def scan(lo:int,hi:int,verbose:bool=True):
    assert LOW<=lo<=hi
    # Every eligible T<2n<=2hi, so p^k<=2hi/log(2)<3hi.
    pmax=isqrt(isqrt(3*hi))
    high=[]
    high_by_level=Counter()
    start=monotonic()
    for p in primes_to(pmax):
        k=4
        while True:
            v=threshold_bounds(p,k)
            if v[0]>2*hi*SCALE:break
            i=eligible_interval(p,k,lo,hi,v)
            if i is not None:
                high.append((*i,p,k))
                high_by_level[k]+=1
            k+=1
    if verbose:print('high intervals',len(high),'pmax',pmax,
                     'seconds',round(monotonic()-start,2),flush=True)
    low={}
    for idx,(a,b,p,k) in enumerate(high):
        for j in (2,3):
            upper=b+ceildiv(8*j*log_integer_upper(b),SCALE)
            for q,v in nearby_thresholds(a,upper,j):
                i=eligible_interval(q,j,lo,hi,v)
                if i is not None and i[0]<=b and a<=i[1]:low[q,j]=(*i,q,j)
        if verbose and idx and idx%10000==0:
            print('checked high',idx,'low intervals',len(low),
                  'seconds',round(monotonic()-start,2),flush=True)
    # Inclusive integer intervals: remove at end+1. Count DISTINCT levels.
    events=defaultdict(list)
    for a,b,p,k in high+list(low.values()):
        events[a].append((k,1))
        events[b+1].append((k,-1))
    counts=Counter(); bad=[];prev=None;max_levels=0
    for t,changes in sorted(events.items()):
        if prev is not None and prev<t:
            levels=tuple(sorted(k for k,c in counts.items() if c>0))
            max_levels=max(max_levels,len(levels))
            if len(levels)>=3:bad.append((prev,t-1,levels))
        for k,delta in changes:
            counts[k]+=delta
            assert counts[k]>=0
        prev=t
    assert not any(counts.values())
    result={'lo':lo,'hi':hi,'pmax':pmax,'high_intervals':len(high),
            'high_by_level':dict(sorted(high_by_level.items())),
            'low_intervals':len(low),'max_distinct_levels_ge_2':max_levels,
            'triple_overlap_intervals':bad}
    print(result,flush=True)
    return result

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--lo',type=int,default=LOW)
    parser.add_argument('--hi',type=int,default=10**24)
    args=parser.parse_args()
    result=scan(args.lo,args.hi)
    assert not result['triple_overlap_intervals'], 'candidate intervals remain'
    print('PASS: no triple overlap of eligible levels >=2 in the certified range',flush=True)
