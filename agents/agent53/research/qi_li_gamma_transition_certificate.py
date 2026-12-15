#!/usr/bin/env python3
"""Exact integer interval certificate for Qi-Li gamma threshold.

All numerical endpoints are integers on the grid 2**-100.
No float, special-function library, or external data are used.
Proof of analytic reductions and remainder bounds:
qi-li-gamma-monotonicity-transition.md.
"""
from functools import lru_cache

S = 1 << 100
def ceildiv(a, b):
    return -((-a) // b)

class I:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo, hi=None, raw=False):
        if raw:
            self.lo, self.hi = lo, lo if hi is None else hi
        else:
            assert isinstance(lo, int) and (hi is None or isinstance(hi, int))
            self.lo, self.hi = lo*S, (lo if hi is None else hi)*S
        assert self.lo <= self.hi
    @staticmethod
    def raw(lo, hi=None):
        return I(lo, hi, raw=True)
    @staticmethod
    def rat(p, q):
        assert q > 0
        return I.raw(p*S//q, ceildiv(p*S,q))
    def __add__(a,b):
        if isinstance(b,int): b=I(b)
        return I.raw(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I.raw(-a.hi,-a.lo)
    def __sub__(a,b): return a+(-b)
    def __rsub__(a,b): return -a+b
    def __mul__(a,b):
        if isinstance(b,int): b=I(b)
        z=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return I.raw(min(z)//S,ceildiv(max(z),S))
    __rmul__=__mul__
    def recip(a):
        assert a.lo>0 or a.hi<0
        return I.raw(S*S//a.hi,ceildiv(S*S,a.lo))
    def __truediv__(a,b):
        if isinstance(b,int): b=I(b)
        return a*b.recip()
    def __rtruediv__(a,b): return a.recip()*b
    def __pow__(a,n):
        assert isinstance(n,int) and n>=0
        z=I(1)
        while n:
            if n&1: z=z*a
            n//=2
            if n: a=a*a
        return z

def log_atanh(p,q):
    # log((1+u)/(1-u)); u=p/q in [0,1/3].
    assert 0<=3*p<=q
    u=I.rat(p,q)
    v=u*u
    t=u
    a=I(0)
    for j in range(40):
        a=a+2*t/(2*j+1)
        t=t*v
    # remainder <= 3**(-80), from sum of geometric majorant
    return a+I.raw(0,ceildiv(S,3**80))

LOG2=log_atanh(1,3)
@lru_cache(maxsize=16384)
def log_scalar(v):
    assert v>0
    k=v.bit_length()-S.bit_length()
    if k>=0: p,q=v,S<<k
    else: p,q=v<<(-k),S
    assert q<=p<2*q
    return log_atanh(p-q,p+q)+k*LOG2

def log(a):
    assert a.lo>0
    return I.raw(log_scalar(a.lo).lo,log_scalar(a.hi).hi)

def atan_inverse(q):
    a=I(0)
    for j in range(50):
        a=a+I.rat((-1)**j,(2*j+1)*q**(2*j+1))
    e=ceildiv(S,101*q**101)
    return a+I.raw(-e,e)

PI=16*atan_inverse(5)-4*atan_inverse(239)
LOG2PI=log(2*PI)
HALF=I.rat(1,2)

@lru_cache(maxsize=16384)
def special_point(v):
    x=I.raw(v)
    z=x+30
    L=(z-HALF)*log(z)-z+HALF*LOG2PI+1/(12*z)-1/(360*z**3)
    P=log(z)-1/(2*z)-1/(12*z**2)+1/(120*z**4)
    P1=1/z+1/(2*z**2)+1/(6*z**3)-1/(30*z**5)
    P2=-1/z**2-1/z**3-1/(2*z**4)+1/(6*z**6)
    L=L+I.raw(0,(1/(1260*z**5)).hi)
    P=P+I.raw(-(1/(252*z**6)).hi,0)
    P1=P1+I.raw(0,(1/(42*z**7)).hi)
    P2=P2+I.raw(-(1/(6*z**8)).hi,0)
    product=I(1)
    for j in range(30):
        u=x+j
        product=product*u
        P=P-1/u
        P1=P1+1/u**2
        P2=P2-2/u**3
    L=L-log(product)
    return L,P,P1,P2

def special(x):
    a,b=special_point(x.lo),special_point(x.hi)
    # L,P increase, P1 decreases, P2 increases on [2,infty).
    return (I.raw(a[0].lo,b[0].hi),I.raw(a[1].lo,b[1].hi),
            I.raw(b[2].lo,a[2].hi),I.raw(a[3].lo,b[3].hi))

def derivatives(x,t,n):
    L,P,P1,P2=special(x)
    A=x*x+t
    B=x+t
    D=log(A/B)
    D1=2*x/A-1/B
    if n==0: return P*D-L*D1
    D2=2*(t-x*x)/A**2+1/B**2
    if n==1: return P1*D-L*D2
    D3=4*x*(x*x-3*t)/A**3-2/B**3
    assert n==2
    return P2*D+P1*D1-P*D2-L*D3

def positive_on(a,b,t):
    # Midpoint form using an interval enclosure for G' on the complete cell.
    cells=[(a*S,b*S,0)]
    accepted=0
    min_lo=None
    while cells:
        lo,hi,depth=cells.pop()
        x=I.raw(lo,hi)
        y=derivatives(x,t,0)
        if y.lo<=0:
            mid=(lo+hi)//2
            y=derivatives(I.raw(mid),t,0)+derivatives(x,t,1)*I.raw(lo-mid,hi-mid)
        if y.lo>0:
            accepted+=1
            min_lo=y.lo if min_lo is None else min(min_lo,y.lo)
            continue
        assert depth<28, ("positivity unresolved",lo,hi,y.lo,y.hi)
        mid=(lo+hi)//2
        assert lo<mid<hi
        cells.extend(((lo,mid,depth+1),(mid,hi,depth+1)))
    print("G positive",a,b,"tau",t.lo//S,t.hi//S,
          "cells",accepted,"minimum certified scaled lower",min_lo,flush=True)

def convex_box():
    # 16 exact parameter slices. Adaptive x subdivision in each.
    accepted=0
    min_lo=None
    for j in range(16):
        t=I.raw(212*S+j*S//16,212*S+(j+1)*S//16)
        cells=[(8*S,10*S,0)]
        while cells:
            lo,hi,depth=cells.pop()
            y=derivatives(I.raw(lo,hi),t,2)
            if y.lo>0:
                accepted+=1
                min_lo=y.lo if min_lo is None else min(min_lo,y.lo)
                continue
            assert depth<24, ("convexity unresolved",lo,hi,t.lo,t.hi,y.lo,y.hi)
            mid=(lo+hi)//2
            assert lo<mid<hi
            cells.extend(((lo,mid,depth+1),(mid,hi,depth+1)))
    print("G_xx positive on full [8,10]x[212,213]",
          "cells",accepted,"minimum certified scaled lower",min_lo,flush=True)

if __name__=="__main__":
    positive_on(2,64,I(212))
    positive_on(2,8,I(213))
    positive_on(10,64,I(213))
    g=derivatives(I(9),I(213),0)
    assert g.hi<0, ("negative witness failed",g.lo,g.hi)
    print("G(9,213)<0: scaled upper",g.hi,flush=True)
    convex_box()
    print("ALL FOUR EXACT CERTIFICATE OBLIGATIONS PASSED",flush=True)
