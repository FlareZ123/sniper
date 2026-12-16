#!/usr/bin/env python3
"""Exact rational interval and central rational certificate for one main-row skew."""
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
        N=10**55
        floor=lambda v:isqrt(v.numerator*N*N//v.denominator)
        return I(Q(floor(self.a),N),Q(floor(self.b)+1,N))
    def inside(self,a,b):assert Q(a)<self.a<=self.b<Q(b),(float(self.a),float(self.b),a,b)
    def __repr__(self):return str((float(self.a),float(self.b)))
def p(x):return 2625*x**5+20680*x**4-450176*x**3+537600*x*x-315392*x+163840
lo,hi=Q(9063,10000),Q(9064,10000)
assert p(lo)>0>p(hi)
# Entire starting interval has negative derivative by the signed term bound.
assert 13125*hi**4+82720*hi**3-1350528*lo**2+1075200*hi-315392<0
for _ in range(160):
    m=(lo+hi)/2
    if p(m)>0:lo=m
    elif p(m)<0:hi=m
    else:lo=hi=m;break
def calc(x,r,lam):
    rho=15*x-8; p0=1+r; beta=(x+(7*x-8)*r)/rho
    g=p0-beta; ec=4/(beta-3*r); a0=8+x*p0; W=8+x*r*r+lam
    U0=(W+6*a0-x*p0*p0)/7
    h11,h12,h22=ec,x/2-ec*g,ec*g*g
    det=h11*h22-h12*h12
    def cost(v):
        a,b,c,f=v
        h=(-5*a+7*b+12*c-3*x*r*f)/x
        w1,w2=c+f,a-p0*f-h
        return ((8-x)*a*a+7*((a+b)**2+4*c*(a+b)+U0*c*c))/4 + x*x*p0/4*(h22*w1*w1-2*h12*w1*w2+h11*w2*w2)/det + rho*beta*x/(4*(p0-beta))*(beta*f+h)**2
    basis=[[Q(i==j) for i in range(4)] for j in range(4)]
    M=[[cost(basis[i]) if i==j else (cost([a+b for a,b in zip(basis[i],basis[j])])-cost(basis[i])-cost(basis[j]))/2 for j in range(4)] for i in range(4)]
    lin=[Q(0),Q(0),Q(-4),x]
    aug=[M[i]+[lin[i]] for i in range(4)]
    for i in range(4):
        pivot=aug[i][i]
        if isinstance(pivot,I):assert pivot.a>0
        else:assert pivot>0
        aug[i]=[a/pivot for a in aug[i]]
        for j in range(4):
            if i!=j:
                coeff=aug[j][i];aug[j]=[a-coeff*b for a,b in zip(aug[j],aug[i])]
    opt=[-aug[i][-1]/2 for i in range(4)]
    Qm=sum(a*b for a,b in zip(lin,opt))/2
    phys=2*ec+8+x+2*ec*g+4*Qm
    return Qm,phys,opt,ec
x=I(lo,hi);r=x*x*(16-7*x)/(1024-896*x+2480*x*x-266*x**3)
qm,phys,opt,ec=calc(x,r,I(0))
qm.inside(Q(-266798874407,10**10),Q(-266798874406,10**10))
phys.inside(Q(9789221983,10**10),Q(9789221985,10**10))
print('PASS: balanced Q_m=',qm,'physical sign coefficient=',phys)
qm,phys,opt,ec=calc(Q(16,15),Q(0),Q(32,225))
assert qm<0 and phys>0
assert qm==-Q(527985974895,17602520314) and phys==Q(143509198262,132018902355)
print('PASS: central exact Q_m=',qm,'physical sign coefficient=',phys,'physical lambda shift=',-phys/ec)
