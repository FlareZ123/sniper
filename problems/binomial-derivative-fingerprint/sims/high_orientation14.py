#!/usr/bin/env python3
"""Complete finite high-reflected census after effective-high-orientation-agent14.md.

All exclusions use exact integer arithmetic. The log-factorial table only
proposes candidate roots; its errors cannot exclude any integer root.
"""
from math import prod, log, comb
from collections import Counter

stat=Counter()
LF=[0.0]*100001
for i in range(1,len(LF)):
    LF[i]=LF[i-1]+log(i)

def rise(a,n):
    assert a>=1 and n>=0
    return prod(range(a,a+n))

def lr(a,n):
    assert a>=1 and 0<=a+n-1<len(LF)
    return LF[a+n-1]-LF[a-1]

def sg(x):
    return (x>0)-(x<0)

def lower_bound(lo,hi,f):
    """First nonnegative position, or hi+1. Sign monotonicity needed."""
    a,b=lo,hi+1
    while a<b:
        mid=(a+b)//2
        if f(mid)>=0:b=mid
        else:a=mid+1
    return a

def exact_root(lo,hi,exact,approx=None):
    if lo>hi:return None
    if approx is not None:
        p=min(hi,lower_bound(lo,hi,approx))
        s=sg(exact(p))
        if not s:return p
        w=p-s # move left if positive, right if negative
        if w<lo or w>hi:return None
        sw=sg(exact(w))
        if not sw:return w
        if sw==-s:return None
        stat["exact_fallback"]+=1
    p=lower_bound(lo,hi,exact)
    return p if p<=hi and exact(p)==0 else None

hits=[]
mag=[]

def anchor(M,m,g,b):
    # h=M, j=m
    k=2*b+m+M-1
    l=k+g
    s=b-1
    r=s+M
    assert k-1-r-s==m and 0<s<r<k and g<k*M
    assert k*comb(k-1,r)==l*comb(l-1,s)
    stat["magnitude_hits"]+=1
    mag.append((M,m,g,b))
    if (g+M)%2:return
    stat["signed_hits"]+=1
    lo=k+1
    hi=(l*(g+M)-1)//g-1
    def sign(q):
        t=q-k
        if t<g:
            return rise(l+1,M+t)-rise(l+k+t+1,M)*rise(k+1,t)
        return rise(q+1,g+M)-rise(k+1,g)*rise(q+l+1,M)
    q=exact_root(lo,hi,sign)
    if q is None:return
    x=l+q-s
    assert comb(x+r,k)==comb(x+s,l)>0
    assert (-1)**(k-1-r)*k*comb(k-1,r)==(-1)**(l-1-s)*l*comb(l-1,s)
    hit=(k,r,l,s,x)
    hits.append(hit)
    print("POSITIVE HIT",hit,"parameters",M,m,g,b,flush=True)

# g<=m: exact sign in b (positive if V>U).
for M in range(1,154):
    for m in range(1,min(M,51)+1):
        for g in range(1,m+1):
            stat["small_gap_cells"]+=1
            lo=M+1
            hi=(4*m*M-1)//g
            def exact(b):
                return rise(b,m)*rise(2*b+m+M,g)-rise(b+M,m+g)
            def approx(b):
                return lr(b,m)+lr(2*b+m+M,g)-lr(b+M,m+g)
            b=exact_root(lo,hi,exact,approx)
            if b is not None:anchor(M,m,g,b)
print("small-gap census",dict(stat),flush=True)

# g>m: exact sign in g after swapping overlapping rising-factorial blocks.
for M in range(1,86):
    for m in range(1,M+1):
        for b in range(2,4*M):
            stat["large_gap_cells"]+=1
            k=2*b+m+M-1
            lo=m+1
            hi=k*M-1
            if lo>hi:continue
            A=rise(b+M,m+b)
            C=rise(b,m)
            target,rem=divmod(A,C)
            if rem:
                stat["divisibility_skips"]+=1
                continue
            const=lr(b+M,m+b)-lr(b,m)
            def exact(g):
                return rise(b+m+M+g,b)-target
            def approx(g):
                return lr(b+m+M+g,b)-const
            g=exact_root(lo,hi,exact,approx)
            if g is not None:anchor(M,m,g,b)
    if M%10==0:print("large-gap M",M,dict(stat),flush=True)
print("complete high-orientation counts",dict(stat),flush=True)
print("magnitude pairs",mag,flush=True)
print("positive signed coincidences",sorted(hits),flush=True)
assert (5,2,6,1,13) in hits
assert all(l==k+1 and s==r-1 for k,r,l,s,x in hits), "non-neighbor found"
