#!/usr/bin/env python3
"""Exact finite checks of the strengthened asymmetric-modulus theorem."""
from fractions import Fraction as F
from itertools import product
from math import gcd,isqrt
from random import Random
from quadratic_field_parameter_lattice31 import tau,ceil_over_sqrt,floor_over_sqrt,square_class

def asymmetric_checks():
    ds=(2,3,5,6,7,10,13,35,97,999983,2*999983)
    checks=0; solutions=0; overlapping=0
    for a0,b0 in product(range(0,7),repeat=2):
        if gcd(a0,b0)!=1: continue
        A=a0*a0+b0*b0
        r=b0*pow(a0,-1,A)%A if A>1 else 0
        for g in range(1,13):
            n=g*A
            if gcd(g,A)>1: overlapping+=1
            for D in ds:
                xx={}
                for s in range(n):
                    t=D*s*s%n
                    xx[t]=xx.get(t,0)+1
                for c in (-3,-1,0,1,2,5):
                    if gcd(c,g)!=1: continue
                    total=sum(xx.get((4*g*g*k*k+4*c*g*r*k-c*c)%n,0)
                              for k in range(A))
                    assert total<=2*A*tau(A)**3*tau(g)**2
                    checks+=1;solutions+=total
    rng=Random(311216)
    strips=0;pairs=0;short=0
    for _ in range(5000):
        D=rng.choice(ds);g=rng.randint(1,30);n=rng.randint(1,60)
        K=rng.randint(1,8*n);B=rng.randint(1,200)
        if K<n: short+=1
        k0=rng.randrange(n);s0=rng.randrange(g*n)
        total=0
        for k in range(-K,K+1):
            if k%n!=k0: continue
            lo=ceil_over_sqrt(2*g*k-B,D)
            hi=floor_over_sqrt(2*g*k+B,D)
            count=max(0,(hi-s0)//(g*n)-((lo-1-s0)//(g*n)))
            total+=count
        assert total<=100*(1+F(B,g*n)+F(K*B,g*n*n))
        strips+=1;pairs+=total
    assert overlapping and short
    print("asymmetric residue congruences",checks,"solutions",solutions,
          "overlapping modulus cases",overlapping,"strips",strips,
          "K below modulus",short,"strip pairs",pairs)

def pencil_checks(Q=4,M=4):
    total=0; nonprimitive=0
    for a,b,c in product(range(-M,M+1),repeat=3):
        g=gcd(abs(a),abs(b))
        if not g or gcd(g,c)!=1: continue
        if next(t for t in (a,b,c) if t)<0: continue
        a0,b0=a//g,b//g
        A=a0*a0+b0*b0
        r=b0*pow(a0,-1,A)%A if A>1 else 0
        for u,v,w in product(range(-Q,Q+1),repeat=3):
            if u*u+v*v<=w: continue
            k=-b0*u+a0*v;J=a0*u+b0*v
            Delta=4*g*g*k*k+4*c*g*J-4*g*g*A*w-c*c
            if Delta<=0 or isqrt(Delta)**2==Delta: continue
            D,s=square_class(Delta)
            assert D>1 and D*s*s==Delta
            assert (D*s*s-4*g*g*k*k-4*c*g*r*k+c*c)%(g*A)==0
            total+=1
            if g>1:nonprimitive+=1
    assert nonprimitive
    print("larger modulus pencil checks",total,"nonprimitive horizontal",nonprimitive)

if __name__=="__main__":
    asymmetric_checks()
    pencil_checks()
    print("PASS exact asymmetric quadratic parameter lattice identities")
