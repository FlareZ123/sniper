#!/usr/bin/env python3
"""Exact regression checks for the crown face polynomial; not the all-n proof.
Requires SymPy for Sturm real-root counts. No floating point arithmetic.
"""
from math import comb
import sympy as sp


def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0


def original(n):
    f=[1,2,1]+[0]*(2*n-1)
    for i in range(2,2*n+1):
        for m in range(1,i//2+1):
            c, rem=divmod(2*n*C(i,2*m)*C(n+m-1,i-1),i)
            assert not rem
            for k in range(i-2*m,i+1):
                f[k+1]+=c*C(2*m,i-k)
    return f


def collapsed(n):
    f=[1,2,1]+[0]*(2*n-1)
    for m in range(1,n+1):
        c,rem=divmod(2*n*C(n+m,2*m),n+m)
        assert not rem
        for k in range(n+m+1):
            f[k+1]+=c*C(n+m,k)
    return f


def main():
    x=sp.symbols('x')
    y=x+1
    inequalities=0
    for n in range(1,51):
        f=collapsed(n)
        assert f==original(n)
        d=2*n+1
        assert f[-1]==1 and f[0]==1 and len(f)==d+1
        for k in range(1,d):
            margin=f[k]**2*k*(d-k)-f[k-1]*f[k+1]*(k+1)*(d-k+1)
            assert margin>=0 and (n==1 or margin>0), (n,k,margin)
            inequalities+=1
        if n<=20:
            G=2*sp.chebyshevt(n,1+y/2)
            p=sp.Poly(y**2+x*y**n*(G-2),x)
            assert [int(p.nth(k)) for k in range(d+1)]==f
            # Multiplicity of the factor y and all other real roots (Sturm).
            real=0
            for fac,mult in p.sqf_list()[1]:
                real+=mult*fac.count_roots(-sp.oo,sp.oo)
            expected=3 if n==1 else 5 if n%2==0 else n-2*(n//6)+4
            assert real==expected,(n,real,expected)
    print(f'50 source-formula equalities, {inequalities} ULC inequalities, 20 Chebyshev and exact Sturm counts passed')

if __name__=='__main__':main()
