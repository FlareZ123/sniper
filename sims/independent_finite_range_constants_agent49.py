#!/usr/bin/env python3
"""Independent exact-rational replay of Agent 5's finite-range visibility constants.

This deliberately reconstructs the polynomial integrals from coefficients rather
than copying the Lean numerator expressions. It verifies only the scalar algebra;
the Gaussian tail inequalities and stochastic visibility proof remain analytic.
"""
from fractions import Fraction as F
from math import comb


def add(a, b):
    out = [F(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return trim(out)


def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def mul(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return trim(out)


def derivative(a):
    return [F(i) * a[i] for i in range(1, len(a))] or [F(0)]


def translate_one(a):
    # Return a(x+1), in ascending coefficient order.
    out = [F(0)] * len(a)
    for k, ak in enumerate(a):
        for j in range(k + 1):
            out[j] += ak * comb(k, j)
    return trim(out)


def primitive_at(poly, x):
    return sum(c * F(x) ** (k + 1) / (k + 1)
               for k, c in enumerate(poly))


def integrate(poly, lo, hi):
    return primitive_at(poly, hi) - primitive_at(poly, lo)


# phi(x)=(1-x^2)^3 = 1-3x^2+3x^4-x^6 on [-1,1].
phi = [F(1), F(0), F(-3), F(0), F(3), F(0), F(-1)]
dphi = derivative(phi)
assert sum(phi[k] * F(1) ** k for k in range(len(phi))) == 0
assert sum(phi[k] * F(-1) ** k for k in range(len(phi))) == 0
assert sum(dphi[k] * F(1) ** k for k in range(len(dphi))) == 0
assert sum(dphi[k] * F(-1) ** k for k in range(len(dphi))) == 0

c0 = integrate(mul(phi, phi), -1, 1)
c1 = integrate(mul(translate_one(phi), phi), -1, 0)
energy = integrate(mul(dphi, dphi), -1, 1)
assert c0 == F(2048, 3003), c0
assert c1 == F(673, 8580), c1
assert energy == F(1024, 385), energy

sigma11 = 2 * (c0 - c1) / energy
sigma12 = c0 / energy
sigma22 = 2 * c0 / energy
assert (sigma11, sigma12, sigma22) == (
    F(12083, 26624), F(10, 39), F(20, 39)
)
det = sigma11 * sigma22 - sigma12 * sigma12
assert det == F(130045, 778752), det

# Standardized marginal thresholds for Pr(X1>1)-Pr(X2>=2).
a2 = 1 / sigma11
b2 = 4 / sigma22
assert F(1) < a2 < F(9, 4), a2
assert b2 > F(729, 100), b2

# The elementary rational lower margin used to certify positivity of the
# two-Mills-inequality lower bound.
mills_margin = F(1, 26) - F(25, 1296)
assert mills_margin == F(323, 16848)
assert mills_margin > 0

# Exact one-dimensional m=0 sign-probability parameter.
assert F(10240, 36249) < 1

print("PASS: phi3 integrals, gradient energy, increment covariance, determinant,")
print("      standardized-threshold comparisons, and positive Mills margin.")
print(f"C0={c0}; C1={c1}; energy={energy}")
print(f"Sigma=[[{sigma11},{sigma12}],[{sigma12},{sigma22}]]")
print(f"det(Sigma)={det}; Mills margin={mills_margin}")
