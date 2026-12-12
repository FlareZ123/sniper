#!/usr/bin/env python3
"""Exact Q[p,t] verification of the q=5 hook quotient decomposition.

This is an exact computer-algebra check of the coefficient identity in
problems/skew-fkm-shift-bound/im-results/hook-five-edge-agent18.md.
It uses only fractions and sparse polynomial arithmetic; no sampling.
"""
from fractions import Fraction
from math import comb

# Univariate polynomials in p: dictionaries exponent -> Fraction.
def clean(a):
    return {k: v for k, v in a.items() if v}

def add(a, b):
    c = dict(a)
    for k, v in b.items():
        c[k] = c.get(k, Fraction(0)) + v
    return clean(c)

def neg(a):
    return {k: -v for k, v in a.items()}

def sub(a, b):
    return add(a, neg(b))

def mul(a, b):
    c = {}
    for i, x in a.items():
        for j, y in b.items():
            c[i + j] = c.get(i + j, Fraction(0)) + x * y
    return clean(c)

def scale(a, x):
    return clean({k: v * x for k, v in a.items()})

def div_linear(a, c):
    """Exact division by (p+c); assert that the remainder is zero."""
    if not a:
        return {}
    degree = max(a)
    work = dict(a)
    quotient = {}
    for k in range(degree, 0, -1):
        lead = work.get(k, Fraction(0))
        if lead:
            quotient[k - 1] = quotient.get(k - 1, Fraction(0)) + lead
            work[k] = work.get(k, Fraction(0)) - lead
            work[k - 1] = work.get(k - 1, Fraction(0)) - c * lead
    assert work.get(0, Fraction(0)) == 0, (a, c, work)
    return clean(quotient)

def const(n):
    return {0: Fraction(n)}

def var():
    return {1: Fraction(1)}

def prod_linear(cs):
    out = const(1)
    x = var()
    for c in cs:
        out = mul(out, add(x, const(c)))
    return out

# Bivariate polynomials in (p,t): dictionaries (p-degree,t-degree)->Fraction.
def badd(a, b):
    c = dict(a)
    for k, v in b.items():
        c[k] = c.get(k, Fraction(0)) + v
    return {k: v for k, v in c.items() if v}

def bneg(a):
    return {k: -v for k, v in a.items()}

def bsub(a, b):
    return badd(a, bneg(b))

def bmul(a, b):
    c = {}
    for (i, j), x in a.items():
        for (k, l), y in b.items():
            c[i + k, j + l] = c.get((i + k, j + l), Fraction(0)) + x * y
    return {k: v for k, v in c.items() if v}

def bscale(a, x):
    return {k: v * x for k, v in a.items() if v * x}

def from_p(a):
    return {(k, 0): v for k, v in a.items()}

def tplus(a):
    return {(0, 1): Fraction(1), (0, 0): Fraction(a)}

def bprod_tplus(shifts):
    out = {(0, 0): Fraction(1)}
    for a in shifts:
        out = bmul(out, tplus(a))
    return out

# C(p)=(p+1)...(p+6)/120 and t^(overline 5).
C = scale(prod_linear([1, 2, 3, 4, 5, 6]), Fraction(1, 120))
tr5 = bprod_tplus([0, 1, 2, 3, 4])
tcoeff = {}
for (pe, te), coeff in tr5.items():
    assert pe == 0
    tcoeff[te] = tcoeff.get(te, Fraction(0)) + coeff
d = {j: scale(C, coeff) for j, coeff in tcoeff.items()}

# Solve L_p(Q)=C(p)*t^(overline 5), where
# L_p(t^k)=(p+k+1)t^k + sum_{j<k}(-1)^(k-j)*binom(k+1,j)*t^j.
qcoeff = {}
for j in range(5, -1, -1):
    rhs = dict(d.get(j, {}))
    for k in range(j + 1, 6):
        factor = Fraction((-1) ** (k - j) * comb(k + 1, j))
        rhs = sub(rhs, scale(qcoeff[k], factor))
    qcoeff[j] = div_linear(rhs, j + 1)

Q = {}
for j, cp in qcoeff.items():
    for pe, coeff in cp.items():
        Q[pe, j] = Q.get((pe, j), Fraction(0)) + coeff
Q = {k: v for k, v in Q.items() if v}

M = scale(prod_linear([1, 2, 3, 4, 5]), Fraction(1, 120))
c2 = scale(mul(var(), add(var(), const(-1))), Fraction(1, 2))
c3 = scale(mul(mul(var(), add(var(), const(-1))), add(var(), const(-2))), Fraction(1, 6))
c4 = scale(mul(mul(mul(var(), add(var(), const(-1))), add(var(), const(-2))), add(var(), const(-3))), Fraction(1, 24))
a1 = scale(var(), Fraction(20))
a2 = scale(add(c2, const(1)), Fraction(30))
a3 = scale(sub(c3, const(32)), Fraction(20))
a4 = scale(add(c4, const(243)), Fraction(5))
alpha_sum = add(add(a1, a2), add(a3, a4))
beta = sub(sub(M, const(120)), alpha_sum)

B = bprod_tplus([0, 1, 2, 3, 4])
Cword = bprod_tplus([1, 1, 1, 1, 1])
words = [
    [0, 2, 2, 3, 4],
    [0, 1, 3, 3, 4],
    [0, 1, 2, 4, 4],
    [0, 1, 2, 3, 5],
]
RHS = badd(bmul(from_p(beta), B), bscale(Cword, Fraction(120)))
for a, shifts in zip([a1, a2, a3, a4], words):
    RHS = badd(RHS, bmul(from_p(a), bprod_tplus(shifts)))

assert Q == RHS, (Q, RHS, bsub(Q, RHS))
beta_closed = sub(
    scale(mul(prod_linear([1, 2, 3, 4]), add(var(), const(-20))), Fraction(1, 120)),
    const(720),
)
assert beta == beta_closed
count = add(add(add(add(beta, const(120)), a1), a2), add(a3, a4))
assert count == M
print("Exact symbolic identity in Z[p,t] verified.")
