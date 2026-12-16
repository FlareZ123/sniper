#!/usr/bin/env python3
"""Exact polynomial certificates for the equal-smallest-pair shell theorem.
Requires SymPy; no floating-point data or numerical optimizers.
The numerator lists are in ascending powers of X, by row Y^j.
"""
import sympy as s
X,Y,a,b=s.symbols('X Y a b')
r,t=1-a,1-b
P=lambda a,b:a*a*b*b-2*a*a*b+a*a-4*a*b*b+2*a*b+3*b*b
L=P(a,b)/(3*b*b)
sig=P(b,a)/(3*a*a)
K=(3*a+3*b-a*b)/9
U0=L*b/r-(3*a+9*b-2*a*b)/9
k=s.factor(K/U0)
C=L*k/r
A=r*(1+k)/3
B=t*(1+3*k)/3
D=sig/t
A1=r*(3+k)/3
B1=t*(1+k)/3
margins=[C-A,C*b-A+k*(C*t-B),D-B1,D*a-B1+(D*r-A1)/k]
E=3*X**3+6*X**2*Y+8*X**2+3*X*Y**2+10*X*Y+6*X+2*Y**2+3*Y
F=5*X**2+5*X*Y+6*X+3*Y
dens=[3*X*(X+1)*(X+Y)*E,3*X*(X+1)*(X+Y+1)*E**2,
      3*X**2*(X+Y+1)*E,3*X*(X+1)*(X+Y+1)*F*E]
rows=[
 [[0,0,0,24,53,33,5],[0,0,42,115,86,15],[0,27,82,73,15],[6,20,20,5]],
 [[0,0,0,0,144,507,693,454,139,15],[0,0,0,312,1400,2326,1790,626,75],
  [0,0,264,1471,2992,2746,1114,150],[0,102,731,1836,2038,976,150],
  [15,165,535,728,419,75],[12,58,100,70,15]],
 [[0,0,0,24,71,69,26,3],[0,0,30,138,181,86,12],[0,15,89,162,102,18],
  [3,24,57,50,12],[2,7,8,3]],
 [[0,0,0,0,288,951,1221,757,223,24],[0,0,0,552,2377,3785,2815,971,120],
  [0,0,420,2215,4389,3999,1654,240],[0,150,966,2358,2677,1366,240],
  [21,187,584,832,539,120],[10,51,96,79,24]]]
for i,(m,den,rr) in enumerate(zip(margins,dens,rows),1):
    num=sum(c*X**k*Y**j for j,row in enumerate(rr) for k,c in enumerate(row))
    assert all(c>=0 for row in rr for c in row) and any(c>0 for c in rr[0])
    dp=s.Poly(den,X,Y)
    assert all(c>0 for c in dp.coeffs()) and dp.eval(Y,0)!=0
    z=s.factor(m.subs({a:X/(1+X),b:(X+Y)/(1+X+Y)},simultaneous=True))
    assert s.factor(z*den-num)==0
    print('margin',i,'PASS',len(s.Poly(num,X,Y).terms()),'positive numerator monomials')
print('All four margins strictly positive for X>0, Y>=0.')
