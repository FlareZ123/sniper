#!/usr/bin/env python3
"""Exact rational interval certificate for the rectangular Blaschke threshold."""
from fractions import Fraction as F

S=10**18
def floor_grid(x): return F(x.numerator*S//x.denominator,S)
def ceil_grid(x): return -floor_grid(-x)
class I:
    def __init__(self,l,h=None):
        self.l=floor_grid(F(l))
        self.h=ceil_grid(F(l if h is None else h))
        assert self.l<=self.h
    def __add__(self,o):
        o=as_i(o); return I(self.l+o.l,self.h+o.h)
    __radd__=__add__
    def __neg__(self): return I(-self.h,-self.l)
    def __sub__(self,o): return self+-as_i(o)
    def __rsub__(self,o): return as_i(o)+-self
    def __mul__(self,o):
        o=as_i(o); v=[a*b for a in (self.l,self.h) for b in (o.l,o.h)]
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=as_i(o)
        assert not o.l<=0<=o.h
        return self*I(1/o.h,1/o.l)
    def __rtruediv__(self,o): return as_i(o)/self
    def __pow__(self,n):
        assert n>=0
        z=I(1)
        for _ in range(n): z=z*self
        return z

def as_i(x): return x if isinstance(x,I) else I(x)

def arctan_bounds(x,N):
    # x in (0,1), alternating series.
    z=sum(((-1)**n*x**(2*n+1)/F(2*n+1) for n in range(N)),F(0))
    next_term=(-1)**N*x**(2*N+1)/F(2*N+1)
    return I(min(z,z+next_term),max(z,z+next_term))

def exp_pos_bounds(x):
    assert 0<=x<200
    # Positive Taylor terms; after N=400 the remainder ratio <= x/(N+2).
    N=400
    term=F(1); total=term
    for j in range(1,N+1):
        term=term*x/j
        total+=term
    next_term=term*x/(N+1)
    return total,total+next_term/(1-x/(N+2))

def expneg(x):
    x=as_i(x)
    lo,_=exp_pos_bounds(x.l)
    _,hi=exp_pos_bounds(x.h)
    return I(1/hi,1/lo)

def main():
    # Machin's identity, with exact alternating-series remainder.
    pi=16*arctan_bounds(F(1,5),18)-4*arctan_bounds(F(1,239),8)
    a=I(2); d=I(F(9,10)); L=1+d
    def k(n): return pi*(2*n+1)/(2*a)
    N=512
    s2=I(0);s3=I(0)
    for n in range(N):
        kk=k(n)
        s2=s2+(-1)**n/kk**2
        s3=s3+(-1)**n/kk**3
    # Alternating remainder is no larger than the first omitted term.
    s2=s2+I(-1/k(N).l**2,1/k(N).l**2)
    s3=s3+I(-1/k(N).l**3,1/k(N).l**3)
    J=I(0);h1=I(0);h2=I(0)
    M=16
    for n in range(M):
        kk=k(n); w=expneg(kk*L)
        tanh=(1-w)/(1+w)
        coth=(1+w*w)/(1-w*w)
        csch=2*w/(1-w*w)
        ratio=expneg(kk)*(1-expneg(2*kk*d))/(1-w*w)
        J=J+(-1)**n*(4*pi/a)*ratio/kk
        h1=h1+(-1)**n*(tanh-1)/kk**2
        h2=h2+(-1)**n*(a*a*(tanh-1)+(coth-1)-d*d*csch)/kk**2
    # Absolute geometric tails for the exponentially decaying corrections.
    kk=k(M);w=expneg(kk*L)
    r=expneg(pi/a);rL=expneg(pi*L/a)
    assert w.h<F(1,2)
    jtail=(8*pi/a)*expneg(kk)/(kk*(1-r))
    h1tail=2*w/(kk**2*(1-rL))
    h2tail=14*w/(kk**2*(1-rL))
    J=J+I(-jtail.h,jtail.h)
    h1=h1+I(-h1tail.h,h1tail.h)
    h2=h2+I(-h2tail.h,h2tail.h)
    C1=4/a*(s2+h1)
    C2=16/a*((a*a+1)*s2-2*s3+h2)
    print("C1 interval:",float(C1.l),float(C1.h))
    print("C2 interval:",float(C2.l),float(C2.h))
    print("J interval:",float(J.l),float(J.h))
    assert 0<C1.l and C1.h<F(1789,1000)
    assert 0<C2.l and C2.h<F(491,100)
    assert J.l>F(2685,1000)
    # K=(2/3)*sqrt(3*C2/C1)*C1^2/J^2.
    # Square the desired bound and use monotonicity of C1^3*C2/J^4.
    upper_K_sq=F(4,3)*F(1789,1000)**3*F(491,100)/F(2685,1000)**4
    assert upper_K_sq<F(17,20)**2
    print("PASS: exact rational certificate K_rectangle < 17/20")
if __name__=="__main__":
    main()
