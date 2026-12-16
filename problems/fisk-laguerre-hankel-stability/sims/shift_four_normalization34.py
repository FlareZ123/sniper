#!/usr/bin/env python3
"""Independent exact bridge check for ordinary Fisk H_(m,4).
Uses three unrelated polynomial determinants, with SymPy rationals only.
This verifies bounded examples of the analytic normalization, not all m.
"""
from math import comb, factorial, prod
import sympy as sp
x, y = sp.symbols('x y')
Q = sp.QQ
from sympy.polys.fields import field
K, X = field("X", Q)

def poly(expr):
    return sp.Poly(expr, x, domain=Q)

def laguerre(k):
    return poly(sum(sp.Rational(comb(k,j),factorial(j))*x**j for j in range(k+1)))

def det_bareiss(a):
    a = [row[:] for row in a]
    n = len(a)
    prev = poly(1)
    sign = 1
    for k in range(n-1):
        if a[k][k].is_zero:
            j = next(j for j in range(k+1,n) if not a[j][k].is_zero)
            a[k],a[j] = a[j],a[k]
            sign = -sign
        d = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                a[i][j]=(d*a[i][j]-a[i][k]*a[k][j]).exquo(prev)
        for i in range(k+1,n): a[i][k]=poly(0)
        prev=d
    return sign*a[-1][-1]

def diff(p,j):
    for _ in range(j):p=p.diff()
    return p

for m in range(1,13):
    N=m+1; B=N*(N+1)
    # Direct original H, not a transformed determinant.
    ps=[laguerre(4+j) for j in range(2*m-1)]
    H=det_bareiss([[ps[i+j] for j in range(m)] for i in range(m)])
    C=sp.Rational(prod(factorial(j) for j in range(m)),prod(factorial(m+3+j) for j in range(m)))
    F=H.exquo(poly((-1)**(m*(m-1)//2)*C*x**(m*(m-1))))
    assert F.degree()==4*m and F.LC()==1 and all(c>0 for c in F.all_coeffs())
    # Direct independent gamma-moment 4x4 determinant.
    M=[[poly(sum(comb(m,k)*factorial(2*m-1+i+j-k)*x**k for k in range(m+1))) for j in range(4)] for i in range(4)]
    Z=sp.Matrix(4,4,lambda i,j:factorial(m-1+i+j)).det()
    assert F==det_bareiss(M).exquo(poly(Z))
    # Exact transposed Wronskian via generalized binomial definition.
    def monic_lag(k):
        return poly(sum((-1)**(k+j)*sp.Rational(factorial(k),factorial(j))*sp.binomial(k-2*N-1,k-j)*x**j for j in range(k+1)))
    p=[monic_lag(j) for j in range(N-1,N+3)]
    assert F==det_bareiss([[diff(q,i) for q in p] for i in range(4)]).exquo(poly(12))
    # Direct rational Riccati / J identities, with r from its factorial formula.
    r=poly(sum(sp.Rational(factorial(2*N-j),factorial(j)*factorial(N-j))*x**j for j in range(N+1)))
    assert r==p[1]
    def tofield(p):
        return sum(K(c)*X**e[0] for e,c in p.terms())
    rr=tofield(r)
    g=X+N-X*rr.diff(X)/rr
    g1=g.diff(X); g2=g1.diff(X); g3=g2.diff(X)
    assert X*g1-g*g-(1-X)*g+B==0
    J=(3*g2*g2-2*g1*g3)/12
    assert rr**4*J/B==tofield(F)
    A=rr**3*g2
    assert J*(1-g1)/(g2/2)**2==1-(X*A.diff(X)/A).diff(X)/3
    print('m=%d: original / gamma / transposed Wronskian / Riccati / J / V all exact PASS'%m,flush=True)
