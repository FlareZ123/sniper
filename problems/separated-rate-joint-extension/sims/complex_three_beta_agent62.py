#!/usr/bin/env python3
"""Exact finite algebra for the Agent62 complex size-three beta theorem.

Standard library only.  The manuscript proves signed inversion, positivity,
global convexity, endpoint exclusions, and all analytic limit statements.
"""

from fractions import Fraction as F
from itertools import permutations


class Poly:
    """Sparse exact polynomials in four variables."""

    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.coeff = dict(value.coeff)
        elif isinstance(value, dict):
            self.coeff = {e: F(c) for e, c in value.items() if c}
        else:
            self.coeff = {(0, 0, 0, 0): F(value)} if value else {}

    def __add__(self, other):
        other = Poly(other)
        out = dict(self.coeff)
        for e, c in other.coeff.items():
            out[e] = out.get(e, F(0)) + c
            if not out[e]:
                del out[e]
        return Poly(out)

    __radd__ = __add__

    def __neg__(self):
        return Poly({e: -c for e, c in self.coeff.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) - self

    def __mul__(self, other):
        other = Poly(other)
        out = {}
        for e, c in self.coeff.items():
            for f, d in other.coeff.items():
                ef = tuple(x+y for x, y in zip(e, f))
                out[ef] = out.get(ef, F(0)) + c*d
        return Poly(out)

    __rmul__ = __mul__

    def __truediv__(self, scalar):
        return self * (1/F(scalar))

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        result = Poly(1)
        for _ in range(n):
            result *= self
        return result

    def derivative(self, variable):
        out = {}
        for e, c in self.coeff.items():
            if e[variable]:
                f = list(e)
                f[variable] -= 1
                out[tuple(f)] = c*e[variable]
        return Poly(out)

    def __eq__(self, other):
        return self.coeff == Poly(other).coeff

    def __repr__(self):
        return repr(self.coeff)


A = Poly({(1, 0, 0, 0): 1})
B = Poly({(0, 1, 0, 0): 1})
X = Poly({(0, 0, 1, 0): 1})
Z = Poly({(0, 0, 0, 1): 1})


def check(label, actual, expected):
    assert Poly(actual) == Poly(expected), (
        f"{label}\nactual={Poly(actual)}\nexpected={Poly(expected)}"
    )


# 1. Reciprocal-transform determinant moments after clearing denominators.
ell, ell1, ell2, ell3 = A, B, X, Z
mu_num = -ell1
variance_num = ell*ell2-ell1**2
third_central_num = -ell**2*ell3+3*ell*ell1*ell2-2*ell1**3
check("second determinant reciprocal identity",
      mu_num**2-variance_num, 2*ell1**2-ell*ell2)
check("third determinant reciprocal identity",
      mu_num**3-3*mu_num*variance_num+third_central_num,
      -ell**2*ell3+6*ell*ell1*ell2-6*ell1**3)


# 2. At a=2, invert the lower-endpoint Laplace series through cubic order.
p = [Poly(1), -2*B, 3*B*(B-1), -4*B*(B-1)*(B-2)]
reciprocal = [Poly(1)]
for n in range(1, 4):
    reciprocal.append(-sum((p[j]*reciprocal[n-j]
                           for j in range(1, n+1)), Poly(0)))
for n, expected in enumerate((Poly(1), 2*B, B**2+3*B, 8*B)):
    check(f"endpoint reciprocal coefficient {n}", reciprocal[n], expected)
check("third derivative of the 1/s term", -6*reciprocal[3], -48*B)


# 3. Exact curvature numerator, including the quotient-rule derivatives.
x, q = X, 1-X
den = x*q
r_num = A*q-B*x
p_num = A*q**2+B*x**2
s_num = A*q**3-B*x**3
t_num = A*q**4+B*x**4
check("r prime quotient numerator",
      r_num.derivative(2)*den-r_num*den.derivative(2), -p_num)
check("r second quotient numerator",
      (-p_num).derivative(2)*den-2*(-p_num)*den.derivative(2),
      2*s_num)
check("r third quotient numerator",
      (2*s_num).derivative(2)*den-3*(2*s_num)*den.derivative(2),
      -6*t_num)
n0 = p_num**3-3*p_num*t_num+2*s_num**2
expanded_n0 = (
    A**2*(A-1)*q**6+B**2*(B-1)*x**6
    +3*A*B*(A-1)*x**2*q**4+3*A*B*(B-1)*x**4*q**2
    -4*A*B*x**3*q**3
)
check("curvature F numerator", n0, expanded_n0)
check("h_rr quotient numerator",
      2*(-p_num)**3+(-p_num)*(-6*t_num)-(2*s_num)**2,
      -2*n0)


# 4. F(z)=Xc(z^3+3z)+Yc(z^-3+3z^-1)-4.
# Multiply by z^3 and clear z^4 from its derivative.
xc, yc, z = A, B, Z
f_num = xc*z**6+3*xc*z**4+yc+3*yc*z**2-4*z**3
check("exact minimizer derivative",
      z*f_num.derivative(3)-3*f_num,
      3*(z**2+1)*(xc*z**4-yc))
check("critical-point value after substituting Y=X z^4",
      xc*z**6+3*xc*z**4+xc*z**4+3*xc*z**6,
      4*xc*z**4*(z**2+1))


# 5. Radical-removal factorization and the branch-safe squared identity.
v, w = A, B
check("radical factorization",
      v*w*(v+w)**2-(1-v**2)*(1-w**2),
      (1+v*w)*(v**2+w**2+v*w-1))
product, total = A*B, A+B
check("branch-safe parameter polynomial",
      product*(product-total+1)-(total-product)**2,
      product*(total+1)-total**2)
check("stated parameter form",
      product*(total+1)-total**2,
      A*B*(A+B)-(A**2+A*B+B**2))
check("symmetric parameter threshold",
      A**2*(2*A)-(3*A**2), A**2*(2*A-3))
check("a=3 parameter threshold",
      2*B*(2+B)-(4+2*B+B**2), B**2+2*B-4)


def det3(matrix):
    result = F(0)
    for perm in permutations(range(3)):
        inversions = sum(perm[i] > perm[j]
                         for i in range(3) for j in range(i+1, 3))
        term = F((-1)**inversions)
        for i in range(3):
            term *= matrix[i][perm[i]]
        result += term
    return result


def normalized_collocation(a, b, points):
    """Rows [1,-f'/f,f''/f], eliminating positive density factors."""
    aa, bb = a-1, b-1
    rows = []
    for x in points:
        r = aa/x-bb/(1-x)
        rp = -aa/x**2-bb/(1-x)**2
        rows.append([F(1), -r, r*r+rp])
    return det3(rows)


def parameter_polynomial(a, b):
    aa, bb = a-1, b-1
    return aa*bb*(aa+bb)-(aa*aa+aa*bb+bb*bb)


# 6. Exact interior and equality-boundary witnesses.
assert parameter_polynomial(F(5, 2), F(5, 2)) == 0
assert parameter_polynomial(F(12, 5), F(12, 5)) == -F(49, 125)
assert parameter_polynomial(F(3), F(9, 4)) == F(1, 16)
assert parameter_polynomial(F(3), F(11, 5)) == -F(4, 25)
assert normalized_collocation(
    F(5, 2), F(5, 2), (F(1, 4), F(1, 2), F(3, 4))
) == F(32, 3)
assert normalized_collocation(
    F(12, 5), F(12, 5), (F(49, 100), F(1, 2), F(51, 100))
) < 0

# The actual beta(2,2) polynomial rows at the three quarter points.
beta22_rows = []
for x in (F(1, 4), F(1, 2), F(3, 4)):
    beta22_rows.append([6*x*(1-x), -(6-12*x), F(-12)])
assert det3(beta22_rows) == -27

# Signed inverse normalization is (3!/12) times a triangular determinant 2.
assert F(6, 12)*det3([
    [F(1), F(0), F(0)],
    [F(2, 5), F(1), F(0)],
    [F(1, 5), F(4, 5), F(2)],
]) == 1


print("PASS: determinant moments and endpoint reciprocal-series obstruction.")
print("PASS: exact curvature numerator and global minimizer derivative.")
print("PASS: branch-safe radical elimination and parameter thresholds.")
print("PASS: exact boundary/interior collocation witnesses and normalization.")
print("Scope: finite algebra; the manuscript proves the full analytic classification.")
