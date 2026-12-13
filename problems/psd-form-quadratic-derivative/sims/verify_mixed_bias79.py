#!/usr/bin/env python3
"""Exact scalar certificate for the mixed-bias local theorem (Agent79).
No floating decisions. The new analytic content is the odd-pair tangent
repair and the mixed square completion; this checks rare optimization and
its agreement with the known one-direction thresholds at both bases.
"""
from fractions import Fraction as F
from math import isqrt

SCALE = 1 << 180

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo, I) and hi is None:
            self.lo, self.hi = lo.lo, lo.hi
            return
        self.lo, self.hi = F(lo), F(lo if hi is None else hi)
        assert self.lo <= self.hi
    @staticmethod
    def outward(lo, hi):
        return I(F(lo*SCALE // 1, SCALE), F(-((-hi*SCALE)//1), SCALE))
    def __add__(a,b):
        b=I(b); return I.outward(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo)
    def __sub__(a,b): return a + (-I(b))
    def __rsub__(a,b): return I(b) + (-a)
    def __mul__(a,b):
        b=I(b); t=[a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi]
        return I.outward(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.lo*b.hi>0, (a,b)
        return a*I(1/b.hi,1/b.lo)
    def __rtruediv__(a,b): return I(b)/a
    def __pow__(a,n):
        assert n>=0
        if n==0: return I(1)
        if n==1: return a
        if n%2==0:
            b=a**(n//2)
            lo=0 if b.lo<=0<=b.hi else min(b.lo*b.lo,b.hi*b.hi)
            hi=max(b.lo*b.lo,b.hi*b.hi)
            return I.outward(lo,hi)
        return a*(a**(n-1))
    def __repr__(a): return f'[{float(a.lo):.15g},{float(a.hi):.15g}]'

def pos(x): return x.lo>0 if isinstance(x,I) else x>0
def inside(x,lo,hi):
    x=I(x); assert F(lo)<x.lo<=x.hi<F(hi),(x,lo,hi)

def sqrt_interval(x):
    x=I(x); assert x.lo>0
    l=isqrt((x.lo*SCALE*SCALE)//1)
    h=isqrt((x.hi*SCALE*SCALE)//1)+1
    return I(F(l,SCALE),F(h,SCALE))

def poly(cs,x):
    out=0
    for c in cs: out=out*x+c
    return out

def balanced_root():
    cs=[2625,20680,-450176,537600,-315392,163840]
    lo,hi=F(9063,10000),F(9064,10000)
    der=poly([c*(5-j) for j,c in enumerate(cs[:-1])],I(lo,hi))
    assert pos(der) or pos(-der)
    slo=poly(cs,lo); shi=poly(cs,hi)
    assert slo*shi<0
    for _ in range(165):
        m=(lo+hi)/2; v=poly(cs,m)
        assert v!=0
        if v*slo>0: lo,slo=m,v
        else: hi,shi=m,v
    return I(lo,hi)

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def mul(M,v): return [dot(row,v) for row in M]
def add(a,b): return [x+y for x,y in zip(a,b)]
def scale(a,s): return [s*x for x in a]

def rare(x,r,lam):
    p=1+r; rho=15*x-8; B=(x+(7*x-8)*r)/rho; g=p-B
    C=4/(B-3*r) # Cbar = e*C(original)
    W=8+x*r*r+lam; a0=8+x*p; U0=(W+6*a0-x*p*p)/7
    M0=15*W*a0-14*U0*U0-8*x*p**3-rho*x*B**3
    for y in [rho,B,g,C,M0,U0-4,8-x]: assert pos(y)
    H01=x/2-C*g; H11=C*g*g; det=C*H11-H01**2
    assert pos(det)
    Hinv=[[H11/det,-H01/det],[-H01/det,C/det]]
    zero=x*0
    # Variables (a,S,U,V) correspond to G=XY P, with the actual
    # z^2 coefficient a/e and the actual derivatives S,U,V.
    D=[[M0/(4*C),zero,zero,zero],
       [zero,rho*B*x/(4*C),zero,zero],
       [zero,zero,2*x*p*Hinv[0][0],2*x*p*Hinv[0][1]],
       [zero,zero,2*x*p*Hinv[1][0],2*x*p*Hinv[1][1]]]
    Dinv=[[4*C/M0,zero,zero,zero],
          [zero,4*C/(rho*B*x),zero,zero],
          [zero,zero,C/(2*x*p),H01/(2*x*p)],
          [zero,zero,H01/(2*x*p),H11/(2*x*p)]]
    # ell and l are the rationalized linear pairings e*[G,4X^3Y A0]
    # and e*[G,q0 XY] respectively.
    ell=[10*a0-16*g-6*x*B, -8+3*x, 8, zero]
    l=[F(5,2)*W+4*g*g+F(5,2)*x*B*B-24*g-9*x*r*B,
       4*g-F(5,2)*x*B-12+F(9,2)*x*r,12,4]
    u=mul(Dinv,ell); v=mul(Dinv,l)
    denom=dot(l,v); assert pos(denom)
    k=(-4*C+dot(l,u)/2)/denom
    opt=add(scale(u,F(-1,2)),scale(v,k))
    # Qhat=e Q_r: unconstrained min plus constraint correction.
    Qhat=-dot(ell,u)/4+(-4*C+dot(l,u)/2)**2/denom
    if not isinstance(x,I):
        assert dot(l,opt)==-4*C
        assert add(scale(mul(D,opt),2),ell)==scale(l,2*k)
        assert dot(opt,mul(D,opt))+dot(ell,opt)==Qhat
    else:
        for item in [dot(l,opt)+4*C, dot(opt,mul(D,opt))+dot(ell,opt)-Qhat]:
            assert item.lo<=0<=item.hi
    Ltbar=2*x*r*C+6*a0*C-8*x-16*C*g-12*x*C*B
    assert pos(Ltbar)
    Pmain=2*C+8+x+2*C*g
    return dict(x=x,r=r,p=p,rho=rho,B=B,g=g,C=C,W=W,a0=a0,U0=U0,M0=M0,
                D=D,Dinv=Dinv,ell=ell,l=l,opt=opt,k=k,Qhat=Qhat,Ltbar=Ltbar,Pmain=Pmain)


def main():
    c=rare(F(16,15),F(0),F(32,225))
    # A61 heavy-bias threshold in the new optimizer, exactly.
    eBstar=-(c['Ltbar']+F(32,225)*c['Qhat'])/c['C']
    assert eBstar==4*F(24585225233,29884552875)
    print('central e Q_r =',c['Qhat'])
    print('central D =',c['D'])
    print('central ell =',c['ell'])
    print('central constraint l =',c['l'])
    print('central stationary vector =',c['opt'])
    print('central k =',c['k'])
    print('central e Bstar =',eBstar)
    x=balanced_root(); r=x*x*(16-7*x)/(1024-896*x+2480*x*x-266*x**3)
    b=rare(x,r,I(0)); e=sqrt_interval(x); d=e*r
    Pr=4*x*r*r*b['C']-r*b['Ltbar']+4*x*r**3*b['Qhat']
    Dstar=-Pr*e/b['Ltbar']
    inside(Dstar,'0.003682085832634','0.003682085832635')
    print('balanced x =',x,'d =',d)
    print('balanced e Q_r =',b['Qhat'])
    print('balanced Q_r =',b['Qhat']/e)
    print('balanced P_r =',Pr)
    print('balanced Dstar =',Dstar)
    # These intervals are new convenient mixed-surface constants.
    inside(b['Qhat']/e,'-10464.897831899','-10464.897831897')
    inside(Pr,'-3.934712832895','-3.934712832893')
    assert pos(-Pr)
    print('PASS: exact central stationary equations, both exposed-base rare optimizer thresholds, and balanced sign enclosure')

if __name__=='__main__': main()
