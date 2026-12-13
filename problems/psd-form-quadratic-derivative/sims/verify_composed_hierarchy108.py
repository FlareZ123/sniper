#!/usr/bin/env python3
"""Exact scalar certificate for the composed binary hierarchy of Agent 108.
Python standard library only. All polynomial controls are rational.
The real binary SOS/weighted Cauchy and cone arguments are in the manuscript.
"""
from fractions import Fraction as F
from math import comb


def add(a,b):
    z=[F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return z

def mul(a,b):
    z=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def scale(a,c): return [c*x for x in a]

def power(a,k):
    z=[F(1)]
    for _ in range(k): z=mul(z,a)
    return z

def controls(p,a,b):
    n=len(p)-1
    return [sum(c*sum(F(comb(k,h)*comb(j,h),comb(n,h))*a**(k-h)*(b-a)**h
                       for h in range(min(j,k)+1))
                for k,c in enumerate(p)) for j in range(n+1)]


def main():
    delta=F(3,10); K=F(15); d0=F(70); h=F(999,1000)
    E=sum(comb(6,k)*delta**(4*(k-1)) for k in range(2,7))
    W=7+E
    assert 16-W-d0*E>F(1,4)
    assert 16-W-K*E>7
    # g'(r) <= -3/(4K)+6 delta^4/h for r in [1/2,1].
    assert -F(3,4)/K+6*delta**4/h<0
    low=(W+4*K*delta**4)*((F(32,27)/K+2*delta**4/h
            +delta**2/4*(1+delta**2/4)/h)/(1-delta**2/4)**2
            +delta**2/(4*d0))
    assert low<F(19,20)
    # C(t) = W + 4 K delta^4 (1-t^2)
    C=[W+4*K*delta**4,F(0),-4*K*delta**4]
    # f(t) = (1-t^2)(1+t)/K
    g=add(scale([F(1),F(1),F(-1),F(-1)],1/K),
          [F(0),F(0),delta**4/h,F(0),delta**4/h])
    Bnum=add(g,[F(0),F(0),delta**2/h,F(0),delta**4/h])
    # (1-delta^2 t^2)^2 [1-C(t) delta^2 t^2/d0] - C(t) Bnum(t)
    P=add(mul(power([F(1),F(0),-delta**2],2),
              add([F(1)],scale(mul(C,[F(0),F(0),delta**2]),-1/d0))),
          scale(mul(C,Bnum),-1))
    assert len(P)==9
    bern=controls(P,F(1,2),F(1))
    assert len(bern)==9 and min(bern)>F(1,200)
    # Independent interpolation identities: coefficient checks for monomials z^k.
    for u in (F(0),F(1,100),F(1,4),delta):
        for k in range(4):
            v=F(int(k==0),1-u*u)-u*(1-u)**k/(2*(1-u))+u*(-1-u)**k/(2*(1+u))+u*int(k==3)
            assert v==(-u)**k
    for r in (F(0),F(1,10),F(1,3),F(7,8),F(1)):
        for k in range(4):
            v=(1-r*r)*int(k==0)+(r*r+r)/2+(r*r-r)/2*(-1)**k+(r**3-r)*int(k==3)
            assert v==r**k
    print('PASS: 4 strict budget inequalities, 9 exact positive Bernstein controls, 36 exact interpolation tests')
    print('minimum high-interval Bernstein control:',min(bern))

if __name__=='__main__': main()
