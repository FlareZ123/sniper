#!/usr/bin/env python3
"""Exact 360 universal Newton facet inequalities for diamond and paw core families.
SymPy 1.14.0 rational operations; no sampled sizes or floating-point convex hull.
"""
import sympy as sp
A,B,X,Y=sp.symbols('a b x y',integer=True,nonnegative=True)
CORE={
 'diamond':((0,0,1),(1,0,4),(2,0,5),(2,1,1),(3,0,2),(3,1,2),(4,1,1)),
 'paw':((0,0,1),(1,0,4),(2,0,4),(2,1,2),(3,0,1),(3,1,2),(3,2,1),(4,2,1))}
def inverse(r,s,m,e):
 S=A+B;P=A*B
 c1=r+s+m;c2=r*s+m*(r+s)+e;c3=m*r*s+e*(r+s);c4=e*r*s
 V=sp.cancel(c4/P);U=sp.cancel((c3-S*V)/P)
 X1=sp.cancel((c2-S*U-V)/P)
 X0=sp.cancel((c1-S*X1-U)/B)
 return X0,X1,U,V
def main():
 assert sp.__version__=='1.14.0'
 for name,rows in CORE.items():
  assert sum(h for m,e,h in rows)==16
  count=0
  for r,s in ((0,0),(A,0),(0,B),(A,B)):
   for m,e,h in rows:
    X0,X1,U,V=inverse(r,s,m,e)
    G=(X0,1-X0-X1,V,X1-V,U-2*V,3*X1+V-U) if name=='diamond' else (
       X0,1-X0-X1,V,2*X1-V,2*U-3*V,6*X1+V-2*U)
    for gap in G:
     z=sp.cancel(gap.subs({A:X+4,B:X+Y+4},simultaneous=True))
     n,d=sp.fraction(z)
     assert all(k>=0 for k in sp.Poly(n,X,Y).coeffs()),(name,r,s,m,e,gap)
     assert all(k>=0 for k in sp.Poly(d,X,Y).coeffs()),(name,r,s,m,e,gap)
     assert d.subs({X:0,Y:0})>0
     count+=1
  assert count==(168 if name=='diamond' else 192)
  print('PASS',name,'exact universal corner inequalities:',count)
 S=A+B;P=A*B
 M=sp.Matrix.hstack(sp.Matrix([B,0,0,0]),sp.Matrix([S,P,0,0]),
                   sp.Matrix([1,S,P,0]),sp.Matrix([0,1,S,P]))
 assert sp.factor(M.det())==B*P**3
 print('PASS basis determinant b*(ab)^3; 360 all-parameter inequalities exact')
if __name__=='__main__':main()
