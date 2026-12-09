#!/usr/bin/env python3
"""Exact rational interval certificate: symmetric Gaussian optimum for 2<=x<=12/5.

The crossing D(h,z)=0 is increasing in h and decreasing in z on the
given rectangle (proved analytically in the manuscript). Thus the root
brackets at the two h endpoints enclose the entire curve segment.
No floating-point calculation is used in assertions.
"""
from fractions import Fraction as F
from functools import lru_cache

class I:
    def __init__(self,l,u=None):
        if isinstance(l,I):
            self.l,self.u=l.l,l.u
        else:
            self.l,self.u=F(l),F(l if u is None else u)
    def __add__(self,o):
        o=I(o); return I(self.l+o.l,self.u+o.u)
    __radd__=__add__
    def __neg__(self):
        return I(-self.u,-self.l)
    def __sub__(self,o):
        return self+-I(o)
    def __rsub__(self,o):
        return I(o)+-self
    def __mul__(self,o):
        o=I(o)
        vals=[self.l*o.l,self.l*o.u,self.u*o.l,self.u*o.u]
        return I(min(vals),max(vals))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o)
        if o.l<=0<=o.u:
            raise ZeroDivisionError()
        return self*I(1/o.u,1/o.l)
    def __rtruediv__(self,o):
        return I(o)/self
    def __pow__(self,n):
        assert n>=0
        if n==0:
            return I(1)
        if n==2:
            return I(0 if self.l<=0<=self.u else min(self.l**2,self.u**2),
                     max(self.l**2,self.u**2))
        return self**(n-1)*self

def dc(h,z):
    return h*h*(-3*z**3+6*z*z-5*z+2)+h*(6*z*z-9*z+4)-4*z+2

@lru_cache(None)
def root_br(h):
    lo,hi=F(7,10),F(6,7)
    assert dc(h,lo)>0 and dc(h,hi)<=0
    for _ in range(28):
        m=(lo+hi)/2
        if dc(h,m)>0:
            lo=m
        else:
            hi=m
    assert dc(h,lo)>0 and dc(h,hi)<=0
    return lo,hi

def cert(a,b):
    h=I(a,b); z=I(root_br(a)[0],root_br(b)[1])
    x=h+1; w=x-h*z; u=x-h*z*z
    a1=-h/w; b1=1/z; a2=-2*h*z/u; b2=w/(z*(x-h*z/2))
    A1=-h*h/(w*w); B1=-1/(z*z)
    A2=-2*h*(x+h*z*z)/(u*u); B2=-1/(z*z)-h*h/((2*x-h*z)**2)
    r=a1+b1; s=a2+b2
    c2=r/(2*r-s); c1=-s/(2*r-s)
    d2=-(a1-b1)/(a2-b2)
    L=-(a1*c1+a2*c2)/2; E=-(a1+a2*d2)
    Q=-((A1+B1)*c1+(A2+B2)*c2)/2
    J=-((A1-B1)+(A2-B2)*d2)
    return J**2*L**2-2*E**2*Q**2

def main():
    stack=[(F(1),F(7,5),0)]
    n=0; deep=0; minv=None
    while stack:
        a,b,d=stack.pop()
        try:
            v=cert(a,b); good=v.l>0
        except ZeroDivisionError:
            good=False
        if good:
            n+=1; deep=max(deep,d)
            minv=v.l if minv is None else min(minv,v.l)
        else:
            assert d<20, (a,b,d)
            mid=(a+b)/2
            stack.extend([(a,mid,d+1),(mid,b,d+1)])
    assert (n,deep)==(96,8)
    assert minv>F(1,500)
    print("PASS: 96 rational h intervals, depth 8, sign lower bound > 1/500")
    print("Smallest interval lower endpoint (display only):",float(minv))

if __name__=="__main__":
    main()
