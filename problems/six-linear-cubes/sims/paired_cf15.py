#!/usr/bin/env python3
"""Exact illustration of the rational-function continued fractions in the large-gauge proof.

Uses rational SymPy polynomials only; not a numerical root-finding certificate.
The proof of arbitrary depth and the real-root estimates are in the manuscript.
"""
import sympy as S
from itertools import permutations

z, t, x, y = S.symbols('z t x y')


def chart(q, r, s):
    p = q**3*(x**3+1)-(r*x+s)**3
    b = 3*q**2*x*(r*x+s)
    assert S.degree(S.gcd(p, b), x) == 0
    return p, b


def valuation(f, var):
    if f == 0:
        return S.oo
    return min(i[0] for i, c in S.Poly(f, var).terms() if c)


def formal_branch(q, r, s, precision):
    """x(t)=t*y(1/t), with the simple nonzero root y(0)."""
    p, b = chart(q, r, s)
    G = S.Poly(S.expand(z**3*(p.subs(x, y/z)+b.subs(x, y/z)/z)), y, z)
    y0 = -S.Rational(3*q*q*r, q**3-r**3)
    derivative = S.diff(G.as_expr(), y).subs({y:y0,z:0})
    assert derivative != 0 and G.as_expr().subs({y:y0,z:0}) == 0
    a = y0
    # Evaluate by polynomial multiplication modulo z^(precision+1).
    for i in range(1, precision+1):
        c = S.expand(G.as_expr().subs(y, a)).coeff(z,i)
        a += -c/derivative*z**i
    assert valuation(S.expand(G.as_expr().subs(y,a)),z) >= precision+1
    return S.expand(a/z)


def polynomial_part(frac):
    num, den = S.fraction(S.cancel(frac))
    return S.div(num, den, t)[0]


def convergents(q, r, s, depth=4, precision=20):
    p, b = chart(q,r,s)
    branch = formal_branch(q,r,s,precision)
    a = S.expand(branch.subs(z, 1/t))
    pp,p0,qp,q0 = S.Integer(0),S.Integer(1),S.Integer(1),S.Integer(0)
    result=[]
    for j in range(depth+1):
        a_j=polynomial_part(a)
        pj,qj=S.expand(a_j*p0+pp),S.expand(a_j*q0+qp)
        assert S.expand(pj*q0-p0*qj) == (-1 if j % 2 == 0 else 1)
        dj=int(S.degree(qj,t))
        R=S.cancel(qj**3*(p.subs(x,pj/qj)+t*b.subs(x,pj/qj)))
        assert R != 0
        R=S.Poly(R,t,domain=S.QQ).as_expr()
        rem=S.cancel(qj*branch.subs(z,1/t)-pj)
        num,den=S.fraction(rem)
        next_degree=int(S.degree(den,t)-S.degree(num,t))
        assert next_degree > dj
        assert S.degree(R,t)==2+2*dj-next_degree
        result.append((dj,next_degree,int(S.degree(R,t))))
        pp,p0,qp,q0=p0,pj,q0,qj
        a=S.cancel(1/(a-a_j))
    return result


if __name__=='__main__':
    for q,r,s in permutations((1,36,81)):
        rows=convergents(q,r,s)
        print((q,r,s), 'D_j,D_(j+1),deg R_j:', rows)
    print('PASS: all six charts, five convergents each, exact determinants and residual degrees')
