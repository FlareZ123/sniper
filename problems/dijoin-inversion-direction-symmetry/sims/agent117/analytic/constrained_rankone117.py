#!/usr/bin/env python3
"""Rank<=1 restriction through corrections fixed on the polar radical.

Every correcting functional Q is constrained to Q|R=diag(h|R).  Corrected
radical forms are alternating; count exact radical intersections separately.
"""
from functools import lru_cache as cache
from fractions import Fraction
from tight import G,I,L,icap,high
from section143 import border_expect
from radical143 import extcount,smallrank_graph_at

def pow2(k):return Fraction(1<<k) if k>=0 else Fraction(1,1<<(-k))

@cache(None)
def null_alt_ar(n,d,r,t,a,s0,cR,ar):
    """h-null graph count with alternating h|R rank cR and |U cap R|=ar."""
    if not 0<=cR<=r-s0 or cR%2:return 0
    m=(d-r)//2;z=a-s0;b0=r-s0-cR;proj=t-ar
    if not 0<=s0<=min(r,a) or not 0<=z<=min(m,2*m-b0):return 0
    if not 0<=proj<=m:return 0
    ext=extcount(n,d,r,t,ar)
    if not ext:return 0
    ans=0
    for s in range(s0+1):
        for e in range(b0+1):
            p=ar-s-e
            if not 0<=p<=cR//2:continue
            j=s+e
            cntJ=G(s0,s)*G(b0,e)*(1<<(e*(s0-s)))
            cnt=cntJ*I(cR//2,p)*(1<<(p*(r-cR-j)))
            if not cnt:continue
            rr=r-ar-p;cap=2*(m-proj);mult=1<<(proj*rr)
            avg=max(border_expect(m,cap,cR-2*p,b0-e,0,x) for x in range(max(0,z-e),min(m,z+e)+1))
            avg=min(high(m,cap),avg)
            subs=min(mult*I(m,proj),mult*icap(2*m-e,e,proj),mult*avg*G(m,proj)//L(m-proj))
            ans+=cnt*subs*ext
    return ans

@cache(None)
def constrained_fixed(n,d,r,t,a,s0,cR):
    m=(d-r)//2;z=a-s0;b=r-s0-cR
    if not 0<=cR<=r-s0 or not 0<=s0<=min(r,a) or not 0<=z<=min(m,2*m-b):return 0
    cp=cR-(cR%2)
    p0=pow2(-z)
    extra=pow2(b-2*m) if cR%2 else Fraction(0)
    tlo=max(pow2(-2*z),extra,2*p0-1)
    thi=pow2(-2*z+min(z,b))
    if tlo>thi:return 0
    total=0
    for ar in range(max(0,t-m),min(t,r)+1):
        proj=t-ar
        x=null_alt_ar(n,d,r,t,a-1,s0,cp,ar)
        y=null_alt_ar(n,d,r,t,a,s0,cp,ar)
        zz=max(y,null_alt_ar(n,d,r,t,a+1,s0,cp,ar))
        w=null_alt_ar(n,d,r,t,a+1,s0+1,cp,ar) if extra else 0
        slope=x-2*y+zz
        tau=thi if slope>=0 else tlo
        av=(1-2*p0)*x+2*p0*y+tau*slope+extra*(w-zz)
        assert av>=0,(n,d,r,t,a,s0,cR,ar,av,x,y,zz,w,p0,tlo,thi,extra)
        num=av*(1<<proj)
        total+=num.numerator//num.denominator
    return total

@cache(None)
def constrained_at(n,d,r,t,lo,hi):
    m=(d-r)//2
    return max((constrained_fixed(n,d,r,t,a,s,c)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(0,a-m),min(a,r)+1)
                for c in range(r-s+1)),default=0)

if __name__=='__main__':
    import time
    for args in [(45,71,19,36,20,21),(45,71,19,36,26,27),(45,72,18,37,28,29)]:
        t0=time.monotonic();print(args,flush=True)
        a=constrained_at(*args);b=smallrank_graph_at(*args[:4],1,*args[4:])
        print('new/old',float(a/b),'bits',a.bit_length(),b.bit_length(),'seconds',time.monotonic()-t0,flush=True)
