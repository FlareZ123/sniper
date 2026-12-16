#!/usr/bin/env python3
"""Exact identities for the Petrov quartic counterexample and sharp multiplier.

This checks symbolic polynomial identities, not the full quantified theorem.
The manuscript supplies the integer-square, parity, and degree arguments.
"""
import sympy as sp

x, t, m, N, D, a, u, v, S = sp.symbols('x t m N D a u v S')
q = x**2 - (m**2 - 1)
f = q**2 + x + m
checks = []

def check(name, expr):
    assert sp.expand(expr) == 0, (name, sp.expand(expr))
    checks.append(name)

check('strict positivity expansion',
      f.subs(x, -m-t) -
      (1+(4*m-1)*t+(4*m*m+2)*t*t+4*m*t**3+t**4))
assert sp.Poly(f, x).degree() == 4
assert sp.Poly(f, x).LC() == 1
checks.append('degree four and monic')

remainder = sp.rem((u+v*x)**2, x*x-D, x)
check('quadratic quotient square', remainder-(u*u+D*v*v+2*u*v*x))
check('quartic quotient image', sp.rem(N*f, q, x)-(N*m+N*x))
check('uniform multiplier gap',
      ((m*m-1)-N*m).subs(m, N+2)-(2*N+3))

qq = x*x-D
basis_expansion = (a*a*qq*qq + 2*a*v*x*qq +
                   (2*a*u+v*v)*qq + 2*u*v*x + u*u+D*v*v)
check('five coefficient identities', (a*qq+u+v*x)**2-basis_expansion)
check('sharp norm identity',
      N*m-(m*m-1)*S-(m-1)*N+(m-1)**2*S - (N-2*(m-1)*S))
check('sharp SOS upper certificate',
      (4*m-2)*f -
      ((x+m-1)**2+(x+m)**2+(q-1)**2+(4*m-3)*q*q))
check('concrete m=2 certificate',
      6*f.subs(m,2)-((x+1)**2+(x+2)**2+(x*x-4)**2+5*(x*x-3)**2))

for name in checks:
    print('PASS:', name)
print(f'PASS: {len(checks)} exact symbolic checks; no floating-point arithmetic.')
print('SCOPE: These are algebraic identities, not a substitute for the quantified proof.')
