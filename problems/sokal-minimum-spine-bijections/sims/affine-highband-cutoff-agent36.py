#!/usr/bin/env python3
"""Exact effective high-band cutoff, including the two singular bands."""
from math import factorial, prod, comb
from fractions import Fraction as F
import argparse

def constants():
    assert sum((F(1,factorial(j)) for j in range(7)),F(0))+F(1,5040)/(1-F(1,8))<F(68,25)
    assert F(2,999)+F(1,3)+F(1,50)<2*(F(3,17)+F(3,17)**3/3)
    assert 2*(F(1,999)+F(1,6))<F(1,2)
    for b in (F(439,100),F(49,10)):
        upper=sum((F(comb(2*j,j),j*(j+1))/b**j for j in range(1,101)),F(0))
        upper+=(4/b)**101/(101*(1-4/b))
        assert upper<F(1,3)

def cutoff(r,M=1):
    assert r>=4 and M>=1
    R=r*(r-1)//2
    D=r*r+3*r+R+3
    K=400*r*r*(4+3**r)*2**r*3**(r*r+4*r)*1000**(M*r)*prod(factorial(j)*factorial(j+1) for j in range(r))
    k=max(2*r,35*D)
    while K*(k+r)**D*34**k>=35**k:
        k*=2
    assert k>=max(2*r,35*D)
    return k

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--r-min",type=int,default=4)
    p.add_argument("--r-max",type=int,default=14)
    p.add_argument("--intercept-ceiling",type=int,default=1)
    args=p.parse_args()
    constants()
    for r in range(args.r_min,args.r_max+1):
        k=cutoff(r,args.intercept_ceiling)
        print(f"rank {r}: k_0={k}, first even d={2*k}")
    print("PASS: exact sufficient cutoffs")
