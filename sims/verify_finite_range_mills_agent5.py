#!/usr/bin/env python3
"""Exact-arithmetic and numerical regression for the finite-range m=1 blocker bound.

The mathematical input is Sigma_11=12083/26624 and Sigma_22=20/39.
No independence assumption is made: P(X1>1, X2<2) >= P(X1>1)-P(X2>=2).
"""
from fractions import Fraction
from math import erfc, exp, pi, sqrt
from pathlib import Path

manuscript = Path("problems/gaussian-visibility-gradient-law/im-results/finite-range-isotropic-visibility-agent5.md").read_text()
assert "Joint measurability of the blocked set" in manuscript
assert r"\frac{323}{16848}" in manuscript
assert r"\approx0.958607374198" in manuscript

var1 = Fraction(12083, 26624)
var2 = Fraction(20, 39)
cov = Fraction(10, 39)
det = var1 * var2 - cov * cov
assert det == Fraction(130045, 778752)
assert Fraction(1, 1) / var1 == Fraction(26624, 12083)
assert Fraction(4, 1) / var2 == Fraction(39, 5)

# Standardized thresholds for X1>1 and X2>=2.
a = sqrt(float(1 / var1))
b = sqrt(float(4 / var2))
assert a < 1.5
assert b > 2.7

phi = lambda x: exp(-x*x/2) / sqrt(2*pi)
mills_lower = phi(a) * a / (a*a + 1)
mills_upper = phi(b) / b
L = mills_lower - mills_upper

# Check the classical Mills inequalities against the exact normal tails.
tail = lambda x: 0.5 * erfc(x / sqrt(2))
assert mills_lower <= tail(a) + 2e-15
assert mills_upper >= tail(b) - 2e-15
assert L > 0.0585 and L < 0.0586

# A deliberately coarse, fully elementary positivity certificate:
# a<3/2, b>27/10; e^(9/8)<4, sqrt(2pi)<3,
# e^(729/200)>8, sqrt(2pi)>12/5.
assert exp(9/8) < 4
assert sqrt(2*pi) < 3
assert exp(729/200) > 8
assert sqrt(2*pi) > 12/5
assert Fraction(1, 26) - Fraction(25, 1296) == Fraction(323, 16848)
assert Fraction(323, 16848) > 0

# For n=1, E sqrt(1+|grad G|^2) <= sqrt(2) by Jensen.
upper = 1 - L / sqrt(2)
assert 0.9585 < upper < 0.9588
print(f"Sigma determinant: {det}")
print(f"a={a:.12f}, b={b:.12f}")
print(f"L={L:.12f}")
print(f"limsup E[Q_lambda] <= {upper:.12f}")
print("PASS: exact covariance arithmetic, Mills bounds, positivity certificate, and visibility constant")

# Squared-exponential non-finite-range example, C(t)=exp(-t^2/2).
generalization = Path("problems/gaussian-visibility-gradient-law/im-results/ergodic-robust-blocker-generalization-agent5.md").read_text()
assert "Visibility functional and measurability" in generalization
assert "Exact Gaussian increment nondegeneracy criterion" in generalization
assert r"\\pi\\mathbb Z" in generalization
assert "Explicit non-finite-range example: squared-exponential covariance" in generalization
v1 = 2 * (1 - exp(-0.5))
v2 = 2 * (1 - exp(-2.0))
a2 = 1 / sqrt(v1)
b2 = 2 / sqrt(v2)
assert 1 < a2 < 1.2 and b2 > 1.5
phi2 = lambda x: exp(-x*x/2) / sqrt(2*pi)
L0 = (30/61) * phi2(1.2) - (2/3) * phi2(1.5)
assert L0 > 0.0091 and L0 < 0.0092
assert exp(0.5) > 13/8 and exp(0.5) < 2 and exp(2.0) < 9
assert 8 * 72 < 47 * 13
assert exp(81/200) > 281/200 and 45 * 281 > 61 * 200
upper2 = 1 - L0 / sqrt(2)
assert 0.9934 < upper2 < 0.9937
print(f"Squared-exponential L0={L0:.12f}")
print(f"Squared-exponential limsup E[Q_lambda] <= {upper2:.12f}")
