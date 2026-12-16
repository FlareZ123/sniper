#!/usr/bin/env python3
"""Exact scalar and geometric certificates for the sparse-extra-support theorem."""
from fractions import Fraction as F
from check_two_support_universal_agent2 import data


def symbolic():
    import sympy as s
    e,r,v,v4,v5=s.symbols('e r v v4 v5')
    alpha=-e**2/8+e/8+r/6-s.Rational(1,12)
    q_v=2*r*v/81-v/54+v4/6561+e*v/54-e*e*v/54
    B_v=alpha**2*4*v/27-alpha*q_v
    assert s.expand(B_v-alpha*(v/162-v4/6561))==0
    C_v=alpha**2*(-10*v4+v5)/2187
    assert s.Poly(B_v,e).degree()==2 and s.Poly(C_v,e).degree()==4
    # N=A*(T+U)^2+B0*(T+U); modulo alpha its U^2 coefficient
    # is A mod alpha = beta0/108 mod alpha, nonzero by the pair theorem.
    A,B,T,U=s.symbols('A B T U')
    assert s.expand(A*(T+U)**2+B*(T+U)).coeff(U,2)==A
    print('PASS exact base dependence and quadratic remainder coefficient')


def main():
    symbolic()
    for l,m in [(2,3),(3,5),(5,7)]:
        r,b,g=data(l);R,B,G=data(m);h=(G-g)/(R-r);g0=g-h*r
        sg=F(2,9)-g0
        assert sg
        n=0
        for k in range(2,33):
            if k in (l,m):continue
            rr,bb,gg=data(k)
            assert (gg-g0-h*rr)*sg>0,(l,m,k)
            n+=1
        err=F(3,2)*F(32**4,2**32)+abs(h)*3*F(32**2,2**32)
        assert err<abs(sg)
        print(f'PASS pair ({l},{m}), {n} exact finite signs, all long lengths, slope={sg}')

if __name__=='__main__':main()
