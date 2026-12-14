"""Exact certificate accompanying Agent60's Jacobi exterior-modulus proof.

No numerical approximations or external packages. The bivariate identity is
checked coefficientwise. Concrete parameter samples replay the constructive
counterexample using the standard finite binomial formula for Jacobi polynomials.
The universal theorem is proved analytically in the companion manuscript.
"""

from fractions import Fraction as Q
from math import ceil


def add(a, b):
    c = dict(a)
    for monomial, value in b.items():
        c[monomial] = c.get(monomial, 0) + value
    return {m: v for m, v in c.items() if v}


def mul(a, b):
    c = {}
    for (i, j), x in a.items():
        for (u, v), y in b.items():
            m = (i + u, j + v)
            c[m] = c.get(m, 0) + x * y
    return {m: v for m, v in c.items() if v}


def product(*factors):
    result = {(0, 0): 1}
    for factor in factors:
        result = mul(result, factor)
    return result


def neg(a):
    return {m: -v for m, v in a.items()}


K = {(1, 0): 1}
S = {(0, 1): 1}
ONE = {(0, 0): 1}
TWO_K = {(1, 0): 2}
ks = add(K, S)
two_ks = add(TWO_K, S)
num = product(K, ks, add(two_ks, ONE), add(two_ks, {(0, 0): 2}))
den = product(add(K, ONE), add(ks, ONE), add(two_ks, neg(ONE)), two_ks)
expected = {(2, 0): 2, (1, 2): -2, (1, 1): 2,
            (1, 0): 2, (0, 3): -1, (0, 1): 1}
assert add(num, neg(den)) == expected
print("PASS: exact bivariate leading-coefficient identity")


def binom(x, n):
    answer = Q(1)
    for j in range(n):
        answer *= (x - j) / (j + 1)
    return answer


def jacobi(n, a, b, x):
    return sum(
        binom(n + a, j) * binom(n + b, n - j)
        * (x - 1) ** (n - j) * (x + 1) ** j
        for j in range(n + 1)
    ) / 2 ** n


for a, b in [(Q(-9, 10), Q(-9, 10)),
             (Q(-1, 2), Q(1, 2)),
             (Q(0), Q(0)),
             (Q(1, 2), Q(1, 2)),
             (Q(1), Q(3))]:
    s = a + b
    k = ceil(s * s) + 2
    R = (k * (k + s) * (2 * k + s + 1) * (2 * k + s + 2)
         / ((k + 1) * (k + s + 1) * (2 * k + s - 1) * (2 * k + s)))
    assert R > 1
    x = 4 * k * R / (R - 1)
    assert x > 1
    p0, p1, p2 = (jacobi(j, a, b, x) for j in (k - 1, k, k + 1))
    assert p0 > 0 and p1 > 0 and p2 > 0
    assert p0 * p2 > p1 * p1
    print(f"PASS: a={a}, b={b}, k={k}, x={x}")

assert jacobi(0, Q(0), Q(0), Q(2)) * jacobi(2, Q(0), Q(0), Q(2)) == Q(11, 2)
assert jacobi(1, Q(0), Q(0), Q(2)) ** 2 == 4
print("PASS: small Legendre illustration")
