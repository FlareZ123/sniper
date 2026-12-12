#!/usr/bin/env python3
"""Exact divisor-class polynomial and coefficient audit.
Usage: python zdpoly62.py 4 2000 [--leading-only]
"""
from functools import lru_cache
from math import isqrt
from collections import Counter

def sieve(limit):
    phi=list(range(limit+1)); spf=list(range(limit+1))
    for p in range(2,limit+1):
        if phi[p]==p:
            for i in range(p,limit+1,p):
                phi[i]-=phi[i]//p
                if spf[i]==i: spf[i]=p
    return phi,spf

def divisors(n,spf):
    ans=[1]
    while n>1:
        p=spf[n]; old=list(ans); pp=1
        while n%p==0:
            n//=p;pp*=p;ans.extend(d*pp for d in old)
    return sorted(ans)

def poly_t(n,phi,spf):
    ds=divisors(n,spf)[1:-1]; R=len(ds)
    ws=[phi[n//d] for d in ds]; cl=[d*d%n==0 for d in ds]
    adj=[sum(1<<j for j,e in enumerate(ds) if i!=j and d*e%n==0) for i,d in enumerate(ds)]
    def add_shift(dest,src,shift,mult):
        for k,c in src.items(): dest[k+shift]=dest.get(k+shift,0)+mult*c
    @lru_cache(None)
    def rec(mask):
        if not mask:return {0:1}
        ids=[];z=mask;free=0;ic=[]
        while z:
            i=(z&-z).bit_length()-1;z&=z-1
            if not (mask&adj[i]):
                if cl[i]:ic.append(ws[i])
                else:free+=ws[i]
                mask^=1<<i
            else:ids.append(i)
        if free or ic:
            out={d+free:c for d,c in rec(mask).items()}
            for w in ic:
                z={};add_shift(z,out,0,1-w);add_shift(z,out,1,w);out=z
            return {d:c for d,c in out.items() if c}
        i=max(ids,key=lambda i:(mask&adj[i]).bit_count())
        rest=mask^(1<<i);out=rec(rest).copy();sel=rec(rest&~adj[i]);w=ws[i]
        if cl[i]:
            add_shift(out,sel,0,-w);add_shift(out,sel,1,w)
        else:
            add_shift(out,sel,0,-1);add_shift(out,sel,w,1)
        return {d:c for d,c in out.items() if c}
    out=rec((1<<R)-1)
    return out,rec.cache_info().currsize

def coeffs(poly):
    D=max(poly);a=[0]*(D+1)
    for d,c in poly.items():
        z=1
        for k in range(d+1):
            a[k]+=c*z
            z=z*(d-k)//(k+1)
    return a

def alpha_formula(n,phi,spf):
    ds=divisors(n,spf)[1:-1]
    return sum(max(phi[d],phi[n//d]) for d in ds if d*d<n)+(isqrt(n)**2==n)

def max_count_formula(n,phi,spf):
    ds=divisors(n,spf)
    if n%4==2:
        m=n//2
        return 3**sum(u*u<m and phi[u]==phi[m//u] for u in divisors(m,spf))
    t=sum(d*d<n and phi[d]==phi[n//d] for d in ds[1:-1])
    c=phi[isqrt(n)] if isqrt(n)**2==n else 1
    return c*2**t

def audit(lo,hi,leading_only=False):
    phi,spf=sieve(hi); modes=Counter();worst=(0,0,0);bad=[];lcfail=[];nonstandard=[];maxstates=(0,0);maxterms=(0,0)
    for n in range(lo,hi+1):
        p,states=poly_t(n,phi,spf);D=max(p)
        assert D==alpha_formula(n,phi,spf),(n,D,alpha_formula(n,phi,spf))
        assert p[D]==max_count_formula(n,phi,spf),(n,p[D],max_count_formula(n,phi,spf))
        if leading_only or D==0:continue
        a=coeffs(p)
        assert a[0]==1 and a[1]==n-phi[n]-1 and all(c>0 for c in a)
        diffs=[(y>x)-(y<x) for x,y in zip(a,a[1:])]
        mode=next((k for k,d in enumerate(diffs) if d<0),D)
        if any(d>0 for d in diffs[mode:]):bad.append(n)
        if any(a[k]*a[k]<a[k-1]*a[k+1] for k in range(1,D)):lcfail.append(n)
        offset=2*mode-D;modes[offset]+=1
        if abs(offset)>worst[0]:worst=(abs(offset),n,offset)
        if abs(offset)>2:nonstandard.append((n,D,mode,offset))
        maxstates=max(maxstates,(states,n));maxterms=max(maxterms,(len(p),n))
    print(dict(lo=lo,hi=hi,leading_only=leading_only,modes=modes,worst=worst,bad=bad,lcfail=lcfail,nonstandard=nonstandard[:20],maxstates=maxstates,maxterms=maxterms),flush=True)
if __name__=='__main__':
    import sys
    audit(int(sys.argv[1]),int(sys.argv[2]),'--leading-only' in sys.argv)
