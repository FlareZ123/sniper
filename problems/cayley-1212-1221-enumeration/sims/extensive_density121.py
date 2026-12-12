#!/usr/bin/env python3
"""Exact local checks for the extensive-slack endpoint theorem.
No approximation is used in the polynomial or padding identities.
Requires subtree_transfer121.py, and SymPy only for the closed value of mu(1).
"""
from collections import Counter
from fractions import Fraction as F
from subtree_transfer121 import shapes,profile,orders,kernel


def mul(A,B):
    C=Counter()
    for a,x in A.items():
        for b,y in B.items():C[a+b]+=x*y
    return C


def pair_check(Q=2):
    S=shapes(Q);B=S[0];checks=0
    # Both-exposed one-base shapes, low and high bare rank; length-two
    # seams occur in the positive kernel with increments 2 and 1.
    for W in S[1:]:
        d,M,*_=profile(W)
        if M<=2 or M>=3*d-1:continue
        for high in (0,1):
            ob=(1,)*d+(0,) if high else (0,)+(1,)*d
            ow=(0,)*d+(1,) if high else (1,)+(0,)*d
            exp=1 if high else 2
            assert kernel(B,W,ob)[exp]>0
            assert kernel(W,B,ow)[exp]>0
            checks+=2
    return checks


def toggles(p):
    # p bases, start bare, alternate. Degrees of the bare vertices.
    deg=[int(i>0)+int(i<p-1) for i in range(0,p,2)]
    reach={0}
    for d in deg:reach |= {x+d for x in reach}
    assert reach==set(range(p))
    return len(reach)


def alt_kernel_check():
    B,*S=shapes(1)
    cells=[]
    # The six rank categories collapse to the relative order of the
    # two bare ranks a,c and the central base b, independent of extra x<b.
    for ac in (0,1):
        for bc in (0,1,2):
            # a<c or c<a; b below both, in between, or above both.
            a,c=(F(1,3),F(2,3)) if ac==0 else (F(2,3),F(1,3))
            b=(F(1,6),F(1,2),F(5,6))[bc]
            for x in (b/2,b/7):
                ob=tuple(i for _,i in sorted([(a,0),(x,1),(b,1)]))
                oc=tuple(i for _,i in sorted([(x,0),(b,0),(c,1)]))
                P=Counter()
                for W in S:P.update(mul(kernel(B,W,ob),kernel(W,B,oc)))
                want=({2:4},{3:3},{4:2})[bc]
                assert P==want,(a,b,c,x,P,want)
                cells.append(P)
    return len(cells)


def mu_one():
    import sympy as s
    a,c,k=s.symbols('a c k');h=lambda x:1+k*x*x
    M=s.integrate(2*a*a*h(a)*s.integrate(h(c),(c,a,1)),(a,0,1))
    rho=s.Rational(2,3)+s.sqrt(s.Rational(7,15))
    kappa=1/(2*rho-s.Rational(1,3))
    J0=1+kappa/3;J2=s.Rational(1,3)+kappa/5
    norm=1+2*kappa/3+kappa*kappa/5
    mu=s.simplify((4*J0*J0+J0*J2-M.subs(k,kappa))/(2*rho*norm))
    target=s.Rational(27,16)-s.sqrt(105)/64
    assert s.simplify(mu-target)==0
    return str(mu),str(s.N(mu,18))

if __name__=='__main__':
    print('both-exposed padding kernel checks',pair_check())
    print('all integer toggle targets',sum(toggles(p) for p in range(2,201)))
    print('alternating cell polynomial identities',alt_kernel_check())
    print('mu(1)',mu_one())
