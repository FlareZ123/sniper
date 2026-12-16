#!/usr/bin/env python3
"""Radical-preserving hyperplane averaging for h-null graph intersections."""
from functools import lru_cache as cache
from fractions import Fraction
from tight import G,I,L,icap,high,iso
from section143 import border_expect
from radical143 import extcount,null_graph_fixed,null_graph_range
from constrained_rankone117 import pow2

@cache(None)
def symiso_type(c,p,alternating=None):
    if c==0:return int(p==0)
    if alternating is True:return I(c//2,p) if c%2==0 else 0
    non=I((c-1)//2,p) if c%2 else iso(c-1,1,p)
    if alternating is False or c%2:return non
    return max(I(c//2,p),non)

@cache(None)
def zero_ar(n,d,r,t,a,s0,cR,ar,alternating=None):
    if not 0<=cR<=r-s0 or d<r or (d-r)%2:return 0
    if alternating is True and cR%2:return 0
    m=(d-r)//2;z=a-s0;b0=r-s0-cR;proj=t-ar
    if not 0<=s0<=min(r,a) or not 0<=z<=min(m,2*m-b0):return 0
    if not 0<=proj<=m or not 0<=ar<=min(t,r):return 0
    ext=extcount(n,d,r,t,ar)
    if not ext:return 0
    ans=0
    for s in range(s0+1):
        for e in range(b0+1):
            p=ar-s-e
            if not 0<=p<=cR//2:continue
            j=s+e
            cntJ=G(s0,s)*G(b0,e)*(1<<(e*(s0-s)))
            cnt=cntJ*symiso_type(cR,p,alternating)*(1<<(p*(r-cR-j)))
            if not cnt:continue
            rr=r-ar-p;cap=2*(m-proj);mult=1<<(proj*rr)
            avg=max(border_expect(m,cap,cR-2*p,b0-e,0,x) for x in range(max(0,z-e),min(m,z+e)+1))
            avg=min(high(m,cap),avg)
            subs=min(mult*I(m,proj),mult*icap(2*m-e,e,proj),mult*avg*G(m,proj)//L(m-proj))
            ans+=cnt*subs*ext
    return ans

def floor(q):return q.numerator//q.denominator

@cache(None)
def nonalt_fixed_ar(n,d,r,t,a,s0,c,ar):
    """Original radical form nonalternating. q_R !=0 so every kerQ meets R."""
    old=zero_ar(n,d,r,t,a,s0,c,ar,False)
    if not old or c==0:return old
    m=(d-r)//2;z=a-s0;b=r-s0-c;bp=t-ar
    cp=c-2+(c%2)
    F=lambda aa,ss:zero_ar(n,d-1,r-1,t,aa,ss,cp,ar,True)
    x=F(a-1,s0);y=F(a,s0);zz=max(y,F(a+1,s0))
    extra=pow2(b-2*m) if c%2==0 else Fraction(0)
    w=F(a+1,s0+1) if extra else 0
    p0=pow2(-z);tlo=max(pow2(-2*z),extra,2*p0-1);thi=pow2(-2*z+min(z,b))
    if tlo>thi:return old
    slope=x-2*y+zz;tau=thi if slope>=0 else tlo
    av=(1-2*p0)*x+2*p0*y+tau*slope+extra*(w-zz)
    assert av>=0
    return min(old,floor(av*(1<<bp)))

@cache(None)
def alt_hyperplane_average(n,d,r,t,a,s0,c,arH):
    """Uniform upper average over s in W/R, assigning value0 to s=0.
    W_H has d-1 and radical r+1. Generic radical rank c+2, with an exact
    small probability for lower radical rank and common-kernel growth.
    """
    m=(d-r)//2;z=a-s0;b=r-s0-c
    def F(aa,ss,cc):
        alt=True if cc==c else (False if cc==c+1 else None)
        return zero_ar(n,d-1,r+1,t,aa,ss,cc,arH,alt)
    As=range(a-1,a+2);Cs=range(c,c+3)
    x=F(a-1,s0,c+2);y=F(a,s0,c+2);zz=max(y,F(a+1,s0,c+2))
    dc=max((max(0,F(aa,s0,cc)-F(aa,s0,c+2)) for aa in As for cc in (c,c+1)),default=0)
    ds=[0]+[max((max(0,F(aa,s0+j,cc)-F(aa,s0,cc)) for aa in As for cc in Cs),default=0) for j in (1,2)]
    p0=pow2(-z);pc=pow2(-b);best=Fraction(0)
    for j in range(min(b,z)+1):
        tau=pow2(-2*z+j)
        p1=Fraction((1<<b)+(1<<(z+1))-3*(1<<j),1<<(2*m))
        p2=Fraction((1<<j)-1,1<<(2*m))
        av=(1-2*p0)*x+2*p0*y+tau*(x-2*y+zz)+pc*dc+p1*ds[1]+p2*ds[2]
        assert av>=0
        best=max(best,av)
    return best

@cache(None)
def alt_fixed_ar(n,d,r,t,a,s0,c,ar):
    old=zero_ar(n,d,r,t,a,s0,c,ar,True)
    m=(d-r)//2;bp=t-ar
    if not old or not m:return old
    total=1<<(2*m);out=old
    if bp:
        # s in image(U)\{0}; new radical intersection has dimension ar+1.
        av=alt_hyperplane_average(n,d,r,t,a,s0,c,ar+1)
        out=min(out,floor(av*total/((1<<bp)-1)))
    if bp<m:
        # s in image(U)^perp \ image(U); new radical intersection remains ar.
        av=alt_hyperplane_average(n,d,r,t,a,s0,c,ar)
        out=min(out,floor(av*total/((1<<(2*m-bp))-(1<<bp))))
    return out

@cache(None)
def hyper_fixed(n,d,r,t,a,s0,c,alternating):
    m=(d-r)//2;b=r-s0-c;z=a-s0
    if not 0<=c<=r-s0 or not 0<=s0<=min(r,a) or not 0<=z<=min(m,2*m-b):return 0
    if alternating and c%2:return 0
    if not alternating and not c:return 0
    fn=alt_fixed_ar if alternating else nonalt_fixed_ar
    return sum(fn(n,d,r,t,a,s0,c,ar) for ar in range(max(0,t-m),min(t,r)+1))

@cache(None)
def hyper_at(n,d,r,t,lo,hi):
    m=(d-r)//2
    return max((hyper_fixed(n,d,r,t,a,s,c,alt)
                for a in range(max(0,lo),min(hi,m+r)+1)
                for s in range(max(0,a-m),min(a,r)+1)
                for c in range(r-s+1)
                for alt in (True,False)),default=0)

if __name__=='__main__':
    import time
    for args in [(45,70,20,35,30,31),(45,72,18,36,28,29)]:
        now=time.monotonic();print(args,flush=True)
        a=hyper_at(*args);b=null_graph_range(*args)
        print('new/old',float(a/b),'bits',a.bit_length(),b.bit_length(),'seconds',time.monotonic()-now,flush=True)
