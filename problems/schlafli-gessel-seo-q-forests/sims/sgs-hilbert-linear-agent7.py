#!/usr/bin/env python3
"""Exact regression for the first b-band of normalized connected SGS moments."""
from fractions import Fraction as F
from itertools import permutations, combinations
from math import factorial, prod
import random

def H(n): return sum((F(1,k) for k in range(1,n+1)),F(0))
def m(n):
    p=[1,0]
    for i in range(1,n+1):
        p=[p[0]*i,p[1]*i+p[0]*(n+1-i)]
    return F(p[0],factorial(n+1)),F(p[1],factorial(n+1))

def detdual(I,J):
    d0=d1=F(0)
    for p in permutations(J):
        inv=sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))
        z=[F(1),F(0)]
        for i,j in zip(I,p):
            c,e=m(i+j);z=[z[0]*c,z[1]*c+z[0]*e]
        d0+=(-1)**inv*z[0];d1+=(-1)**inv*z[1]
    return d0,d1

def divdiff(J):
    h=len(J)
    return sum((F(prod(j+i for i in range(1,h+1)),prod(j-k for k in J if k!=j))*(H(j+1)-1) for j in J),F(0))

def lower(h):return 2*h*h*(H(h)-1)

def cauchy(I,J):
    return F(prod(I[v]-I[u] for u,v in combinations(range(len(I)),2))*prod(J[v]-J[u] for u,v in combinations(range(len(J)),2)),prod(i+j+1 for i in I for j in J))

def main():
    R=random.Random(137)
    cnt=0;cnt2=0
    for h in range(1,7):
        E=tuple(range(h))
        for _ in range(25):
            J=tuple(sorted(R.sample(range(h+5),h)))
            d,e=detdual(E,J)
            assert d==cauchy(E,J)>0
            assert e/d==h-1+divdiff(J)
            assert e/d>=lower(h)
            assert (e/d==lower(h))==(J==E)
            cnt+=1
        for _ in range(15):
            I=tuple(sorted(R.sample(range(h+4),h))); J=tuple(sorted(R.sample(range(h+4),h)))
            d,e=detdual(I,J)
            assert d==cauchy(I,J)>0
            assert e/d>=lower(h)
            assert (e/d==lower(h))==(I==J==E)
            cnt2+=1
    cnt3=0
    for h in range(1,13):
        for n in range(20):
            g=lambda j:prod(j+i for i in range(1,h+1))*(H(j+1)-1)
            vals=[g(n+j) for j in range(h)]
            while len(vals)>1: vals=[y-x for x,y in zip(vals,vals[1:])]
            exact=factorial(h)*(n+h)*(H(n+h)+H(h)-2)-(h-1)*factorial(h-1)
            assert vals[0]==exact
            cnt3+=1
    print(f'PASS {cnt} consecutive-side exact ratios, {cnt2} arbitrary-gap bounds, {cnt3} finite-difference identities')
if __name__=='__main__':main()
