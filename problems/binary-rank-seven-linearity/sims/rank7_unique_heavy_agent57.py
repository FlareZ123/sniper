#!/usr/bin/env python3
"""Exact coefficient certificate for the binary rank-seven 41-point exclusion.

Polynomials over F_2 in 11 independent variables are sets of exponent tuples.
No sampling, external libraries, field-size cutoff, or numerical arithmetic.
The theorem's short determinant argument is in the accompanying manuscript.
"""
from itertools import product, permutations

N = 11
ZERO = frozenset()
ONE = frozenset({(0,) * N})


def var(i):
    return frozenset({tuple(int(i == j) for j in range(N))})


def add(*ps):
    r = ZERO
    for p in ps:
        r = r ^ p
    return r


def mul(*ps):
    r = ONE
    for p in ps:
        t = set()
        for u, v in product(r, p):
            w = tuple(a + b for a, b in zip(u, v))
            if w in t:
                t.remove(w)
            else:
                t.add(w)
        r = frozenset(t)
    return r


def power(p, e):
    r = ONE
    for _ in range(e):
        r = mul(r, p)
    return r


def scale(p, v):
    return tuple(mul(p, x) for x in v)


c0, c1, c2, d0, d1, d2, d3, a0, a1, a2, a3 = map(var, range(N))
v = [tuple(ONE if i == j else ZERO for i in range(4)) for j in range(4)]
v.append((d0, d1, d2, d3))


def square_vector(u):
    return tuple(add(*(mul(power(u[j], 2), v[j+1][i])
                       for j in range(4))) for i in range(4))


v.append(square_vector(v[4]))
a = (a0, a1, a2, a3)
a2v = square_vector(a)
a4v = square_vector(a2v)
# Rows of the quotient by v_0, with Z=X^2. The constant row a is arbitrary.
rows = [
    [(0, a), (1, scale(c1, v[1])), (2, scale(c2, v[2])), (4, v[3])],
    [(0, a2v), (1, scale(power(c0, 2), v[1])),
     (2, scale(power(c1, 2), v[2])), (4, scale(power(c2, 2), v[3])), (8, v[4])],
    [(0, a4v), (2, scale(power(c0, 4), v[2])),
     (4, scale(power(c1, 4), v[3])), (8, scale(power(c2, 4), v[4])), (16, v[5])],
]


def det(u, v, w):
    return add(*(mul(u[i], v[j], w[k]) for i, j, k in permutations((1, 2, 3))))


coeff = {}
for (i, u), (j, vv), (k, w) in product(*rows):
    h = i + j + k
    coeff[h] = add(coeff.get(h, ZERO), det(u, vv, w))

P = power
M = mul
S = add
expected = {
    7: S(P(c0, 6), M(P(c0, 4), c1, P(c2, 2)),
         M(P(c0, 2), P(c1, 4), c2), P(c1, 7)),
    11: M(d3, S(M(P(c0, 4), c1), M(P(c0, 2), P(c2, 5)), M(P(c1, 3), P(c2, 4)))),
    13: M(d2, S(M(P(c0, 2), P(c2, 4)), P(c1, 5), M(c1, P(c2, 6)))),
    19: M(S(M(P(c0, 2), c2), P(c1, 3)), S(P(d2, 2), P(d3, 3))),
    21: M(S(P(c0, 2), M(c1, P(c2, 2))), S(P(d1, 2), M(d2, P(d3, 2)))),
    22: M(S(P(c1, 2), P(c2, 3)), S(P(d0, 2), M(d1, P(d3, 2)))),
    28: S(M(P(d0, 2), d2), P(d1, 3)),
}
for h, rhs in expected.items():
    assert coeff[h] == rhs, h
    assert all(not any(t[7:]) for t in rhs), h

# One-variable bit polynomials. Verify the rational simplifications by
# clearing powers of Q=z^2+z+1; verify the F32 root-space calculation mod q.
def pmul(a, b):
    r = 0
    while b:
        if b & 1:
            r ^= a
        a <<= 1
        b >>= 1
    return r


def ppow(a, e):
    r = 1
    for _ in range(e):
        r = pmul(r, a)
    return r


def pmod(a, b):
    while a and a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length()-b.bit_length())
    return a


z, Q, q = 2, 7, (1 << 5) | (1 << 2) | 1
assert Q ^ ppow(z, 3) == ppow(z ^ 1, 3)
assert Q ^ ppow(z, 2) == z ^ 1
assert pmul(ppow(z, 4), Q) ^ ppow(Q, 2) ^ ppow(z, 6) == q
assert ppow(Q, 2) ^ ppow(z, 5) ^ ppow(z, 4) == q
C = ppow(z, 3) ^ ppow(z, 2)
D = ppow(z, 4) ^ ppow(z, 3)
assert pmod(pmul(C, Q), q) == 1
assert pmod(pmul(C, z) ^ D, q) == 0
assert pmod(ppow(D, 2) ^ Q, q) == 0
assert pmod(ppow(D, 3), q) == z
assert pmod(ppow(C, 2) ^ z ^ D, q) == 0
assert pmod(ppow(ppow(C, 2) ^ 1, 2), q) == z
assert pmod(ppow(z, 32) ^ z, q) == 0
print('PASS: 7 universal determinant coefficients; 11 exact univariate identities')
