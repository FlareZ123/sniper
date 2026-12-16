#!/usr/bin/env python3
"""Exact checks supporting the small equilateral-sphere theorem (Agent27).
Requires Python 3 and SymPy. No floating-point arithmetic.
The topological/structural classification is proved in the manuscript.
"""
from itertools import combinations
from fractions import Fraction as F
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import GF

p = 101
A = [-25,-25,32,-36,19,-49,-40,-41,-30,22,26,-34,-43]
B = [32,-17,0,-20,20,7,-17,7,-29,-42,-50,-30,38]
U = [16,35,-43,32,-32,-34,-21,11,3,32,-9,-13]
V = [22,-40,7,-46,16,9,-10,7,37,11,-20,-28]

def poly_value(coeff, t):
    v = 0
    for c in reversed(coeff):
        v = (v*t+c) % p
    return v

def mod_det(M):
    """Independent exact field elimination; no division by a zero pivot."""
    M = [[int(v)%p for v in row] for row in M]
    d = 1
    for i in range(len(M)):
        k = next((k for k in range(i,len(M)) if M[k][i]), None)
        if k is None: return 0
        if k != i:
            M[i],M[k] = M[k],M[i]; d = -d
        a = M[i][i]; d = d*a % p
        for k in range(i+1,len(M)):
            b = M[k][i]*pow(a,-1,p) % p
            for j in range(i,len(M)): M[k][j] = (M[k][j]-b*M[i][j])%p
    return d%p

def sylvester(a,b):
    # Descending coefficients, retaining leading zeros after specialization.
    m,n=len(a)-1,len(b)-1
    return [[0]*i+a+[0]*(n-1-i) for i in range(n)] + [[0]*i+b+[0]*(m-1-i) for i in range(m)]

def main():
    def f(x): return 4-4/(4-x)
    def g(x): return (f(x)-1)**2
    def h(x): return f(x)*(f(x)-2)**2
    x=F(1); y=g(x); z=F(22,7)
    def heron(x,y,z): return (4-y)*(2*(x+z+x*z)-1-x*x-z*z)-4*x*z
    assert g(g(x))==F(9,121) and g(h(x))==F(900,361)
    assert heron(x,y,x)==F(-1,3) and heron(x,y,z)==F(-1364,147)
    # The 6x6 squared distance matrix of the prism core; upper and lower
    # triangles labelled cyclically, matching unit bars i--(i+3).
    x,y,z=S.symbols('x y z'); var=(x,y,z)
    D=S.zeros(6)
    for i,j in combinations(range(6),2):
        if (i<3)==(j<3) or j==i+3: D[i,j]=D[j,i]=1
    for i,a in enumerate(var):
        j=(i+1)%3
        D[i,j+3]=D[j+3,i]=4-a
        D[j,i+3]=D[i+3,j]=4-4/a
    G=S.Matrix(5,5,lambda i,j:(D[0,i+1]+D[0,j+1]-D[i+1,j+1])/2)
    C=G[:2,2:]; H=G[2:,2:]-C.T*G[:2,:2].inv()*C
    def minor(I,J,m):
        q=S.Poly(S.cancel(m*H.extract(I,J).det()),x,y,z,domain=S.ZZ)
        return q
    P=minor((0,1),(0,1),12*x*x*y*y)
    Q=minor((0,2),(0,2),12*x*x*z*z)
    R=minor((0,2),(1,2),12*x*y*z*z)
    degrees=[(v.degree(y),v.degree(z)) for v in (P,Q,R)]
    assert degrees==[(2,2),(2,4),(3,3)]
    T,Z,Y=ring('z,y',GF(p))
    q=[T.from_expr(v.as_expr().subs(x,3)) for v in (P,Q,R)]
    a=S.Poly(q[0].resultant(q[1]).as_expr(),y,modulus=p)
    b=S.Poly(q[0].resultant(q[2]).as_expr(),y,modulus=p)
    assert list(reversed(a.all_coeffs()))==A and list(reversed(b.all_coeffs()))==B
    # Independent Sylvester checks at 13 distinct y values. Degree bounds
    # ensure these determine each specialized resultant polynomial.
    for t in range(13):
        def coeff(v,n):
            c=S.Poly(v.as_expr().subs({x:3,y:t}),z,modulus=p)
            return [int(c.nth(k)) for k in range(n,-1,-1)]
        v=coeff(P,2)
        assert mod_det(sylvester(v,coeff(Q,4)))==poly_value(A,t)
        assert mod_det(sylvester(v,coeff(R,3)))==poly_value(B,t)
    # Explicit Bezout certificate, ascending coefficient lists.
    u=S.Poly(sum(v*y**i for i,v in enumerate(U)),y,modulus=p)
    v=S.Poly(sum(v*y**i for i,v in enumerate(V)),y,modulus=p)
    assert u*a+v*b==S.Poly(1,y,modulus=p)
    print('PASS: 4 rational witnesses; integral P,Q,R degrees',degrees)
    print('PASS: two degree-12 resultants modulo 101 at x=3; 26 independent Sylvester determinant checks; Bezout identity')
    print('A=',A,'B=',B,'U=',U,'V=',V,sep='\n')
if __name__=='__main__': main()
