#!/usr/bin/env python3
"""Exact rational interval certificate for the balanced endpoint bias shift."""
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

def moments(k):
    D=1+Q(3,2)*k;alpha=k/(2*P)
    S1=Q(5,2)*k+8*alpha*P/e**2
    S3=3*e+Q(9,2)*d*k-8*(D/e-alpha*P**2/e**2)
    S5=10*a+Q(5,2)*W*k-8*(2*P*D/e-alpha*P**3/e**2)
    eta=(S3-beta*S1)/S20
    r1=S5-2*beta*S3+beta**2*S1
    v1,v2=D/P,alpha
    quad=H11*v1*v1+2*H12*v1*v2+H22*v2*v2
    return eta,r1,quad

def qmargin(k,b):
    eta,r1,quad=moments(k)
    delta=(Lt/C)*b+e/d+4*k-S20*eta**2-8*P/(C*e)*quad
    return M0*delta-r1**2
q0=qmargin(0,0);qplus=qmargin(1,0);qminus=qmargin(-1,0)
A=(qplus+qminus)/2-q0;B=(qplus-qminus)/2
assert A.b<0
k=-B/(2*A)
bstar=-(A*k*k+B*k+q0)/(M0*Lt/C)
orig=d+4*d**3*bstar
x.inside(Q(9063333441504279,10**16),Q(9063333441504281,10**16))
d.inside(Q(36814910039483,10**16),Q(36814910039484,10**16))
k.inside(Q(-7240,10000),Q(-7239,10000))
bstar.inside(Q(2980304801294,10**12),Q(2980304801295,10**12))
orig.inside(Q(3682085832634,10**15),Q(3682085832635,10**15))
print('PASS: exact rational interval enclosures; k=',k,'b*=',bstar,'D*=',orig,'reserve=',M0)
