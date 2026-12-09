#!/usr/bin/env python3
"""Exact bounded discovery check for fixed-paired affine quartic."""
from itertools import combinations
from math import gcd,isqrt
from sympy.polys.rings import ring
from sympy import QQ
import sys
R,k=ring("k",QQ)
n=nr=ns=0
for a,b,c in combinations(range(1,int(sys.argv[1] if len(sys.argv)>1 else 30)+1),3):
    if gcd(a,b,c)>1: continue
    A=c**6-a**6; D=c**6-b**6
    f=3*a**4*b**4*k**4-4*(A*b**6+D*a**6)*k**3+6*A*D*a*a*b*b*k*k-A*A*D*D
    _,fac=f.primitive()[1].factor_list()
    n+=1
    for p,e in fac:
        if p.degree()!=1: continue
        q=-p.get((0,),0)/p.get((1,),0); nr+=1
        T2=(q+a*a*b*b)/c**4
        if T2>=0 and isqrt(int(T2.numerator))**2==T2.numerator and isqrt(int(T2.denominator))**2==T2.denominator:
            ns+=1; print("SQUARE",a,b,c,q,T2)
        else: print("RATIONAL",a,b,c,q,T2)
print("triples",n,"rational roots",nr,"square-compatible roots",ns)
