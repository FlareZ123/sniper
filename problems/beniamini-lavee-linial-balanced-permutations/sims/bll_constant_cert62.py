#!/usr/bin/env python3
"""Integer-interval enclosure of the BLL local-limit constant, Agent 62.
No numerical libraries or floating-point arithmetic are used for the certificate.
See independent-review-local-limit-agent62.md for the analytic determinant,
Euler product, tail and monotonic integration bounds. This checks only the
constant enclosure, not the probability proof.
"""
from fractions import Fraction
from math import isqrt
from dataclasses import dataclass
import argparse

S=10**36

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

@dataclass(frozen=True)
class I:
    lo:int
    hi:int
    def __post_init__(self):
        assert self.lo<=self.hi
    @staticmethod
    def of(x):
        if isinstance(x,I): return x
        if isinstance(x,Fraction): return I(x.numerator*S//x.denominator,ceildiv(x.numerator*S,x.denominator))
        assert isinstance(x,int)
        return I(x*S,x*S)
    def __add__(a,b):
        b=I.of(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-I.of(b)
    def __rsub__(a,b):return I.of(b)+-a
    def __mul__(a,b):
        if isinstance(b,int):return I(a.lo*b,a.hi*b) if b>=0 else I(a.hi*b,a.lo*b)
        b=I.of(b)
        if a.lo>=0 and b.lo>=0:return I(a.lo*b.lo//S,ceildiv(a.hi*b.hi,S))
        p=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]
        return I(min(p)//S,ceildiv(max(p),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if isinstance(b,int) and b>0:return I(a.lo//b,ceildiv(a.hi,b))
        b=I.of(b);assert b.lo>0
        p=[(x*S,y) for x in (a.lo,a.hi) for y in (b.lo,b.hi)]
        return I(min(x//y for x,y in p),max(ceildiv(x,y) for x,y in p))
    def __rtruediv__(a,b):return I.of(b)/a
    def __pow__(a,n):
        assert isinstance(n,int) and n>=0
        z=I.of(1)
        while n:
            if n&1:z=z*a
            a=a*a;n//=2
        return z
    def sqrt(a):
        assert a.lo>=0
        l=isqrt(a.lo*S); h=isqrt(a.hi*S)
        return I(l,h+(h*h<a.hi*S))
    def fmt(a,digits=12):
        k=10**digits
        def f(n):
            sig='-' if n<0 else '';n=abs(n)
            return f'{sig}{n//k}.{n%k:0{digits}d}'
        return '['+f(a.lo*k//S)+', '+f(ceildiv(a.hi*k,S))+']'

def atan_bounds(q,k=36):
    p=sum((Fraction((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(k)),Fraction())
    next_term=Fraction((-1)**k,(2*k+1)*q**(2*k+1))
    return I(I.of(min(p,p+next_term)).lo,I.of(max(p,p+next_term)).hi)

# Machin identity pi=16 atan(1/5)-4 atan(1/239), alternating series.
PI=16*atan_bounds(5)-4*atan_bounds(239)
assert PI.lo>3*S and (PI*PI).hi<10*S

# Positive series for sinh(x)/x and cosh(x), x>=0. Once the next
# ratio is <=1/2 the remaining tail is at most twice the next term.
EPS=10**5  # fixed-point units = 1e-31

def sinh_ratio_cosh(x2):
    assert x2.lo>=0
    a=b=I.of(1);sa=sb=I.of(1);k=0
    while True:
        k+=1
        a=a*x2/((2*k)*(2*k+1))
        b=b*x2/((2*k-1)*(2*k))
        if max(a.hi,b.hi)<=EPS and 2*x2.hi<=S*((2*k-1)*(2*k)):
            return I(sa.lo,sa.hi+2*a.hi),I(sb.lo,sb.hi+2*b.hi)
        sa=sa+a;sb=sb+b
        assert k<200

def exp_positive(x):
    assert x.lo>=0
    a=sa=I.of(1);k=0
    while True:
        k+=1;a=a*x/k
        if a.hi<=EPS and 2*x.hi<=k*S:return I(sa.lo,sa.hi+2*a.hi)
        sa=sa+a;assert k<200

class Evaluator:
    def __init__(self,M):
        self.M=M
        # All interval subtractions below are outward, including zeta tails.
        self.tail2=PI**2/6-sum((I.of(Fraction(1,m*m)) for m in range(1,M+1)),I.of(0))
        self.tail4=PI**4/90-sum((I.of(Fraction(1,m**4)) for m in range(1,M+1)),I.of(0))
        self.tail6=PI**6/945-sum((I.of(Fraction(1,m**6)) for m in range(1,M+1)),I.of(0))
        assert min(self.tail2.lo,self.tail4.lo,self.tail6.lo)>0
        self.weight=[I.of(Fraction(1,m*m)) for m in range(1,M+1)]
    def at(self,u):
        u=I.of(u)
        if u.hi==0:return I.of(1)
        assert u.lo>0
        p2=(u/PI)**2;p4=p2*p2
        A=B=I.of(0);FC=I.of(1)
        for w in self.weight:
            sr,ch=sinh_ratio_cosh(p2*w)
            g=ch/sr-1
            A=A+g;B=B+w*g;FC=FC/sr
        # g(z)=z coth z-1 has z^2/3-z^4/45 <= g <= z^2/3.
        ta=p2*self.tail2/3;tb=p2*self.tail4/3
        al=ta-p4*self.tail4/45;bl=tb-p4*self.tail6/45
        A=18*(A+I(max(0,al.lo),ta.hi))/(u*u)
        B=270*(B+I(max(0,bl.lo),tb.hi))/(PI*PI*u*u)
        D=225*(1-A)/(u*u);assert D.lo>0
        E=u*D/15
        # log(sinh z/z) is between z^2/6-z^4/180 and z^2/6.
        top=p2*self.tail2/6;bottom=top-p4*self.tail4/180
        tail_log=I(max(0,bottom.lo),top.hi)
        FC=FC/exp_positive(tail_log)
        ans=FC/(D*(B*B+E*E)).sqrt()
        return I(max(0,ans.lo),min(S,ans.hi))

def certify(M,steps,U=50):
    ev=Evaluator(M)
    # Partition [0,U] into equal intervals of length 1/steps.
    a=I.of(1);low=0;high=0
    for j in range(1,U*steps+1):
        b=ev.at(Fraction(j,steps))
        low+=b.lo;high+=a.hi;a=b
    # F_B is decreasing. For t>=U>=5 pi^2, 16 positive eigenvalues
    # >=1/(5 pi^2) give F_B(t)<=F_B(U)(U/t)^8.
    assert U*S>=(5*PI*PI).hi
    integral=I(low//steps,ceildiv(high,steps)+ceildiv(a.hi*U,7))
    c=I.of(1382400)*integral/(PI**3)
    print('M',M,'step denominator',steps,'cutoff',U)
    print('pi',PI.fmt(32),'F(cutoff)',a.fmt(18))
    print('integral enclosure',integral.fmt(12))
    print('c3 enclosure',c.fmt(6),flush=True)
    return c

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--M',type=int,default=32);p.add_argument('--steps',type=int,default=50);p.add_argument('--U',type=int,default=50)
    a=p.parse_args();assert a.M>=16 and a.steps>=1
    c=certify(a.M,a.steps,a.U)
    if a.M>=32 and a.steps>=50 and a.U==50:assert c.lo>292000*S and c.hi<295000*S
    if a.M==48 and a.steps==200 and a.U==50:assert c.lo>293000*S and c.hi<293250*S
