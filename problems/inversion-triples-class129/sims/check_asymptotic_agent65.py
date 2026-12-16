#!/usr/bin/env python3
"""Independent rational interval certificate: 1953A square-root amplitude.
No external dependency; all comparisons are exact. Derivative tail bounds
proved in asymptotics-agent19.md and independently justified in A65 review.
"""
from fractions import Fraction as Q
from math import isqrt
S=10**50
def floor(x): return x.numerator//x.denominator
def ceil(x): return -floor(-x)
class I:
    def __init__(self,l,r=None):
        if isinstance(l,I): self.l,self.r=l.l,l.r; return
        self.l=Q(floor(Q(l)*S),S)
        self.r=Q(ceil(Q(l if r is None else r)*S),S)
        assert self.l<=self.r
    def __add__(a,b):
        b=I(b); return I(a.l+b.l,a.r+b.r)
    __radd__=__add__
    def __neg__(a): return I(-a.r,-a.l)
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b); p=[a.l*b.l,a.l*b.r,a.r*b.l,a.r*b.r]; return I(min(p),max(p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.l*b.r>0; return a*I(1/b.r,1/b.l)
    def __rtruediv__(a,b): return I(b)/a
    def __pow__(a,n):
        assert n>=0
        r=I(1)
        while n:
            if n&1:r=r*a
            a=a*a; n//=2
        return r
    def sqrt(a):
        assert a.l>=0
        return I(Q(isqrt(floor(a.l*S*S)),S),Q(isqrt(ceil(a.r*S*S))+1,S))
    def enclose(a,l,r): assert Q(l)<a.l<=a.r<Q(r),(a,l,r)
    def __repr__(a):
        def fmt(x):
            v=int(x*S); return ('-' if v<0 else '')+str(abs(v)//S)+'.'+str(abs(v)%S).zfill(50)
        return '['+fmt(a.l)+', '+fmt(a.r)+']'
def atan_inv(n,m=100):
    terms=[Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(m)]
    p=sum(terms,Q(0)); nxt=p+Q((-1)**m,(2*m+1)*n**(2*m+1))
    return I(min(p,nxt),max(p,nxt))
q=(19-3*I(33).sqrt())/8; K=1+q
r=q*(Q(9,4)-K)/(K-Q(9,4)*q)
rT=3*q*K*(1-q)/(K-Q(9,4)*q)**2
q.enclose(Q(11,50),Q(9,40)); r.enclose(0,Q(1,3))
print('q0:',q,'r0:',r)
A=(1-q)**2/q
N=44
H=I(0); Hp=I(0)
for j in range(1,N+1):
    s=r*q**(j-1)
    D=A*s/(1+s)**2
    Dp=A*q**(j-1)*(1-s)/(1+s)**3
    z=r*q**j
    C=1-A*z*(1+q*z)/((q+z)*(1+z)**2)
    Cp=-q**j*A*(q/(q+z)**2*(1+q*z)/(1+z)**2+z/(q+z)*(q-2-q*z)/(1+z)**3)
    Hp=Cp*(H+D)+C*(Hp+Dp)
    H=C*(H+D)
err=Q(50,4**N)
Hp=Hp+I(-err,err)
Hp.enclose('0.08367011285325','0.08367011285327')
P=I(1)
for j in range(N):
    P=P*(1+q**j*(1-q)**2*(1-q**(j+3))/((1-q**(j+1))*(1-q**(j+2))**2))
P=P*I(1,1+Q(16,3*4**N)); P.enclose('2.19991268378807','2.19991268378809')
pi=16*atan_inv(5)-4*atan_inv(239)
k=I(3).sqrt()*rT*Hp/(4*pi.sqrt()*P)
k.enclose('0.01116841071266','0.01116841071269')
print('H_r:',Hp,'P:',P,'kappa:',k)
print('PASS: independent exact interval computation including analytic tail bounds')
