#!/usr/bin/env python3
"""Exact finite obligations for Agent62's sharp finite Jack companion.

Standard library only. This checks an explicit negative Schur coefficient,
five-point interpolation, the rational weighted SOS identity, and its equality
witness. It does not claim to verify the analytic Jack torus or matrix-limit
arguments.
"""

from fractions import Fraction as F
from math import factorial
import json


def qadd(x, y):
    return (x[0] + y[0], x[1] + y[1])


def qneg(x):
    return (-x[0], -x[1])


def qmul(x, y):
    # Exact Q(sqrt(2)).
    return (x[0] * y[0] + 2 * x[1] * y[1],
            x[0] * y[1] + x[1] * y[0])


def scalar_series(n):
    # c=1, t=(17/2) log 2, after removing the positive factor e^(-t)/2.
    # e^(-t) = sqrt(2)/512.
    return (F(1, factorial(n)), F(2) ** (n - 9) / factorial(n))


schur = qadd(qmul(scalar_series(9), scalar_series(8)),
             qneg(qmul(scalar_series(10), scalar_series(7))))
denominator = 10 * factorial(9) * factorial(8)
assert schur == (F(4, denominator), F(-3, denominator))
assert schur[0] > 0 and schur[1] < 0
assert schur[0] ** 2 < 2 * schur[1] ** 2  # 4-3sqrt(2)<0.


# Sparse exact polynomials in a,b,e, represented by exponent triples.
ZERO = {}
ONE = {(0, 0, 0): F(1)}


def clean(p):
    return {m: c for m, c in p.items() if c}


def add(*polys):
    out = {}
    for p in polys:
        for m, c in p.items():
            out[m] = out.get(m, F(0)) + c
    return clean(out)


def scale(c, p):
    return clean({m: F(c) * v for m, v in p.items()})


def mul(p, q):
    out = {}
    for m, c in p.items():
        for n, d in q.items():
            k = tuple(x + y for x, y in zip(m, n))
            out[k] = out.get(k, F(0)) + c * d
    return clean(out)


def square(p):
    return mul(p, p)


def lincomb(weights, polys):
    return add(*(scale(w, p) for w, p in zip(weights, polys)))


a = {(1, 0, 0): F(1)}
b = {(0, 1, 0): F(1)}
e = {(0, 0, 1): F(1)}
u = add(a, scale(-1, e))
v = scale(2, b)
slopes = (-2, -1, 0, 1, 2)
quadratic_forms = [scale(F(1, 1 + z * z),
                         add(a, scale(2 * z, b), scale(z * z, e)))
                   for z in slopes]
residuals = [mul(q, add(q, scale(-1, ONE))) for q in quadratic_forms]
alpha = [F(25, 12), F(-10, 3), F(5, 2), F(-10, 3), F(25, 12)]
beta = [F(25, 6), F(-10, 3), F(0), F(10, 3), F(-25, 6)]
C = F(2675, 72)
D = F(1025, 18)

# The interpolation weights extract gamma_0+gamma_4-gamma_2 and gamma_1-gamma_3
# from p(z)=(1+z^2)^2 r_z. Check each coefficient of an arbitrary quartic.
for j in range(5):
    got_a = sum(alpha[i] * F(z ** j, (1 + z * z) ** 2)
                for i, z in enumerate(slopes))
    got_b = sum(beta[i] * F(z ** j, (1 + z * z) ** 2)
                for i, z in enumerate(slopes))
    assert got_a == {0: 1, 2: -1, 4: 1}.get(j, 0)
    assert got_b == {1: 1, 3: -1}.get(j, 0)

assert sum(x * x for x in alpha) == C
assert sum(x * x for x in beta) == D
assert sum(x * y for x, y in zip(alpha, beta)) == 0
assert D / 2 == F(1025, 36) < C
assert C / D - F(1, 2) == F(25, 164)

A = lincomb(alpha, residuals)
B = lincomb(beta, residuals)
assert A == add(square(u), scale(-1, square(v)))
assert B == scale(2, mul(u, v))
assert add(square(A), scale(F(1, 2), square(B)),
           scale(-1, square(square(u))),
           scale(-1, square(square(v)))) == ZERO

perp = [add(residuals[i], scale(-alpha[i] / C, A), scale(-beta[i] / D, B))
        for i in range(5)]
separator = add(scale(C, add(*(square(r) for r in residuals))),
                scale(-1, square(square(u))))
sos = add(scale(C, add(*(square(r) for r in perp))),
          scale(F(25, 164), square(B)), square(square(v)))
assert separator == sos
assert max(sum(m) for m in separator) == 4
assert C > 0 and F(25, 164) > 0

# Explicit rational Gram decomposition and eigenvectors.
gram = [[(C if i == j else F(0)) - alpha[i] * alpha[j]
         - beta[i] * beta[j] / 2 for j in range(5)] for i in range(5)]
for i in range(5):
    assert sum(gram[i][j] * alpha[j] for j in range(5)) == 0
    assert sum(gram[i][j] * beta[j] for j in range(5)) == (C - D / 2) * beta[i]

# Exact equality witness, normalized by u^2 to avoid numerical radicals.
# Set u=1070/sqrt(450481), m=(1-199/sqrt(450481))/2, b=0.
v1, v0 = F(-199, 1070), F(-48, 535)
assert v1 * v1 - 4 * v0 == F(450481, 1070 ** 2) > 0
for i, z in enumerate(slopes):
    tau = F(1 - z * z, 2 * (1 + z * z))
    assert tau * tau + v1 * tau + v0 == alpha[i] / C
assert 1070 - 199 == 871 and -1070 - 199 == -1269
assert 1269 ** 2 < 4 * 450481  # e > -1/2, so c>=1/2 gives a PSD witness.

# The putative Bernoulli diagonal product law assigns the separating term 1/2.
assert sum(F((x - y) ** 4, 4) for x in (0, 1) for y in (0, 1)) == F(1, 2)
assert all(x * x * (x - 1) ** 2 == 0 for x in (0, 1))

print(json.dumps({
    "status": "PASS",
    "arithmetic": "stdlib Fraction; Q(sqrt(2)); sparse exact polynomials",
    "schur": {"shift": 1, "shape": [9, 8], "degree": 17,
              "rescaled_coefficient": "(4-3*sqrt(2))/(10*9!*8!)", "negative": True},
    "interpolation": "all ten quartic coefficient identities pass",
    "sos_constant": str(C),
    "beta_norm_squared": str(D),
    "perpendicular_square_weight": "25/164",
    "polynomial_sos_identity": True,
    "exact_equality_witness": True,
    "bernoulli_separation_expectation": "-1/2",
    "scope": "finite arithmetic obligations only; analytic theorems use manuscript proofs"
}, indent=2))
