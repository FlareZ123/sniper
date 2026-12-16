#!/usr/bin/env python3
"""Exact uniform high-offset certificates from the all-prime band gate.

For C<=Cmax and e>=20, the weighted adjacent bound implies q_j>e*2**e.
Use the positive diagonal height and a shared lcm gate. For the infinite
range, Lambda_B<=4**B and the explicit ratio comparison prove induction
in e by two. The bounded middle interval uses exact lcm integers.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import comb, factorial, lcm, prod
import argparse

@lru_cache(None)
def D(j):
    return prod(p**(2*j//(p-1)) for p in range(3,2*j+2,2)
                if all(p%d for d in range(3,int(p**.5)+1,2)))

@lru_cache(None)
def lam(B):
    return lcm(*range(1,B+1))

def indices(J,r):
    return [j for j in range(J+1) if (r-2*j)%3]

def m_bound(e,C,j):
    # The signs b,b+1,b+2<0 and b+e,b+e+3>=0 hold for
    # e>=20, 3J<=e-2, and 2e>=C+3. Sum absolute arguments of
    # either triple <= (4e+H+9)/3. Round each up separately.
    return (4*e+4*C+11)//3 + 3 + 6*j

def height(e,C,j):
    return 3**(3*j+3)*D(j)*2*(e+C+6)**3*comb(m_bound(e,C,j),2*j)

def upper(e,C,J,S,crude):
    B=(2*e+2*C+6+4*J if crude else max(e+2*C+6+4*J,2*e+2*C))
    return factorial(J)*3**((C+2)//3)*(4**B if crude else lam(B))*prod(height(e,C,j) for j in S)

def gate(e,C,J,r,crude=False):
    assert e>=20 and 2*e>=C+3 and 3*J<=e-2
    S=indices(J,r)
    return upper(e,C,J,S,crude)<(e*2**e)**len(S)

def ratio_check(e,C,J,r):
    S=indices(J,r);k=len(S)
    # B_crude grows by 4, while m_bound grows by at most 3.
    # Each conservative factor on the right decreases with e.
    ratio=F(2**8)*F(e+C+8,e+C+6)**(3*k)
    for j in S:
        m=m_bound(e,C,j)
        ratio*=F(m-2*j+4,m-2*j+1)**(2*j)
    return ratio<2**(2*k)

def certify(C,E,U,J):
    assert E%2==U%2==0 and E<=U
    assert 5*24*F(3,5)**20 < F(1,100)
    assert F(1,1)/(1-F(1,100)) < F(51,50)
    assert F(9,8)*F(51,50)<F(6,5)
    assert F(5,12)*2**20-F(1,2)>F(2,5)*2**20
    assert all(gate(U,C,J,r,True) and ratio_check(U,C,J,r) for r in range(3))
    maxJ=0;counts=0
    for e in range(E,U,2):
        for r in range(3):
            good=[j for j in range(1,min(30,(e-2)//3)+1) if gate(e,C,j,r)]
            assert good,(C,e,r)
            maxJ=max(maxJ,min(good));counts+=1
    print(f'PASS C<= {C}, all even e>= {E}: {counts} exact middle residue gates, max needed J={maxJ}; infinite induction from {U} with J={J}')

if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--mass',type=int,default=60);a.add_argument('--cutoff',type=int,default=314);a.add_argument('--infinite',type=int,default=428);a.add_argument('--band',type=int,default=14);args=a.parse_args()
    certify(args.mass,args.cutoff,args.infinite,args.band)
