#!/usr/bin/env python3
"""Exact tensor Bernstein certificate for large-row-core occupancy (requires sympy)."""
from sympy import symbols, Rational as Q, Poly, binomial
from math import factorial
u,v=symbols('u v')
alpha=(1+u)/2
for x,b in [(Q(2),Q(15,2)),(Q(8,5),Q(5))]:
    assert sum(x**j/factorial(j) for j in range(9)) + x**9/factorial(9)/(1-x/10) < b
for rho,eta,R,Z in [(Q(1),Q(1,6),Q(2,15),Q(2)),(Q(4,5),Q(1,20),Q(1,5),Q(3,2))]:
    h=2*rho-eta
    p=(h+alpha+(3-h-alpha)*v)/3
    for theta in [h+alpha-2*p,p]:
        lam=1-p+theta
        beta=alpha-p+theta
        G=2*p+theta-alpha-2*rho+2*eta
        C=(1-alpha)*(2+3*theta)+alpha*(lam+beta)
        L=(1-alpha)*lam
        f=Poly(2*p-2+R*((1-G)*(C+Z*L)+L*G),u,v)
        a,b=f.degree(u),f.degree(v)
        B=[[sum(f.coeff_monomial(u**k*v**l)*binomial(i,k)/binomial(a,k)*binomial(j,l)/binomial(b,l)
                for k in range(i+1) for l in range(j+1)) for j in range(b+1)] for i in range(a+1)]
        assert all(x>0 for row in B for x in row)
        print(rho,a,b,B)
