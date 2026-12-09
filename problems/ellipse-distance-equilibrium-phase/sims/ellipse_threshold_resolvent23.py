#!/usr/bin/env python3
"""Exact dyadic interval bounds for the threshold resolvent sign (Agent23).
No float is used for any acceptance. Q=2**40, directed integer rounding.
The fixed threshold bracket 13/5 < a_* < 2601/1000 is from the accepted
phase theorem. This checks every a in that closed rational interval.
"""
from math import isqrt
from fractions import Fraction
Q=1<<40
def ceildiv(n,d):
    assert d>0
    return -((-n)//d)
class I:
    __slots__=("lo","hi")
    def __init__(self,l,h=None,raw=False):
        if raw:
            self.lo,self.hi=l,h
        else:
            l=Fraction(l); h=l if h is None else Fraction(h)
            self.lo=l.numerator*Q//l.denominator
            self.hi=ceildiv(h.numerator*Q,h.denominator)
        assert self.lo<=self.hi
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.lo+b.lo,a.hi+b.hi,True)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo,True)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+-I(b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):b=I(b)
        z=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return I(min(z)//Q,ceildiv(max(z),Q),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):b=I(b)
        assert b.lo>0,(b.lo,b.hi)
        z=[(x*Q,y) for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return I(min(n//d for n,d in z),max(ceildiv(n,d) for n,d in z),True)
    def __rtruediv__(a,b):return I(b)/a
    def sq(a):
        l=0 if a.lo<=0<=a.hi else min(a.lo*a.lo,a.hi*a.hi)
        h=max(a.lo*a.lo,a.hi*a.hi)
        return I(l//Q,ceildiv(h,Q),True)
    def sqrt(a):
        assert a.lo>=0
        l=isqrt(a.lo*Q);h=isqrt(a.hi*Q)
        if h*h<a.hi*Q:h+=1
        return I(l,h,True)
    def abs(a):
        return I(0 if a.lo<=0<=a.hi else min(abs(a.lo),abs(a.hi)),max(abs(a.lo),abs(a.hi)),True)
    def invpow3(a):return 1/(a*a.sqrt())
    def clamp_positive(a):return I(max(0,a.lo),max(0,a.hi),True)
    def upper(a):return Fraction(a.hi,Q)
    def lower(a):return Fraction(a.lo,Q)

def check(n=128):
    a=I(Fraction(13,5),Fraction(2601,1000)); a2=a.sq()
    grid=[I(Fraction(i,n),Fraction(i+1,n)) for i in range(n)]
    rho=0; norm=I(0)
    for q in grid:
        s=( (1-q.sq()).sq()+4*a2*q.sq() ).sqrt()/(1+q.sq())
        # k1(t)=-d/dy k(t,y) at y=T from the y>=t smooth branch.
        den=(2*(1+q.sq())).sqrt()
        sn=(1-q)/den;cs=(1+q)/den
        sd=1+(a2-1)*sn.sq(); sc=1+(a2-1)*cs.sq()
        k1=a2*(sn*sd.invpow3()*(3*(a2-1)*cs.sq()/sd-1)
            +cs*sc.invpow3()*(1-3*(a2-1)*sn.sq()/sc))/(4*s)
        norm += (s/a)*k1.sq()*(2/(1+q.sq()))/n
        # J_a(q,p)/S is k(t,y)*dy/dp. Sum interval sup on p-cells.
        row=I(0); fac=a2*(1+q.sq())/(2*s)
        for p in grid:
            c=1+q*p; d=q-p;e=1-q*p;f=q+p
            k=fac*(f*(c.sq()+a2*d.sq()).invpow3()
                    -d.abs()*(e.sq()+a2*f.sq()).invpow3()
                    +e*(d.sq()+a2*c.sq()).invpow3()
                    -c*(f.sq()+a2*e.sq()).invpow3())
            row+=k.clamp_positive()/n
        rho=max(rho,row.hi)
    # Weighted Schur bound: H <= norm/(1-rho).
    rho=Fraction(rho,Q); N=norm.upper()
    D=(a*(3*a2-4)/8).lower()
    print("cells",n*n,"rho upper",rho,"weighted norm upper",N,
          "corner coefficient lower",D,flush=True)
    assert rho<1
    H=N/(1-rho)
    print("H upper",H,"positive difference lower",D-H,flush=True)
    assert D-H>0
    return rho,N,D-H
if __name__=="__main__":
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 128)
