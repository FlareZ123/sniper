#!/usr/bin/env python3
"""Exact low-order checks for the two-term even-exponent cap."""
from fractions import Fraction as F

# Elements a + b*sqrt(7), with rational a,b.
def add(x, y):
    return (x[0] + y[0], x[1] + y[1])

def mul(x, y):
    return (x[0]*y[0] + 7*x[1]*y[1],
            x[0]*y[1] + x[1]*y[0])

def scale(c, x):
    return (c*x[0], c*x[1])

def poly(coeffs, x):
    out = (F(0), F(0))
    for c in reversed(coeffs):
        out = add(mul(out, x), (F(c), F(0)))
    return out

def derivative(coeffs):
    return [i*coeffs[i] for i in range(1, len(coeffs))]

# q_1(u) = 4u - 3; its only threshold is the negative endpoint -q_1(0)=3.
assert poly([-3, 4], (F(0), F(0))) == (F(-3), F(0))
assert -F(-3) == 3

# q_2(u) = 16u^2 - 20u + 5; its unique critical point is 5/8.
u2 = (F(5, 8), F(0))
q2 = [5, -20, 16]
assert poly(derivative(q2), u2) == (F(0), F(0))
assert poly(q2, u2) == (F(-5, 4), F(0))

# q_3(u) = 64u^3 - 112u^2 + 56u - 7.
# The critical points are (7 +/- sqrt(7))/12.
q3 = [-7, 56, -112, 64]
u3_minus = (F(7, 12), F(-1, 12))
u3_plus = (F(7, 12), F(1, 12))
assert poly(derivative(q3), u3_minus) == (F(0), F(0))
assert poly(derivative(q3), u3_plus) == (F(0), F(0))
assert poly(q3, u3_minus) == (F(7, 27), F(14, 27))
assert poly(q3, u3_plus) == (F(7, 27), F(-14, 27))
print("PASS: exact b_1=3, b_2=5/4, b_3=(14*sqrt(7)-7)/27")
