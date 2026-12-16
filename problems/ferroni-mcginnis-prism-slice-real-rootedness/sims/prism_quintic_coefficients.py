"""Exact formal series/translation audit for residual degrees q=10,11."""
import sympy as s
from math import factorial
X,R,U,V,L,z,T=s.symbols('X R U V L z T')
for q in (10,11):
 Q=s.Integer(q+1)
 Y=R-X**2/Q
 Z=-X**3/Q**2+3*X*R/Q+U
 W=-X**4/Q**3+6*X**2*R/Q**2+4*X*U/Q+V
 J=-X**5/Q**4+10*X**3*R/Q**3+10*X**2*U/Q**2+5*X*V/Q+L
 ell=[0,-X/24,-Y/2880,Z/181440,-W/9676800,J/479001600]
 c=[s.Integer(1)]
 for j in range(1,6):c.append(s.expand(sum(k*ell[k]*c[j-k] for k in range(1,j+1))/j))
 f=sum(s.Integer(factorial(q)//factorial(q-2*j))*c[j]*z**(5-j) for j in range(6))
 shift=-f.expand().coeff(z,4)/5
 p=s.Poly(s.expand(f.subs(z,z+shift)),z)
 if q==10:
  a=-7*R/4-12*X**2/11
  b=-67*R*X/44+5*U/6-32*X**3/121
  cc=7*R**2/64-5*R*X**2/242+101*U*X/132-3*V/16+192*X**4/1331
  d=L/132+25*R**2*X/352-R*U/144+1836*R*X**3/14641+689*U*X**2/5324-353*V*X/2904+4608*X**5/161051
 else:
  a=-11*R/4-187*X**2/144
  b=-55*R*X/24+11*U/6-253*X**3/864
  cc=77*R**2/192+143*R*X**2/576+77*U*X/48-11*V/16+385*X**4/1728
  d=L/12+143*R**2*X/576-11*R*U/144+955*R*X**3/3456+329*U*X**2/1728-61*V*X/144+1225*X**5/31104
 assert s.expand(p.as_expr()-(z**5+a*z**3+b*z**2+cc*z+d))==0
 print('PASS q',q,'depressed quintic',p.as_expr(),flush=True)
# Audit the fifth moment identity by a symbolic expansion in 3 coordinates.
Q=s.symbols('Q',positive=True)
v=s.symbols('v0:3');y=s.symbols('y');t=-sum(v)/Q
X0=Q*y+sum(v);R0=sum(a*a for a in v)+Q*t*t
R3=sum(a**3 for a in v)+Q*t**3;R4=sum(a**4 for a in v)+Q*t**4;R5=sum(a**5 for a in v)+Q*t**5
U0=3*R0*t-R3;V0=6*R0*t*t-4*R3*t+R4;L0=10*R0*t**3-10*R3*t*t+5*R4*t-R5
J0=-X0**5/Q**4+10*X0**3*R0/Q**3+10*X0**2*U0/Q**2+5*X0*V0/Q+L0
assert s.expand(J0-(- (Q+len(v))*y**5+sum((y-a)**5 for a in v)))==0
print('PASS fifth moment identity')
