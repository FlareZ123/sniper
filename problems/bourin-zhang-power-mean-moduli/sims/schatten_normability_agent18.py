"""Directed rational intervals for finite 3x3 nonnormability witnesses.

The analytic theorem is in ../im-results/schatten-normability-agent18.md.
No float arithmetic is used in acceptance tests.
"""
from fractions import Fraction as Q
from math import isqrt

BITS = 220
S = 1 << BITS

def rootfloor(n, k):
    if k == 1: return n
    if k == 2: return isqrt(n)
    if n == 0: return 0
    lo, hi = 0, 1 << ((n.bit_length()+k-1)//k)
    while hi-lo > 1:
        m = (lo+hi)//2
        if m**k <= n: lo = m
        else: hi = m
    return lo

def boundpow(x, a):
    x, a = Q(x), Q(a)
    assert x >= 0 and a > 0
    if x == 0: return Q(0), Q(0)
    n, d = a.numerator, a.denominator
    v = x**n * S**d
    l = rootfloor(v.numerator//v.denominator, d)
    assert l**d <= v < (l+1)**d
    return Q(l,S), Q(l+1,S)

class I:
    def __init__(self,l,h=None):
        self.l,self.h = Q(l),Q(l if h is None else h)
        assert self.l <= self.h
    def __add__(a,b):
        b=iv(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a): return I(-a.h,-a.l)
    def __sub__(a,b): return a + (-iv(b))
    def __mul__(a,b):
        b=iv(b); v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b); assert b.l>0 or b.h<0
        return a*I(1/b.h,1/b.l)
    def sq(a):
        l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
        return I(l,max(a.l*a.l,a.h*a.h))
    def pow(a,p):
        p=Q(p)
        if p==0: return I(1)
        if p<0: return I(1)/a.pow(-p)
        assert a.l>=0
        return I(boundpow(a.l,p)[0],boundpow(a.h,p)[1])

def iv(x): return x if isinstance(x,I) else I(x)

def score(p,q,row,x,y,epsilon):
    """Omit common positive factor 2**(-1/p) from F_{p,q}."""
    eta=I(epsilon).pow(p)
    z=I(x*x+y*y)
    k=z.pow(p/2-1); s=z.pow(p/2)
    a=1+eta*k*x*x
    b=eta*k*x*y
    d=eta*k*y*y
    det=d
    other=1+eta*s
    if row==3:
        d=d+eta*s
        det=d+eta*eta*k*x*x*s
        other=I(1)
    lam=(a+d+((a-d).sq()+4*b.sq()).pow(Q(1,2)))/2
    small=det/lam
    if q is None:
        return I(max(lam.l,other.l),max(lam.h,other.h)).pow(1/p)
    return (lam.pow(q/p)+small.pow(q/p)+other.pow(q/p)).pow(1/q)

def witness(p,q):
    p=Q(p); q=None if q is None else Q(q)
    row=2 if q is not None and q<p else 3
    assert p!=2 and p!=q
    if p<2:
        endpoints=((Q(1),Q(1)),(Q(-1),Q(1))) if row==2 else ((Q(1),Q(1)),(Q(1),Q(-1)))
    else:
        # For our rational tests, 2p/(p-2) is integral.
        exponent=2*p/(p-2)
        assert exponent.denominator==1
        t=Q(1,2**exponent.numerator)
        endpoints=((Q(2),Q(0)),(Q(0),2*t)) if row==2 else ((Q(0),Q(2)),(2*t,Q(0)))
    mid=tuple((a+b)/2 for a,b in zip(*endpoints))
    # Go sufficiently close to A0. The certificate checks the finite
    # midpoint inequality; it does not infer a limit from a numerical test.
    for e in (8,16,24,32):
        epsilon=Q(1,2**e)
        a,b=[score(p,q,row,x,y,epsilon) for x,y in endpoints]
        c=score(p,q,row,*mid,epsilon)
        gap=c-(a+b)/2
        if gap.l>0:
            print("PASS",str(p),str(q),row,"epsilon=2^-"+str(e),
                  "lower gap numerator in units 2^-160:",gap.l*(1<<160)//1)
            return
    raise AssertionError((p,q,row))

if __name__=="__main__":
    for p,q in [(Q(3,2),1),(3,2),(4,1),(Q(3,2),2),
                (3,4),(1,2),(Q(1,2),1),(3,None),(Q(3,2),None)]:
        witness(p,q)
