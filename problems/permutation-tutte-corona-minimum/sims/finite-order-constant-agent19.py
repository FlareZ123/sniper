#!/usr/bin/env python3
"""Exact symbolic certificate for the finite-order constant minimizer.

Requires SymPy. All assertions use exact rational polynomial arithmetic.
"""
import sympy as S

z = S.symbols("z")
cubic = 3*z**3 - 12*z**2 + 18*z - 8
U = [2-z, (2-z*z)/2]
V = [z, 2*z-z*z/2]
alpha = [S.diff(u,z)/u for u in U]
beta = [S.diff(v,z)/v for v in V]
A = [S.diff(a,z) for a in alpha]
B = [S.diff(b,z) for b in beta]
r, s = S.factor(alpha[0]+beta[0]), S.factor(alpha[1]+beta[1])
c2 = S.factor(r/(2*r-s))
c1 = S.factor(1-2*c2)
d2 = S.factor(-(alpha[0]-beta[0])/(alpha[1]-beta[1]))
L = S.factor(-(alpha[0]*c1+alpha[1]*c2)/2)
E = S.factor(-(alpha[0]+alpha[1]*d2))
Q = S.factor(-((A[0]+B[0])*c1+(A[1]+B[1])*c2)/2)
J = S.factor(-((A[0]-B[0])+(A[1]-B[1])*d2))
closed = [
    -(z-2)*(2*z-1)/(2*(3*z*z-6*z+4)),
    -(2*z-1)/(z*z-z+2),
    -(6*z**5-33*z**4+76*z**3-102*z*z+64*z-8) /
        (z*(z-4)*(z-2)*(z*z-2)*(3*z*z-6*z+4)),
    -2*(z**4+12*z**3-58*z*z+80*z-24) /
        (z*(z-4)*(z-2)**2*(z*z-2)*(z*z-z+2)),
]
for actual, target in zip([L,E,Q,J], closed):
    assert S.cancel(actual-target) == 0
den = z*z*(z-4)**2*(z-2)**2*(z*z-2)**2*(z*z-z+2)**2*(3*z*z-6*z+4)**2
num = S.factor(S.factor(J*J*L*L-2*E*E*Q*Q)*den)
assert S.denom(num) == 1
rem = S.rem(num,cubic,z)
expected = 10048*z*z-S.Rational(327040,27)*z+S.Rational(92992,27)
assert S.expand(rem-expected) == 0
lo, hi = S.Rational(7469,10000), S.Rational(747,1000)
assert cubic.subs(z,lo) == -S.Rational(119291873,10**12)
assert cubic.subs(z,hi) == S.Rational(390169,10**9)
assert S.expand(S.diff(cubic,z)-(9*(z-S.Rational(4,3))**2+2)) == 0
assert expected.subs(z,lo) == S.Rational(110788679,42187500) > 0
assert S.diff(expected,z).subs(z,lo) == S.Rational(48888728,16875) > 0
assert S.diff(expected,z,2) == 20096 > 0
# Crossing and derivative signs used in the preliminary result.
assert S.cancel(4*(U[1]*V[1]-(U[0]*V[0])**2)/z + cubic) == 0
p = S.Rational(373,500)
assert cubic.subs(z,p) < 0
assert S.diff(U[1]*V[1],z).subs(z,p) < 0
print("PASS: 4 rational identities, reduced numerator, root bracket, strict positive sign")
# Non-proof numerical report.
sigma = S.nsolve(cubic,z,S.Rational(3,4),prec=50)
g = (z*(2-z)).subs(z,sigma)
C = (2*S.pi*L*L/Q).subs(z,sigma)
print("sigma =",S.N(sigma,25))
print("g =",S.N(g,25))
print("C* =",S.N(C,25))
