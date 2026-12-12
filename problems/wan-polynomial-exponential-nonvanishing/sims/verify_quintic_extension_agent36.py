"""Exact scalar checks for the bounded-subfield extension theorem."""
from fractions import Fraction as F
from math import isqrt, gcd


def log_coeffs(c, count):
    g = [1 / c]
    for n in range(1, count):
        g.append(-sum(g[i] * g[n - 1 - i] for i in range(n)) / (n + c))
    return [g[j - 1] / j for j in range(1, count + 1)]


def prime_factors(n):
    n = abs(n)
    factors = set()
    t = 2
    while t <= isqrt(n):
        while n % t == 0:
            factors.add(t)
            n //= t
        t = 3 if t == 2 else t + 2
    if n > 1:
        factors.add(n)
    return factors


CASES = {2: (F(6, 5), F(3, 5)), 3: (F(4, 5), F(7, 5))}
EXPECTED = {
    2: [F(-5, 6), F(125, 176), F(-509375, 741312),
        F(320703125, 456648192), F(-11758203125, 15754362624)],
    3: [F(15, 28), F(-4625, 14112), F(2303125, 10075968),
        F(-118328515625, 707574776832), F(1877466015625, 14859070313472)],
}
for residue, (large, small) in CASES.items():
    diff = [u - v for u, v in zip(log_coeffs(large, 5), log_coeffs(small, 5))]
    assert diff == EXPECTED[residue]
    for J, cutoff in [(3, 41), (4, 49), (5, 59)]:
        bad = set().union(*(prime_factors(t.numerator) | prime_factors(t.denominator)
                            for t in diff[:J]))
        bad = {p for p in bad if p > cutoff and p % 5 == residue}
        assert bad == ({4806313} if residue == 3 and J == 5 else set())
    print(residue, diff)

# phi(n) <= 4 implies n <= 12: every prime divisor has ell-1 <= 4;
# only 2,3,5 occur and the possible exponent bounds are 3,1,1.
orders = []
for i in range(4):
    for j in range(2):
        for k in range(2):
            n = 2**i * 3**j * 5**k
            if sum(gcd(a, n) == 1 for a in range(1, n + 1)) <= 4:
                orders.append(n)
assert sorted(orders) == [1, 2, 3, 4, 5, 6, 8, 10, 12]
print('exact rational and order checks passed')
