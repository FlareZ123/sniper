#!/usr/bin/env python3
"""Exact affine identities used in the characteristic-monodromy proof."""
import sympy as s
x = s.symbols('x', nonzero=True)
n = s.symbols('n', integer=True, nonnegative=True)
b, bx, bt, hyy, e, ex, et, ett = s.symbols('b bx bt hyy e ex et ett', nonzero=True)
hz, hzy, hzz = x**n*b, x**n*bt, n*x**(n-1)*b+x**n*bx
T = 4*hz**2*ett+4*hz*(hzy*et+hyy*ex)+(hzz*hyy-hzy**2)*e
V = 4*x*ex+n*e+x*bx/b*e+x**(n+1)*(4*b/hyy*ett+4*bt/hyy*et-bt**2/(b*hyy)*e)
assert s.simplify(T-x**(n-1)*b*hyy*V)==0
print('PASS characteristic normal Euler equation (V), arbitrary n')
a,c = s.symbols('a c', nonzero=True)
ez,ey,ezz,ezy,eyy = a*e,c*e,a*a*e,a*c*e,c*c*e
J=e*(ezz*eyy-ezy**2)+ez**2*eyy+ey**2*ezz+2*ez*ey*ezy
assert s.expand(J-4*a*a*c*c*e**3)==0
print('PASS characteristic dominant exponential cubic coefficient')
gzz,hyy=s.symbols('gzz hyy', nonzero=True)
gy,gyy,gzy,hz,hzz,hzy=(0,)*6
K=e*(gzz*hyy+hzz*gyy-2*gzy*hzy)/4+2*ezy*gy*hz+ez*(gyy*hz+hzy*gy)+ey*(gzy*hz+hzz*gy)
assert s.simplify(K-e*gzz*hyy/4)==0
print('PASS real characteristic crossing constant determinant')
