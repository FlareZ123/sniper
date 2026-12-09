"""Integer outward intervals for regular Reuleaux certificates (stdlib)."""
from fractions import Fraction as F
from math import isqrt, factorial
S=1<<160

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

class I:
    __slots__=('l','h')
    def __init__(self,l,h=None,raw=False):
        if raw:
            self.l,self.h=l,h
        else:
            l=F(l);h=l if h is None else F(h)
            self.l=(l.numerator*S)//l.denominator
            self.h=ceildiv(h.numerator*S,h.denominator)
        assert self.l<=self.h
    @staticmethod
    def raw(l,h):return I(l,h,raw=True)
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I.raw(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I.raw(-a.h,-a.l)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+I(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        t=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I.raw(min(t)//S,ceildiv(max(t),S))
    __rmul__=__mul__
    def sq(a):
        lo=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
        hi=max(a.l*a.l,a.h*a.h)
        return I.raw(lo//S,ceildiv(hi,S))
    def sqrt(a):
        assert a.l>=0
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        if h*h<a.h*S:h+=1
        return I.raw(l,h)
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        assert b.l>0
        # extremize reciprocal before multiply
        return a*I.raw(S*S//b.h,ceildiv(S*S,b.l))

def atan_bounds(z,N=80):
    # z in (0,1), alternating series with N even
    assert 0<z<1 and N%2==0
    q=sum(((-1)**k*z**(2*k+1)/F(2*k+1) for k in range(N)),F(0))
    return q,q+z**(2*N+1)/F(2*N+1)

def pi_interval():
    a,b=atan_bounds(F(1,5));c,d=atan_bounds(F(1,239))
    # Machin's identity follows from the tangent addition formula.
    return I(16*a-4*d,16*b-4*c)

def trig(a,cosine=False):
    # exact rational Taylor at center, plus 1-Lipschitz argument error.
    x=F(a.l+a.h,2*S);err=F(a.h-a.l,2*S)
    terms=48;parity=0 if cosine else 1
    p=sum(((-1)**k*x**(2*k+parity)/factorial(2*k+parity) for k in range(terms)),F(0))
    # degree 2(terms-1)+parity, Lagrange remainder
    deg=2*(terms-1)+parity
    err+=abs(x)**(deg+1)/factorial(deg+1)
    return I(p-err,p+err)

