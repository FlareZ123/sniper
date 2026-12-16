#!/usr/bin/env python3
"""Reproduce the finite-field check for the p-adic single-cluster example.

The proof is the degree argument in prime-defect-cyclotomic-agent62.md.
This script is an independent sanity check for r=1, not a proof of the
all-r theorem.
"""

P = 3
r = 1
s = 5


def trim(a):
    while a and a[-1] % P == 0:
        a.pop()
    return a


def add(a, b):
    c = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        c[i] += x
    for i, x in enumerate(b):
        c[i] += x
    return trim([x % P for x in c])


def neg(a):
    return trim([(-x) % P for x in a])


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    if not a or not b:
        return []
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] = (c[i + j] + x * y) % P
    return trim(c)


def power(a, n):
    out = [1]
    while n:
        if n & 1:
            out = mul(out, a)
        a = mul(a, a)
        n >>= 1
    return out


def derivative(a):
    return trim([(i * a[i]) % P for i in range(1, len(a))])


def divmod_poly(a, b):
    a = a[:]
    b = trim(b[:])
    if not b:
        raise ZeroDivisionError
    inv = pow(b[-1], -1, P)
    q = [0] * max(0, len(a) - len(b) + 1)
    while len(a) >= len(b) and a:
        d = len(a) - len(b)
        c = a[-1] * inv % P
        q[d] = c
        for i, x in enumerate(b):
            a[d + i] = (a[d + i] - c * x) % P
        trim(a)
    return trim(q), a


def gcd_poly(a, b):
    a, b = trim(a[:]), trim(b[:])
    while b:
        _, rem = divmod_poly(a, b)
        a, b = b, rem
    if not a:
        return []
    inv = pow(a[-1], -1, P)
    return trim([(x * inv) % P for x in a])


def monomial(exp, coeff=1):
    a = [0] * (exp + 1)
    a[exp] = coeff % P
    return trim(a)


def eval_poly(a, x):
    value = 0
    for coeff in reversed(a):
        value = (value * x + coeff) % P
    return value


# H(X)=(X^(30r)+X^(25r)-1)(X^(150r)+X^(15r)-1)^3.
f0 = add(add(monomial(30 * r), monomial(25 * r)), [P - 1])
f1 = add(add(monomial(150 * r), monomial(15 * r)), [P - 1])
h = mul(f0, power(f1, 3))

# L_5(X)=1-X^5+(X-1)^5.
x_minus_one = [P - 1, 1]
ell = sub(add([1], power(x_minus_one, 5)), monomial(5))
n = sub(h, ell)
g = gcd_poly(n, derivative(n))

# Reduced core H0=f0 and W=H0' L_5-H0 L_5'.
w = sub(mul(derivative(f0), ell), mul(f0, derivative(ell)))

assert len(n) - 1 == 480 * r
assert len(w) - 1 <= 30 * r + 4
assert eval_poly(w, 1) == s % P
assert len(g) - 1 == 0  # stronger than the simple-root lemma requires

# The rational root-allocation degrees are 4*b2+3*b6.
allocations = sorted({4 * b2 + 3 * b6 for b2 in range(2) for b6 in range(3)})
assert allocations == [0, 3, 4, 6, 7, 10]
proper_degrees_surviving_the_old_pole_test = [
    k for k in allocations if k not in (0, 10) and (5 * k) % 10 == 0
]
assert proper_degrees_surviving_the_old_pole_test == [4, 6]

# The exact family arithmetic and the all-r degree bound.
assert 750 * 165 == 2250 * 55
for scale in range(1, 1000):
    total_degree = 480 * scale
    reduced_core_degree = 30 * scale
    assert total_degree > 2 * (reduced_core_degree + s - 1)
    assert (total_degree - s) % 5 == 0

print({
    "modulus": P,
    "scale": r,
    "deg_N_mod_p": len(n) - 1,
    "deg_gcd_N_Nprime_mod_p": len(g) - 1,
    "deg_W_mod_p": len(w) - 1,
    "W_at_1": eval_poly(w, 1),
    "old_root_allocation_degrees": allocations,
    "proper_degrees_left_by_old_pole_test": proper_degrees_surviving_the_old_pole_test,
    "all_scale_checks": 999,
    "status": "PASS",
})
