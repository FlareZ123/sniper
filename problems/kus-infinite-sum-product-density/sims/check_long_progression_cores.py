#!/usr/bin/env python3
"""Finite regression checks for the elementary steps; not an infinite proof."""
from fractions import Fraction
from itertools import product
from math import gcd, lcm

def core(bits, k, n):
    return 0 <= n and n + k < len(bits) and all(bits[n:n+k+1])

def check_boundaries():
    cases = 0
    for length in range(1, 13):
        for bits in product((False, True), repeat=length):
            for k in range(length+1):
                vals = [core(bits, k, n) for n in range(-1,length+1)]
                for a,b in [(False,True),(True,False)]:
                    positions = [i-1 for i,(u,v) in enumerate(zip(vals,vals[1:])) if (u,v)==(a,b)]
                    assert all(v-u >= k+1 for u,v in zip(positions,positions[1:])), (bits,k,positions)
                cases += 1
    print("exhaustive boundary cases:",cases)

def check_affine():
    cases=0
    for q in range(1,31):
        for a in range(1,q+1):
            for f,t in product(range(1,10),range(1,10)):
                f=1+q*f
                m=1+q*t
                assert (a*f*m-a)%q==0
                assert (a*f*m-a)//q == a*f*t + a*(f-1)//q
                cases+=1
    print("affine identities:",cases)

def check_quotients():
    cases=0
    for q in range(1,31):
        L=lcm(*(d for d in range(1,25) if gcd(d,q)==1))
        m=L*(pow(L,-1,q) or 1) if q>1 else L
        assert m%L==0 and (m-1)%q==0
        for r,s,i,j in product(range(1,5),repeat=4):
            t=1+q*r
            b0=Fraction(1+q*s,1+q*i)
            c0=Fraction(t,1)/b0
            c=c0*(1+q*j)
            y=(b0*c)/(b0*c0)
            assert y.denominator==1 and (y.numerator-1)%q==0
            for b in (b0,b0*(1+q*i)):
                u=c0*b
                assert u*y==b*c
            cases+=1
    print("quotient identities:",cases)

if __name__=="__main__":
    check_boundaries()
    check_affine()
    check_quotients()
    print("PASS")
