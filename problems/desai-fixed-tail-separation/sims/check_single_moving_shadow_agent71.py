#!/usr/bin/env python3
"""Exact shadow-cumulant and dyadic-resonance identities; standard library."""
from fractions import Fraction as Q
from math import comb
from itertools import product
import random
from check_raw_beta_lattice_agent71 import taylor, mul

def cumulants(w):
    mu=w[1]/3
    b=2*w[2]/9+mu
    c=6*w[3]/27+3*(b-mu)+mu
    return mu,b-mu*mu,c-3*mu*b+2*mu**3

def Qfun(e,mu,V):
    return -Q(e*e,4)+(2*mu+Q(3,4))*e+Q(8,3)*V-4*mu-2

def Jfun(mu,V,K3):
    return Q(4,3)*(9*mu-14*V+4*K3)

def check(rho,e,l,m,z):
    w0=taylor(rho)[:4]; mu0,V0,k0=cumulants(w0)
    p=[Q(3,4)**i*comb(l,i)*(1+z*(-2)**i)/(1+z) if i<=l else Q(0) for i in range(4)]
    w=w0
    for _ in range(m):w=mul(w,p,3)
    mu,V,k3=cumulants(w)
    s=z/(1+z); d1=-Q(3*l,4); d2=-Q(15*l,16); d3=-Q(51*l,32)
    assert mu==mu0+m*(Q(l,4)+s*d1)
    assert V==V0+m*(Q(3*l,16)+s*d2+s*(1-s)*d1*d1)
    assert k3==k0+m*(Q(3*l,32)+s*d3+3*s*(1-s)*d1*d2+s*(1-s)*(1-2*s)*d1**3)
    M=mu0+Q(m*l,4); VV=V0+Q(3*m*l,16); K=k0+Q(3*m*l,32)
    H0=e+1+4*M; b=3*m*l; H=e+1+4*mu
    assert H==H0-b*s
    q0=Qfun(e,M,VV); j0=Jfun(M,VV,K); assert j0==Jfun(mu0,V0,k0)
    q1=Q(m*l,2)*(3*l-3*e+1); q2=-Q(3*m*l*l,2)
    j1=-Q(3*m*l*l,4)*(3*l-1); j2=Q(3*m*l*l,4)*(9*l-1); j3=-Q(9*m*l**3,2)
    assert Qfun(e,mu,V)==q0+q1*s+q2*s*s
    assert Jfun(mu,V,k3)==j0+j1*s+j2*s*s+j3*s**3
    a1=q1+j1/H0+b*j0/H0**2
    a2=q2+j2/H0+b*j1/H0**2+b*b*j0/H0**3
    # Formal quotient through order 2, first in s then in z=s/(1-s).
    qcoef=[q0,q1,q2]; jcoef=[j0,j1,j2]
    inv=[b**i/H0**(i+1) for i in range(3)]
    cs=[v+w for v,w in zip(qcoef,mul(jcoef,inv,2))]
    assert cs[1]==a1 and cs[2]==a2
    cz=[cs[0],cs[1],cs[2]-cs[1]]
    assert cz[1]==a1 and cz[2]+cz[1]==a2
    # Exact remainder in geometric L0 expansion after any k>=1.
    for k in range(1,7):
        if e+1<0: raise AssertionError
        L00=Q(2**(e+1),3)*H0; L0=Q(2**(e+1),3)*H
        Sk=sum((-1)**i*m*l*2**(e+1)*z**i for i in range(1,k+1))
        assert L0-L00-Sk==(-1)**(k+1)*m*l*2**(e+1)*z**(k+1)/(1+z)
    # At physical z=sigma*2^-l verify resonance residual exactly.
    sig=(-1)**(l+1); zz=Q(sig,2**l)
    for k in range(1,7):
        delta=e+1-k*l; P=m*l*Q(2)**delta; sign=(-1)**(k+1)*sig**k
        assert (-1)**(k+1)*m*l*2**(e+1)*zz**k==sign*P
        assert (sign==1)==(k%2==1 and l%2==1)

def main():
    rng=random.Random(71410721); n=0
    for e,l,m in product(range(2,18,2),range(2,13),(1,2,3,5)):
        rho=tuple(rng.choice((2,3,4,7)) for _ in range(rng.randrange(9)))
        for z in (Q(0),Q(1,7),-Q(1,13),Q((-1)**(l+1),2**l)):
            check(rho,e,l,m,z);n+=1
    for _ in range(150):
        l=rng.randrange(20,300); e=2*rng.randrange(l//2+1,4*l); m=rng.randrange(1,6)
        rho=tuple(rng.choice((2,3,5,8,11)) for _ in range(rng.randrange(45)))
        check(rho,e,l,m,Q((-1)**(l+1),2**l));n+=1
    print('PASS:',n,'exact shadow cumulant, coefficient and dyadic-resonance cases')
if __name__=='__main__':main()
