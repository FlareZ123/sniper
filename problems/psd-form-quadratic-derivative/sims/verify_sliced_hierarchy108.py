#!/usr/bin/env python3
"""Exact scalar checks for the sliced and correlated-suffix hierarchy.
Run alongside verify_composed_hierarchy108.py; Python standard library only.
"""
from fractions import Fraction as F
from math import comb
from verify_composed_hierarchy108 import add, mul, scale, power, controls


def extra(R, eps):
    return sum(comb(R,k)*eps**(k-1) for k in range(2,R+1))


def interpolation(R,W,eps,d,K,d0,h,beta,beta0,gamma):
    a=eps/(h*gamma*beta); b=d*d/(h*beta0)
    deriv=-F(3,4)/K+6*a
    A=(R-2)*K*eps
    low=(W+A)*((F(32,27)/K+2*a+b/4*(1+d*d/4))/(1-d*d/4)**2+d*d/(4*d0))
    C=[W+A,F(0),-A]
    g=add(scale([F(1),F(1),F(-1),F(-1)],1/K),[0,0,a,0,a])
    Bnum=add(g,[0,0,b,0,b*d*d])
    P=add(mul(power([F(1),F(0),-d*d],2),add([1],scale(mul(C,[0,0,d*d]),-1/d0))),scale(mul(C,Bnum),-1))
    bern=controls(P,F(1,2),F(1))
    assert deriv<0 and low<1 and len(bern)==9 and min(bern)>0
    return min(bern)


def sliced(R,M,d,K,d0):
    eps=d**4; E=extra(R,eps); W=M*(R+1+E)
    assert 16-W-K*E>0 and 16-W-d0*E>0
    return interpolation(R,W,eps,d,K,d0,F(999,1000),F(1),F(1),F(1))


def hybrid(sroot,eps,d,K,d0):
    s=sroot*sroot; H=1+4/(1+s); bm=1/(5+s); bM=1/H
    beta=bm/4; beta0=1/(4*H*(1+4*s*(1+s)*eps))
    rho0=4/H-1-(1-sroot)/2; eta=F(1,20)
    rho=(1-eta)*rho0+eta*(4*bm-1)
    E=bM*extra(4,eps); Es=E/4; gamma=1-eps*(1+s)
    assert d**4>=eps*(1+s) and gamma>0
    assert (rho-E)*beta>K*Es and (rho-E)*beta0>d0*Es
    return interpolation(4,1+E,eps,d,K,d0,F(999,1000),beta,beta0,gamma)


def main():
    vals=[sliced(5,2,F(123,500),F(26),F(100)),
          sliced(4,3,F(9,40),F(34),F(60)),
          hybrid(F(9,10),F(9,5000),F(239,1000),F(5,2),F(13)),
          hybrid(F(4,5),F(1,2000),F(17,100),F(3),F(12))]
    for i,x in enumerate(vals,1):
        print(f'case {i}: minimum Bernstein control {x} ({float(x):.9f})')
    print('PASS: 4 rational budget systems, 36 positive Bernstein controls')


if __name__=='__main__': main()
