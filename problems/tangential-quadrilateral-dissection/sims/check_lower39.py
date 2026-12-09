#!/usr/bin/env python3
"""Independent interval certificate of the pentagon's min-four lower bound.
Tests the weighted-triangle blocker inequalities, not the seam-coordinate
polynomials used in the original witness. No floating point arithmetic.
"""
from fractions import Fraction as Q
from math import isqrt

D = 10**12
class I:
    def __init__(self,l,h=None):
        self.l=Q(l); self.h=self.l if h is None else Q(h)
        assert self.l<=self.h
    @staticmethod
    def as_i(x): return x if isinstance(x,I) else I(x)
    def __add__(self,o):
        o=I.as_i(o); return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self): return I(-self.h,-self.l)
    def __sub__(self,o): return self+-I.as_i(o)
    def __rsub__(self,o): return I.as_i(o)+-self
    def __mul__(self,o):
        o=I.as_i(o); p=[a*b for a in (self.l,self.h) for b in (o.l,o.h)]
        return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I.as_i(o); assert o.l>0 or o.h<0
        return self*I(1/o.h,1/o.l)
    def sq(self):
        a=self.l**2; b=self.h**2
        return I(0 if self.l<=0<=self.h else min(a,b),max(a,b))
    def sqrt(self):
        assert self.l>=0
        def f(q): return isqrt(q.numerator*D*D//q.denominator)
        return I(Q(f(self.l),D),Q(f(self.h)+1,D))
    def out(self):
        return (self.l.numerator*D//self.l.denominator,
                -((-self.h.numerator*D)//self.h.denominator))

def add(a,b): return tuple(x+y for x,y in zip(a,b))
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def scale(a,t): return tuple(x*t for x in a)
def norm2(a): return sum(x.sq() for x in a)
def norm(a): return norm2(a).sqrt()
def gap(a,b,ra,rb): return norm(sub(a,b))-ra-rb

P=[tuple(map(I,p)) for p in [(4,4),(0,2),(0,1),(1,0),(2,0)]]
r=I(2).sqrt()/2; ell=2*I(5).sqrt()
s=[ell-1+r,1-r,r,r,1-r]
assert all(z.l>0 for z in s)
for i in range(5):
    j=(i+2)%5
    g=gap(P[i],P[j],s[i],s[j]); assert g.l>0
    print('diagonal',i,j,'gap in',g.out(),'/ 10^12')
# At a candidate three-spoke partition, the middle endpoint X of the
# opposite edge must be the signed contact. Use a single blocked edge in
# each of the five resulting weighted triangles.
blocked=[(1,2,0),(0,2,1),(1,2,0),(0,2,1),(0,1,2)]
for i,(a,b,c) in enumerate(blocked):
    j,k,l=(i+2)%5,(i+3)%5,(i+4)%5
    X=add(P[k],scale(sub(P[l],P[k]),s[k]/(s[k]+s[l])))
    Qs=[P[i],P[j],X]; rs=[s[i],s[j],I(0)]
    d=norm(sub(Qs[b],Qs[a])); m=(d-rs[a]-rs[b])/2
    assert m.l>0
    center=add(Qs[a],scale(sub(Qs[b],Qs[a]),(rs[a]+m)/d))
    margin=norm2(sub(center,Qs[c]))-(rs[c]+m).sq()
    assert margin.h<0
    print('star',i,'blocked pair',a,b,'squared margin in',margin.out(),'/ 10^12')
print('PASS: all diagonals strictly positive gap; all five star triangles strictly blocked.')
