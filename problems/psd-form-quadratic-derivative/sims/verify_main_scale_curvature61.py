#!/usr/bin/env python3
"""Exact rational interval certificate for mean-zero main-column scale curvature."""
from fractions import Fraction as Q
from math import isqrt
class I:
    def __init__(self,a,b=None):
        if isinstance(a,I): self.a,self.b=a.a,a.b
        else: self.a,self.b=Q(a),Q(a if b is None else b)
        assert self.a<=self.b
    def __add__(self,v):
        v=I(v);return I(self.a+v.a,self.b+v.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,v):return self+-I(v)
    def __rsub__(self,v):return I(v)+-self
    def __mul__(self,v):
        v=I(v);z=[a*b for a in (self.a,self.b) for b in (v.a,v.b)];return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(self,v):
        v=I(v);assert v.a>0 or v.b<0;return self*I(1/v.b,1/v.a)
    def __rtruediv__(self,v):return I(v)/self
    def __pow__(self,n):
        assert n>=0
        y=I(1)
        for _ in range(n):y=y*self
        return y
    def sqrt(self):
        assert self.a>0
        N=10**45
        floor=lambda v:isqrt(v.numerator*N*N//v.denominator)
        return I(Q(floor(self.a),N),Q(floor(self.b)+1,N))
    def inside(self,a,b):assert Q(a)<self.a<=self.b<Q(b),(float(self.a),float(self.b),a,b)
    def __repr__(self):return str((float(self.a),float(self.b)))
def p(x):return 2625*x**5+20680*x**4-450176*x**3+537600*x*x-315392*x+163840
lo,hi=Q(9063,10000),Q(9064,10000)
assert p(lo)>0>p(hi)
# Entire starting interval has negative derivative by the signed term bound.
assert 13125*hi**4+82720*hi**3-1350528*lo**2+1075200*hi-315392<0
for _ in range(120):
    m=(lo+hi)/2
    if p(m)>0:lo=m
    elif p(m)<0:hi=m
    else:lo=hi=m;break
x=I(lo,hi);e=x.sqrt();rho=15*x-8
r=x*x*(16-7*x)/(1024-896*x+2480*x*x-266*x**3)
d=e*r;P=e+d;a=8+e*P;W=8+d*d
beta=e*(x+(7*x-8)*r)/rho;g=(P-beta)/e;C=4/(beta-3*d)
U0=(W+6*a-P*P)/7
M0=15*W*a-14*U0**2-8*P**3/e-rho/e*beta**3
S20=rho*beta/e
H11,H12,H22=C,e/2-C*g,C*g*g
Lt=2*d*e*C+6*a*C-8*(e+2*C*g)-12*e*C*beta
assert M0.a>0 and Lt.a>0 and (H11*H22-H12**2).a>0

def Qmargin(k):
    ell=-x*(1-k)/16
    v1,v2=e*(1-k),-e*k
    return e*C+8*k-16*ell**2-(H11*v1*v1+2*H12*v1*v2+H22*v2*v2)/e
q0=Qmargin(0);qp=Qmargin(1);qm=Qmargin(-1)
A=(qp+qm)/2-q0;B=(qp-qm)/2
assert A.b<0
k=-B/(2*A);mx=q0-B*B/(4*A);threshold=-mx/Lt
k.inside(Q(53838754420581,10**13),Q(53838754420582,10**13))
threshold.inside(Q(-4384376156179,10**14),Q(-4384376156178,10**14))
assert mx.a>0
print('PASS: balanced k*=',k,'Q*=',mx,'B*=',threshold)
# Isolated-axis base: express v=e*w and B2=e*(B2/e).
x=Q(16,15);g=Q(13,15);ec=Q(30)
# e*B2 = [[30,x/2-30g],[x/2-30g,30g^2]].
def exact(k):
    ell=-x*(1-k)/16;w1,w2=1-k,-k
    return ec+8*k-16*ell*ell-(ec*w1*w1+2*(x/2-ec*g)*w1*w2+ec*g*g*w2*w2)
q0,qp,qm=exact(Q(0)),exact(Q(1)),exact(Q(-1))
A=(qp+qm)/2-q0;B=(qp-qm)/2
assert (A,B,q0)==(Q(-376,225),Q(3872,225),Q(-16,225))
k=-B/(2*A);mx=exact(k)
assert k==Q(242,47) and mx==Q(31184,705) and -mx/ec==Q(-15592,10575)
print('PASS: isolated-axis exact vertex',k,mx,-mx/ec)
