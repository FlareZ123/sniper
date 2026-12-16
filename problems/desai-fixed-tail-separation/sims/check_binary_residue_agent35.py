#!/usr/bin/env python3
"""Exact GF(2) residue gate for a general dyadic gap."""
from random import Random
from fractions import Fraction as F
from math import prod
from check_binary_valuation_agent35 import profile, moment, ratv


def mul2(p,q):
    z=0
    while q:
        t=q&-q
        z^=p<<(t.bit_length()-1)
        q^=t
    return z


def pow1x(n):
    z=1
    while n:
        t=n&-n
        z^=z<<t
        n^=t
    return z


def R(l): return pow1x(l)^(1<<l)


def Rprod(lam):
    z=1
    for l in lam:z=mul2(z,R(l))
    return z


def bit(p,k):return (p>>k)&1 if k>=0 else 0


def degreeQ(lam):return (sum(lam)-len(lam)-sum(l%2==0 for l in lam))//2


def residue(d,E,H):
    A=pow1x(E+2)^(7<<E)
    Q=mul2(A,H); n=d-1
    return sum(bit(Q,j) for j in range(min(n,Q.bit_length()-1)+1)
               if ((n-j)&(2*n))==0)%2


def main():
    rng=Random(35354107)
    cases=0; seps=0; exact=0; special=0
    for _ in range(5000):
        a=rng.randrange(4,11); P=1<<a; d=rng.randrange(2,P//2+1); L=P-d
        if L<=6:continue
        E=2*rng.randrange(1,(L-3)//2)
        if E+4>=L:continue
        al=[L,L+1,L+E+3];be=[L+2,L+2,L+E]
        rho=[rng.randrange(2,min(P//4,30)+1) for _ in range(rng.randrange(6))]
        if sum(l%2==0 for l in al+rho)%2==0:rho.append(2)
        H=Rprod(rho); h=H.bit_length()-1
        if E+h+4>=3*d:continue
        if max(degreeQ(al+rho),degreeQ(be+rho))>=2*P-1:continue
        pred=residue(d,E,H)
        direct=bit(mul2(Rprod(al)^Rprod(be),H),2*P-2)
        assert pred==direct
        cases+=1;seps+=pred
        if a<=7 and exact<180:
            v=ratv(moment(al+rho)-moment(be+rho))
            assert v>=-a and (v==-a)==bool(pred)
            exact+=1
    # The complete special family: test arbitrary transformed tail polynomials
    # with a=4..12, and exact rational moments for a<=7.
    for _ in range(1800):
        a=rng.randrange(4,13);P=1<<a;q=P//4;d=q+1;L=P-d
        E=2*rng.randrange(1,(q+1)//2)
        if E+4>=L:continue
        rho=[rng.randrange(2,min(q,25)+1) for _ in range(rng.randrange(7))]
        if sum(l%2==0 for l in rho)%2==0:rho.append(2)
        H=Rprod(rho);h=H.bit_length()-1
        if E+h+1>q:continue
        al=[L,L+1,L+E+3];be=[L+2,L+2,L+E]
        if max(degreeQ(al+rho),degreeQ(be+rho))>=2*P-1:continue
        assert residue(d,E,H)==1
        assert bit(mul2(Rprod(al)^Rprod(be),H),2*P-2)==1
        special+=1
    # Exact E=4 upper bound used for the all-offset theorem.
    for L in range(9,1500):
        r=lambda j:prod((F(L+i,2*L+9-i) for i in range(1,j+1)),start=F(1))
        assert r(4)+r(7)<F(1,13)
        assert (F(1,13)-r(4)-r(7))*prod(2*L+9-i for i in range(1,8))==F(prod(L+i for i in range(1,5))*(11*L**3+258*L**2+205*L-1362),13)
    assert 13*110808<1953125
    assert 1-F(3,7)-3*F(3,7)**2-F(3,7)**5==F(100,16807)
    print(f'PASS: {cases} general residue gates ({seps} separations), {exact} rational integrations, {special} special-family gates, 1491 E=4 envelope identities')

if __name__=='__main__':main()
