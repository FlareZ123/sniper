#!/usr/bin/env python3
"""Independent exact coefficient verification for the weighted quartic Jensen lemma."""
from itertools import combinations
from sympy import symbols, Poly
from math import prod
a,b,c,h0,h1,h2=symbols('a b c h0 h1 h2')
A=[a,b,c];H=[h0,h1,h2];W=sum(A);pairs=list(combinations(range(3),2))
ws=[A[i]+A[j] for i,j in pairs]
# Clear denominators by 12 W^4 product(ws^3).
P=prod(w**3 for w in ws)
M=sum(x*y for x,y in zip(A,H))
lhs=12*(W**3*P*sum(x*y**4 for x,y in zip(A,H))+P*M**4)
rhs=0
for m,(i,j) in enumerate(pairs):
 k=3-i-j;w=ws[m];delta=A[j]-A[i];mm=A[i]*H[i]+A[j]*H[j];E=w*H[k]-mm;d=H[i]-H[j]
 other=prod(ws[r]**3 for r in range(3) if r!=m)
 lhs-=12*W**3*mm**4*other
 ln=3*W*mm+W*delta*d-w*E
 N=d**2*(W**2*(3*w**2+delta**2)*d**2+4*W*w*delta*d*E-4*w*(3*W-w)*E**2)
 rhs+=a*b*c*other*(8*d**2*ln**2+N)
assert Poly(lhs-rhs,a,b,c,h0,h1,h2).is_zero
print('Cleared full weighted quartic identity PASS',flush=True)
# Construct N directly for sorted rows and check its middle-weight coefficients.
x,y,u,v,z,t=symbols('x y u v z t');Hs=[0,x,x+y];N=0
for m,(i,j) in enumerate(pairs):
 k=3-i-j;w=ws[m];delta=A[j]-A[i];d=Hs[i]-Hs[j];E=w*Hs[k]-A[i]*Hs[i]-A[j]*Hs[j]
 N+=d**2*(W**2*(3*w**2+delta**2)*d**2+4*W*w*delta*d*E-4*w*(3*W-w)*E**2)*prod(ws[r]**3 for r in range(3) if r!=m)
N=Poly(N,b,a,c,x,y)
assert N.degree(b)==8
coeff=[sum(co*a**i*c**j*x**k*y**l for (bb,i,j,k,l),co in N.terms() if bb==n) for n in range(9)]
assert all(co>=0 for (bb,i,j,k,l),co in N.terms() if bb>=2)
expected=4*a*a*c*c*(a+c)**2*(c*x-a*y)**2*(a*a*y*y+2*a*c*(x*x+x*y+y*y)+c*c*x*x)
assert Poly(coeff[0]-expected,a,c,x,y).is_zero
C=coeff[1];assert Poly(C-C.subs({a:c,c:a,x:y,y:x},simultaneous=True),a,c,x,y).is_zero
C=C.subs({a:u+v,c:u},simultaneous=True)
assert all(co>=0 for co in Poly(C.subs({x:z,y:z+t},simultaneous=True),u,v,z,t).coeffs())
G1=16*u**4*v**5*t**4-144*u**4*v**5*z*t**3+456*u**4*v**5*z*z*t*t
G2=16*u**4*v**5*t**4-32*u**3*v**6*z*t**3+24*u*u*v**7*z*z*t*t
assert 144**2<=4*16*456 and 32**2<=4*16*24
assert all(co>=0 for co in Poly(C.subs({x:z+t,y:z},simultaneous=True)-G1-G2,u,v,z,t).coeffs())
print('Residual binary-quartic nonnegativity: all exact coefficient checks PASS')
