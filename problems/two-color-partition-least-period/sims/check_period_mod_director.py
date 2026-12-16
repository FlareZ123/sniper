"""Exact polynomial diagnostic for modular least-period proof.
Usage: python check_period_mod_director.py [max_j] (default 30).
Only finite regression; all-order proof is analytic.
"""
import sys
from sympy import Poly, Symbol, cyclotomic_poly, gcd, resultant, ZZ
from math import lcm
x = Symbol('x')
J = int(sys.argv[1]) if len(sys.argv)>1 else 30
one = Poly(1, x, domain=ZZ)

def phi(d):
    return Poly(cyclotomic_poly(d, x), x, domain=ZZ)

def active(j, d):
    return d % 2 == 1 and j % d >= d//2

ph = {d: phi(d) for d in range(1, 2*J+2)}
A, D = one, -ph[1]
checks = 0
for j in range(J+1):
    if j:
        Dnew = -one
        for d in range(1, 2*j+2, 2):
            if active(j,d): Dnew *= ph[d]
        X = Poly(x**j,x,domain=ZZ)
        V = Poly(1-x**(2*j+1),x,domain=ZZ)
        A = (((one-X)*A + X*D)*Dnew).exquo(V*D)
        D = Dnew
    assert A.degree() < D.degree() and A.eval(0)==D.eval(0)==1
    assert gcd(A,D).degree()==0
    E = one
    for c in range(2,j+1,2): E *= ph[c]**(j//c)
    for d in range(j+1, 2*j+2):
        if d%2==0: continue
        s = (d-1)//2
        # (-z^{-s})^s; the monomial exponent is reduced modulo d.
        B = Poly((-1)**s*x**((-s*s)%d), x, domain=ZZ) * E
        assert (A-B).rem(ph[d]).is_zero, (j,d)
        # Exact integral resultant +/-1 is stronger than finitely many p tests.
        assert abs(resultant(A,ph[d]))==1, (j,d)
        checks += 1
    if j in (0,10,20,30,J): print('j',j,'degree',D.degree(),'checks',checks,flush=True)
print('PASS', checks, 'upper-half congruences and unit resultants; j=0..',J)
