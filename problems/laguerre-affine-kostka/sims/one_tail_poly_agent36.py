#!/usr/bin/env python3
"""Exact all-first-height / all-cubic-power certificate for 3 nonunit columns, one unit tail.
Polynomials use Newton/binomial basis in number of singleton letters.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import permutations, combinations
from math import comb, factorial, prod
import argparse, json, time

# Generic integer binomial polynomial arithmetic, P(s)=sum p[j]*binom(s,j).
def trim(p):
    p=list(p)
    while p and not p[-1]: p.pop()
    return tuple(p)

def add(p,q,sign=1):
    r=list(p)+[0]*max(0,len(q)-len(p))
    for i,x in enumerate(q):r[i]+=sign*x
    return trim(r)

def linmul(p,m,k):
    """(m*s+k)*P(s)."""
    if not p:return ()
    q=[0]*(len(p)+1)
    for j,x in enumerate(p):
        q[j]+=(m*j+k)*x
        q[j+1]+=m*(j+1)*x
    return trim(q)

def value(p,s):
    return sum(x*comb(s,j) for j,x in enumerate(p) if j<=s and x)

def shift(p,s):
    """P(s+X), by Vandermonde; exact for s>=0."""
    if s==0:return p
    return tuple(sum(p[j]*comb(s,j-k) for j in range(k,min(len(p),k+s+1)) if p[j]) for k in range(len(p)))

@lru_cache(None)
def multinomial(v):
    n=sum(v);ret=1
    for a in v:ret*=comb(n,a);n-=a
    return ret

# At width four the last row has degree 0 or 1.  Larger tails can use
# general lower capacities, but this specialized engine is very small.
@lru_cache(None)
def repeated(m2,m3,m4):
    """Distribution of occupancies of columns 2,3,4 (last cap=1).
    First column inclusion is determined by the row sum.
    No first-column feasibility check here: the singleton polynomial enforces it.
    """
    if m2==m3==m4==0:return {(0,0,0):1}
    r=4 if m4 else (3 if m3 else 2)
    prev=(m2,m3,m4)
    prev=tuple(x-(i+2==r) for i,x in enumerate(prev))
    d=defaultdict(int)
    opts=[tuple(int(i in S) for i in range(3)) for z in (r-1,r) if z<=3 for S in combinations(range(3),z)]
    for u,x in repeated(*prev).items():
        for v in opts:
            w=tuple(a+b for a,b in zip(u,v))
            if w[2]<=1:d[w]+=x
    return dict(d)

@lru_cache(maxsize=200000)
def countpoly(lower, m2,m3,m4):
    """Coefficient as polynomial in singleton count, exact integer coefficients."""
    p=[0]*(sum(lower)+1)
    for u,x in repeated(m2,m3,m4).items():
        if all(a<=b for a,b in zip(u,lower)):
            v=tuple(b-a for a,b in zip(u,lower))
            p[sum(v)]+=x*multinomial(v)
    return trim(p)

@lru_cache(None)
def shape_terms(b,c):
    """signed terms, first-column degree A+d, other degrees fixed, cubic weight w(A)=m A+k."""
    ts=[]
    for pi in permutations(range(4)):
        lower=(b+pi[1]-1,c+pi[2]-2,1+pi[3]-3)
        if min(lower)<0:continue
        d=pi[0]
        sig=(-1)**sum(pi[i]>pi[j] for i in range(4) for j in range(i+1,4))
        slope=sum(x*y for x,y in combinations(lower,2))
        intercept=slope*d+prod(lower)
        ts.append((sig, lower, slope,intercept,pi))
    assert len(ts)==12
    return ts

@lru_cache(None)
def intervals(b,c):
    """Integer intervals on which the cubic spectral-node order is fixed."""
    ts=shape_terms(b,c)
    nodes=[(t[2],t[3],i) for i,t in enumerate(ts)]+[(0,0,-1)]
    cuts={b}
    for (m,k,i),(n,l,j) in combinations(nodes,2):
        if m!=n:
            a=(l-k)//(m-n)+1
            if a>b:cuts.add(a)
    cuts=sorted(cuts)
    out=[]
    for i,A in enumerate(cuts):
        B=cuts[i+1]-1 if i+1<len(cuts) else None
        order=tuple(sorted(nodes,key=lambda v:(v[0]*A+v[1],v[0],v[2])))
        assert order[0][2]==-1 or order[0][:2]==(0,0)
        if B is not None:assert all(x[0]*B+x[1]<=y[0]*B+y[1] for x,y in zip(order,order[1:]))
        else:assert all(x[0]<=y[0] for x,y in zip(order,order[1:]))
        out.append((A,B,order))
    return out

class Stats(Counter):pass

def certify(p,lo,hi,stats,context):
    """Nonnegative on all integers in [lo,hi], hi=None for infinity.
    Newton coefficients nonnegative at some start certify its full upper ray.
    Explicitly check any preceding integer(s). No inferred numerical sign.
    """
    stats['polynomials']+=1
    if not p:
        stats['identically_zero']+=1;return
    if p[-1]<0 and hi is None:
        raise AssertionError(('negative leading coefficient',context,p,lo))
    # Use shifts on finite domains as well, but if no ray certificate, split
    # via explicit checks. A small negative polynomial is a real obstruction
    # to this sufficient certificate, not necessarily conjecture failure.
    start=lo
    pp=shift(p,lo)
    while True:
        if all(x>=0 for x in pp):
            stats['newton_rays']+=1
            stats['max_shift']=max(stats['max_shift'],lo-start)
            if hi is None:stats['infinite_rays']+=1
            return
        if pp[0]<0:
            raise AssertionError(('negative Bernstein coefficient',context,lo,pp[0],p))
        stats['explicit_points']+=1
        if hi is not None and lo==hi:return
        # P(s+1+X) = sum (p[j]+p[j+1])*binom(X,j).
        pp=tuple(pp[j]+(pp[j+1] if j+1<len(pp) else 0) for j in range(len(pp)))
        lo+=1
        if lo-start>100000:
            raise RuntimeError(('large finite prefix',context,lo))

def certify_tail(b,c,stats):
    ts=shape_terms(b,c)
    # Number distinct letters >= A -> excess <= b+c+1. At most one multiplicity-four letter.
    for m4 in range(2):
      for m3 in range((b+c+1-3*m4)//2+1):
       for m2 in range(b+c+2-3*m4-2*m3):
        # A = singleton_count + off
        off=2*m2+3*m3+4*m4-b-c-1
        A0=max(b,off)
        p=[tuple(sig*v for v in countpoly(lower,m2,m3,m4)) for sig,lower,*_ in ts]
        stats['contents']+=1
        # First mark, direct polynomial check (also known single-factor theorem).
        M1=()
        for pp,(_,_,m,k,_) in zip(p,ts):M1=add(M1,linmul(pp,m,k+m*off))
        certify(M1,A0-off,None,stats,(b,c,m2,m3,m4,'moment1'))
        for lo,hi,order in intervals(b,c):
            lo=max(lo,A0)
            if hi is not None and lo>hi:continue
            stats['intervals']+=1
            for j in range(len(order)-1):
                ml,kl,_=order[j]; mr,kr,_=order[j+1]
                F=();B=()
                for mw,kw,i in order[j+1:]:
                    if i<0:continue
                    P=linmul(p[i],mw-ml,(kw-kl)+(mw-ml)*off)
                    F=add(F,linmul(P,mw-ml,(kw-kl)+(mw-ml)*off))
                    B=add(B,linmul(P,mw-mr,(kw-kr)+(mw-mr)*off))
                # Right endpoint is the next interval's left endpoint, or zero at top.
                certify(F,lo-off,None if hi is None else hi-off,stats,(b,c,m2,m3,m4,'node',lo,hi,j))
                certify(B,lo-off,None if hi is None else hi-off,stats,(b,c,m2,m3,m4,'middle',lo,hi,j))
    stats['tails']+=1

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bmin',type=int,default=3);parser.add_argument('--bmax',type=int,default=10)
    parser.add_argument('--cmin',type=int,default=3);parser.add_argument('--cmax',type=int)
    args=parser.parse_args()
    assert args.bmin>=args.cmin>=3
    total=Stats();start=time.monotonic()
    for b in range(args.bmin,args.bmax+1):
        row=Stats()
        for c in range(args.cmin,min(b,args.cmax or b)+1):
            local=Stats();certify_tail(b,c,local)
            for k,v in local.items():row[k]=max(row[k],v) if k=='max_shift' else row[k]+v
            print('tail',b,c,dict(local),flush=True)
        for k,v in row.items():total[k]=max(total[k],v) if k=='max_shift' else total[k]+v
        print('row',b,dict(row),'elapsed',round(time.monotonic()-start,3),flush=True)
    print('CERTIFICATE PASS',vars(args),dict(total), 'elapsed',round(time.monotonic()-start,3),flush=True)
