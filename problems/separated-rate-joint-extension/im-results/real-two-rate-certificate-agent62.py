#!/usr/bin/env python3
"""Exact fixed-point upper bounds for the moderate T,R region.
All divisions round in the direction indicated; no floating point used.
"""
from functools import lru_cache
from collections import Counter
S=10**30
Z=2**20
Q=10*Z
N=60

def ceildiv(a,b):
    return (a+b-1)//b

@lru_cache(None)
def tseries(T):
    ts=[S]
    for n in range(1,N+2):
        ts.append(ceildiv(ts[-1]*T*T,Q*Q*(2*n)*(2*n+1)))
    return ts

@lru_cache(None)
def exple(T):
    v=S; result=v
    for n in range(1,81):
        v=v*T//(Q*n)
        result+=v
    return result

@lru_cache(None)
def jseries(z):
    js=[S]
    for n in range(1,N+1):
        js.append(min(S,ceildiv(S*Z+2*n*z*js[-1],Z*(2*n+1))))
    return js

def upper_I(T,zlo,zhi):
    ts=tseries(T); js=jseries(zhi)
    v=sum(ceildiv(ts[n]*js[n],S) for n in range(N+1))+2*ts[N+1]
    return ceildiv(T*T*(Z-zlo)*v,Q*Q*Z)

def check():
    assert 20*20*2 < (2*N+4)*(2*N+5)
    stack=[(39*Z,200*Z,0,Z,0)]; accepted=0; rejected=0; depths=Counter()
    while stack:
        tl,th,zl,zh,d=stack.pop()
        if 42*upper_I(th,zl,zh) <= 31*exple(tl):
            accepted+=1; depths[d]+=1; continue
        rejected+=1
        if d>=38: raise ArithmeticError((tl,th,zl,zh,d))
        if (th-tl)*Z >= 2*th*(zh-zl) and th-tl>1 or zh-zl<=1:
            mid=(tl+th)//2
            if not tl<mid<th: raise ArithmeticError('T grid exhausted')
            stack += [(tl,mid,zl,zh,d+1),(mid,th,zl,zh,d+1)]
        else:
            mid=(zl+zh)//2
            if not zl<mid<zh: raise ArithmeticError('z grid exhausted')
            stack += [(tl,th,zl,mid,d+1),(tl,th,mid,zh,d+1)]
    print('moderate exact boxes',accepted,'splits',rejected,'max_depth',max(depths))
    assert accepted==rejected+1

from fractions import Fraction as F
from math import factorial

def bounds(term, n=40):
    p=sum(term(k) for k in range(n+1))
    return p,p+2*term(n+1)

def expb(t):
    assert 2*t < 42
    return bounds(lambda k:t**k/factorial(k))

def wb(t):
    assert 2*t*t < 83*84
    return bounds(lambda k: -1 if k==0 else t**(2*k)/((2*k-1)*factorial(2*k)))

def wpb(t):
    assert 2*t*t < 83*84
    return bounds(lambda k:t**(2*k+1)/((2*k+1)*factorial(2*k+1)))

def aux():
    t=F(39,10)
    lo,hi=bounds(lambda k: -1 if k==0 else t**(2*k)/((2*k-1)*(2*k+1)*factorial(2*k+1)))
    assert hi<0
    elo,ehi=expb(F(2))
    assert 3*bounds(lambda k:F(2)**k/(factorial(k)*(2*k+1)))[1] < elo
    assert expb(F(1))[0] > F(8,3)
    assert expb(F(10))[0] > 20000
    e3lo,e3hi=expb(F(3)); w3lo,w3hi=wb(F(3)); eta=F(21,10)
    assert e3hi+eta**2/e3lo<2*eta*w3lo
    l,h=F(312471379,10**8),F(312471380,10**8)
    wl,wh=wb(l); pl,ph=wpb(l)
    assert wl>1 and pl**2-wh**2+1>0
    wl2,wh2=wb(h); pl2,ph2=wpb(h)
    assert ph2**2-wl2**2+1<0
    assert expb(l)[0]/(wh2+ph2)>F(2086015,10**6)
    assert expb(h)[1]/(wl+pl)<F(2086017,10**6)
    print('auxiliary exact checks PASS; T* in (3.12471379,3.12471380), eta* in (2.086015,2.086017)')

if __name__=='__main__':
    check()
    aux()
