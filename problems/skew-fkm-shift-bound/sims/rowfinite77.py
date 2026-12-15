#!/usr/bin/env python3
"""Exact finite sharp-cap certificate for row-core lengths b >= 4.
All operations use Python integers or Fraction; residue main terms are batched.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, prod
from threecore77 import coeff, divshift, digits, rising
from rowcore77 import add, mul, scale, fast_count, parameters as reference

@lru_cache(None)
def scaled_v(s,b):
    p=[F(1)];total=[]
    for i in range(1,b+1):
        v=scale(add(p,scale(total,1-s)),F(1,s+i))
        total=add(total,v)
        if i<b:p=scale(mul(p,[i,1]),F(1,i))
    return scale(v,factorial(b-1))

@lru_cache(None)
def monic_p(b):return coeff(range(1,b))

@lru_cache(None)
def residue_quotient(b,k):return divshift(monic_p(b),k)

@lru_cache(None)
def word_quotient(xs,k):return divshift(coeff(xs),k)

def parameters(r,s,b):
    q=r+s;n=q+1;C=comb(q+b,b-1);B=comb(q,s)
    P=monic_p(b);V=scaled_v(s,b)
    f=scale(add(mul(P,[F(s,r+1)-F(r*s,q),F(n,b)-F(s,r+1)]),scale(mul(V,[1,-1]),n)),C*B)
    assert all(x.denominator==1 for x in f)
    f=list(map(int,f));H=[];a=C*r*s
    for k in range(min(r,s)):
        Q,rr=residue_quotient(b,k)
        for j,v in enumerate(Q):f[j]+=a*v
        H.append(a*rr)
        if k+1<min(r,s):
            v,rem=divmod(a*(r-1-k)*(s-1-k),(k+1)**2);assert rem==0;a=v
    return f,H

def construct(r,s,b):
    K=max(r,s,b+1)-1;c,H=parameters(r,s,b);f=c[:];words=[]
    for k,h in enumerate(H):
        if not h:continue
        base=K if k==0 else k
        recovered=0
        for w,ds in digits(abs(h),base,b+1):
            xs=tuple(sorted(ds if k==0 else tuple(k-x for x in ds)))
            assert w>0 and 0<=xs[0]<=xs[-1]<=K
            Q,rr=word_quotient(xs,k)
            assert rr==prod(x-k for x in xs) and rr*h>0
            recovered+=w*rr
            for j,v in enumerate(Q):f[j]-=w*v
            words.append((k,w,xs))
        assert recovered==h
    residual=f[:];out=[]
    for d in range(b,0,-1):
        if f[0]<0:return False,(r,s,b,d,residual)
        for w,xs in digits(f[0],K,d):
            assert w>0 and len(xs)==d and all(0<=x<=K for x in xs)
            for j,v in enumerate(coeff(xs)):f[j]-=w*v
            out.append((w,(0,)*(b-d)+xs))
        assert f[0]==0;f=f[1:]
    if f[0]<0:return False,(r,s,b,0,residual)
    if f[0]:out.append((f[0],(0,)*b))
    return True,(words,out,residual)

def check(r,s,b,data):
    c,H=parameters(r,s,b);assert (c,H)==reference(r,s,b)
    words,out,residual=data
    got=[0]*(b+1)
    for w,xs in out:
        for j,v in enumerate(coeff(xs)):got[j]+=w*v
    assert got==residual
    for t in (1,2,3):
        common=rising(t,r)*rising(t,s)
        actual=sum(w*(common//(t+k))*prod(t+x for x in xs) for k,w,xs in words)+common*sum(w*prod(t+x for x in xs) for w,xs in out)
        assert actual==factorial(r+s+b)*fast_count(r,s,b,t)

if __name__=='__main__':
    import sys,time
    b=int(sys.argv[1]);R=int(sys.argv[2]) if len(sys.argv)>2 else 8*b*b
    start=time.time();count=0;bad=[];checked=0
    for r in range(b,R):
        for s in range(b,R):
            ok,data=construct(r,s,b);count+=1
            if not ok:bad.append(data);print('FAIL',data,flush=True)
            elif (r-b)%17==0 and (s-b)%19==0:check(r,s,b,data);checked+=1
        if r%16==0:print('b',b,'r',r,'pairs',count,'bad',len(bad),'seconds',round(time.time()-start,1),flush=True)
        # Bounded cache size independent of the total enumeration.
        word_quotient.cache_clear()
    print('PASS' if not bad else 'FAIL',b,count,'finite pairs;',checked,'reference and conditional-count comparisons;',len(bad),'bad',flush=True)
    assert not bad
