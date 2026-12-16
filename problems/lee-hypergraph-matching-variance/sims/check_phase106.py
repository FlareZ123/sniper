#!/usr/bin/env python3
"""Exact rational certificate for the bounded-degree two-phase envelope.
No floating point is used in verification. Taylor remainder and entropy
monotonicity are justified in the accompanying manuscript.
"""
from fractions import Fraction as Q
from functools import lru_cache

ALPHA = Q(7,4)
DEG = 14
A = Q(7,100)
C = Q(19,50)
P = Q(5001,10000)
J = 12

@lru_cache(maxsize=None)
def log_unit(x):
    assert 1 <= x <= 2
    z = (x-1)/(x+1)
    z2 = z*z
    power = z
    s = Q(0)
    for i in range(J):
        s += 2*power/(2*i+1)
        power *= z2
    return s, s+2*power/((2*J+1)*(1-z2))

LN2_LO, LN2_HI = log_unit(Q(2))

@lru_cache(maxsize=None)
def log_bounds(x):
    assert x>0
    k=0
    while x<1: x*=2; k-=1
    while x>2: x/=2; k+=1
    lo,hi=log_unit(x)
    if k>=0: return lo+k*LN2_LO, hi+k*LN2_HI
    return lo+k*LN2_HI, hi+k*LN2_LO

@lru_cache(maxsize=None)
def entropy_upper(x):
    assert 0<=x<=1
    if x==0 or x==1: return Q(0)
    return -x*log_bounds(x)[0]-(1-x)*log_bounds(1-x)[0]

@lru_cache(maxsize=None)
def minority_upper(x):
    return ALPHA*log_bounds(1+P*(1-x/ALPHA)**DEG)[1]

def envelope_upper(u,v):
    peak = min(max(Q(1,2),u),v)
    return entropy_upper(peak)+minority_upper(u)

def certify(u,v,threshold):
    stack=[(u,v,0)]; n=0; maxdepth=0; worst=Q(0)
    while stack:
        l,r,depth=stack.pop()
        bound=envelope_upper(l,r)
        if bound<threshold:
            n+=1; maxdepth=max(maxdepth,depth); worst=max(worst,bound)
        else:
            assert depth<24, (l,r,bound,threshold)
            mid=(l+r)/2
            stack += [(l,mid,depth+1),(mid,r,depth+1)]
    return n,maxdepth,worst

if __name__=='__main__':
    # Separate rational thresholds, not decimal approximations to log values.
    bad_threshold=Q(6927,10000)
    all_threshold=Q(705,1000)
    assert bad_threshold+Q(1,2500)<LN2_LO
    assert all_threshold+Q(1,250)<ALPHA*log_bounds(Q(3,2))[0]
    assert C-A-ALPHA/6==Q(11,600)
    for name,l,r,t in [('bad',A,C,bad_threshold),('all',A,Q(1),all_threshold)]:
        n,depth,worst=certify(l,r,t)
        # ceiling to one part per million, for short reproducible receipt
        rounded=(worst.numerator*10**6+worst.denominator-1)//worst.denominator
        print(name, 'leaves',n,'depth',depth,'upper-ceiling/1e6',rounded,'threshold',t)
    print('PASS: exact rational envelopes and limiting slope gap 11/600')
