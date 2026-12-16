#!/usr/bin/env python3
"""Exact middle and infinite-offset certificates for the reverse-beta band."""
from fractions import Fraction as F
from math import comb,lcm,factorial,prod
from functools import lru_cache

@lru_cache(None)
def lam(n):
    return lcm(*range(1,n+1))

def gate(e,C,J,crude=False):
    D=e+C+4; A=2*J+1; k=A+1
    assert e>=20 and 6*J+2<=e
    return (5**k)*factorial(A)*(4**(2*D) if crude else lam(2*D))*prod(8*D*comb(D,a)*(4**a if a%2 else 1) for a in range(k)) < (4*(e+3)*2**e)**k

def ratio_check(e,C,J):
    D=e+C+4; A=2*J+1; k=A+1
    return F(4**4)*F(D+2,D)**k*F(D+2,D-A+1)**(A*k//2)<2**(2*k)

def verify(C,E,U,J):
    assert E%2==U%2==0 and E<=U
    assert gate(U,C,J,True) and ratio_check(U,C,J)
    js=[]
    for e in range(E,U,2):
        good=next((j for j in range((e-2)//6+1) if gate(e,C,j)),None)
        assert good is not None,(C,e)
        js.append(good)
    print(f'PASS C<={C}, every even e>={E}; middle {len(js)} exact gates; infinite from {U}, J={J}')

ROWS=[(30,60,76,5),(60,76,92,7),(65,78,96,6),(70,80,98,6),(75,82,100,7),(80,84,102,7),(100,90,110,8)]
if __name__=='__main__':
    for row in ROWS: verify(*row)
