#!/usr/bin/env python3
"""Exact symbolic 120-inequality proof of K_a + C4 + K_b Newton simplex, a,b>=4.
Requires sympy==1.14.0. No sampled parameter values or floating-point convex hull.
"""
import sympy as sp
A,B,X,Y=sp.symbols('a b x y',integer=True,nonnegative=True)
CORE=((0,0),(1,0),(2,0),(2,1),(3,1),(4,2))
def inverse(r,s,m,e):
 S=A+B;P=A*B
 c1=r+s+m;c2=r*s+m*(r+s)+e;c3=m*r*s+e*(r+s);c4=e*r*s
 V=sp.cancel(c4/(2*P))
 U=sp.cancel((c3-(2*P+2*S)*V)/P)
 X1=sp.cancel((c2-S*U-(2*S+2)*V)/P)
 X0=sp.cancel((c1-S*X1-U-2*V)/B)
 return X0,X1,U,V
def main():
 assert sp.__version__=='1.14.0'
 n=0
 for r,s in ((0,0),(A,0),(0,B),(A,B)):
  for m,e in CORE:
   X0,X1,U,V=inverse(r,s,m,e)
   for gap in (X0,1-X0-X1,V,U-2*V,2*X1-U):
    g=sp.cancel(gap.subs({A:X+4,B:X+Y+4},simultaneous=True))
    num,den=sp.fraction(g)
    assert all(c>=0 for c in sp.Poly(num,X,Y).coeffs()),(r,s,m,e,gap)
    assert all(c>=0 for c in sp.Poly(den,X,Y).coeffs()),(r,s,m,e,gap)
    assert den.subs({X:0,Y:0})>0
    n+=1
 assert n==120
 # Basis determinant equals 2*b*(a*b)^3, hence nonzero
 S=A+B;P=A*B
 M=sp.Matrix.hstack(sp.Matrix([B,0,0,0]),sp.Matrix([S,P,0,0]),
                   sp.Matrix([1,S,P,0]),sp.Matrix([2,2*S+2,2*P+2*S,2*P]))
 assert sp.factor(M.det())==2*B*P**3
 print('PASS: 120 exact all-parameter facet inequalities and nonzero basis determinant')
if __name__=='__main__':main()
