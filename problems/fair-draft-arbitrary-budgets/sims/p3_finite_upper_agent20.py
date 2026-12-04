#!/usr/bin/env python3
"""Exact rational certificate for uniform P3 finite construction.
No floating point is used in the proof inequalities.
"""
from fractions import Fraction as F

class I:
    def __init__(self,l,r=None):
        self.l=F(l); self.r=F(l if r is None else r)
        assert self.l<=self.r
    def __add__(self,other):
        other=as_i(other);return I(self.l+other.l,self.r+other.r)
    __radd__=__add__
    def __neg__(self):return I(-self.r,-self.l)
    def __sub__(self,other):return self+-as_i(other)
    def __rsub__(self,other):return as_i(other)+-self
    def __mul__(self,other):
        other=as_i(other);v=[a*b for a in [self.l,self.r] for b in [other.l,other.r]];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,other):
        other=as_i(other);assert other.l*other.r>0;return self*I(1/other.r,1/other.l)
    def __rtruediv__(self,other):return as_i(other)/self
    def __abs__(self):return I(0 if self.l<=0<=self.r else min(abs(self.l),abs(self.r)),max(abs(self.l),abs(self.r)))
    def __repr__(self):return f'[{self.l},{self.r}]'

def as_i(x):return x if isinstance(x,I) else I(x)

def certify():
    x=I(F(3850974126,10**10),F(3850974127,10**10))
    P=lambda X:36*X**4+648*X**3+3104*X**2-3924*X+1013
    assert P(x.l)>0>P(x.r)
    # P' increases on [0,2/5], and P'(2/5)<0.
    D=lambda X:144*X**3+1944*X**2+6208*X-3924
    assert D(F(2,5))<0
    c=F(21,4)-F(9,2)*x
    r=F(13,2)-7*x
    rho=I(F(1950466126,10**9),F(1950466128,10**9))
    assert rho.l**2<=r.l and rho.r**2>=r.r
    alpha=(6*x*x+26*x-5)/(26-28*x)
    beta=alpha*rho
    arows=[[-2*beta,2*(beta-rho),I(-3)],
           [3*beta,3*rho-2*beta,1-3*x],
           [3*rho-beta,beta-rho,I(0)],
           [-2*rho,I(0),I(2)]]
    b=[2,-1,-1,2]
    k=[2*rho-beta-F(1,2)-x,-rho+beta-(1-x)/2,
       (rho-beta)/2-x,rho-1+2*x]
    # Linear in L. Endpoints suffice for all L in [-43,-13].
    endpoint_uppers=[]
    for L in [-43,-13]:
        d=[F(1263*L-8125,10000),F(653*L-1733,10000),F(291*L+1025,10000)]
        t=(L-3*rho-4-2*x)/3
        upper=[]
        for row,bi,ki in zip(arows,b,k):
            value=sum(ai*di+abs(ai)*e for ai,di,e in zip(row,d,[F(1,2),F(1,2),F(3,2)]))+bi*t+ki
            assert value.r < -F(1,25), (L,value)
            upper.append(value.r)
        endpoint_uppers.append(upper)
    # Exact residual bounds for |dR|<7, |da|<4, |du|<3.
    remainder=[4*4+2*4*7+4+F(7,3)*3+1,
               4*4+3*4*7+F(3,2)*3*3+4+F(7,6)*3,
               F(3,2)*7*7+4*7+F(1,2)*4*4+F(3,2)*7+F(1,2)*4+F(1,3)*3,
               7*7+7+F(2,3)*3]
    assert max(remainder)<=125
    assert F(4000,25)>125
    assert 12*c.r<43 and 6*c.l-F(3,4000)*c.r>13
    print('endpoint leading upper bounds (rational, rounded outward to 1e-6):')
    for L,us in zip([-43,-13],endpoint_uppers):
        print(L, [str(F(-((-v.numerator*10**6)//v.denominator),10**6)) for v in us])
    print('remainder abs bounds:',remainder)
    print('CERTIFICATE PASS: h>=4000, -43<=L<=-13, all four defects negative')

if __name__=='__main__':certify()
