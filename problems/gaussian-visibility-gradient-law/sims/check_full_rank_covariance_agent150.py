"""Exact rational interval check for the three-point Gaussian covariance.

For r(t)=3 sin(t)/t, the covariance of (g(0),g(1),g(2)) is
[[3, 3 sin(1), 3 sin(2)/2],
 [3 sin(1), 3, 3 sin(1)],
 [3 sin(2)/2, 3 sin(1), 3]].
Alternating Taylor remainders enclose both sine values using Fractions.
"""
from fractions import Fraction as F
from math import factorial


def sin_interval(x, terms=12):
    x = F(x)
    partial = sum(((-1) ** k) * x ** (2 * k + 1) / factorial(2 * k + 1)
                  for k in range(terms))
    nxt = ((-1) ** terms) * x ** (2 * terms + 1) / factorial(2 * terms + 1)
    return min(partial, partial + nxt), max(partial, partial + nxt)


def sub(a, b): return a[0] - b[1], a[1] - b[0]
def mul(a, b):
    xs = (a[0] * b[0], a[0] * b[1], a[1] * b[0], a[1] * b[1])
    return min(xs), max(xs)
def scale(a, k): return mul(a, (F(k), F(k)))
def square(a):
    if a[0] <= 0 <= a[1]:
        return F(0), max(a[0] ** 2, a[1] ** 2)
    return min(a[0] ** 2, a[1] ** 2), max(a[0] ** 2, a[1] ** 2)


s1, s2 = sin_interval(1), sin_interval(2)
b = scale(s1, 3)
c = scale(s2, F(3, 2))
second_minor = sub((F(9), F(9)), square(b))
# det [[3,b,c],[b,3,b],[c,b,3]] = 27 - 6 b^2 + 2 b^2 c - 3 c^2.
determinant = sub(
    (F(27) - 6 * square(b)[1], F(27) - 6 * square(b)[0]),
    scale(square(c), 3),
)
determinant = (
    determinant[0] + scale(mul(square(b), c), 2)[0],
    determinant[1] + scale(mul(square(b), c), 2)[1],
)
assert second_minor[0] > 0, second_minor
assert determinant[0] > 0, determinant
print("PASS: exact rational intervals prove the covariance matrix is positive definite")
print("second leading principal minor lower bound:", float(second_minor[0]))
print("determinant lower bound:", float(determinant[0]))
