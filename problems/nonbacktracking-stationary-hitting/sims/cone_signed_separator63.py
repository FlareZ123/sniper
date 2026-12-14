#!/usr/bin/env python3
"""Exact scalar and polynomial replay for Agent 63's cone separator theorem.

Standard library only.  The graph/Schur implication is proved in the companion
manuscript; this program verifies its infinite-family scalar substitution,
strict positive polynomial, integer variance identity and triangular-wave
Rayleigh formula.  It does not enumerate graphs or certify analytic inputs.
"""

from fractions import Fraction as Q
from math import comb


def trim(p):
    p = tuple(p)
    while len(p) > 1 and p[-1] == 0:
        p = p[:-1]
    return p


def add(p, q):
    return trim(tuple((p[i] if i < len(p) else 0)
                      + (q[i] if i < len(q) else 0)
                      for i in range(max(len(p), len(q)))))


def scale(p, a):
    return trim(tuple(a * x for x in p))


def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return trim(r)


def shift(p, a):
    return trim(tuple(sum(p[i] * comb(i, j) * a ** (i - j)
                          for i in range(j, len(p)))
                      for j in range(len(p))))


class RF:
    """An exact rational function, with no numerical or symbolic-library calls."""
    def __init__(self, n, d=(1,)):
        self.n = trim((n,) if isinstance(n, int) else n)
        self.d = trim((d,) if isinstance(d, int) else d)
        assert self.d != (0,)

    @staticmethod
    def coerce(x):
        return x if isinstance(x, RF) else RF(x)

    def __add__(self, other):
        other = self.coerce(other)
        return RF(add(mul(self.n, other.d), mul(other.n, self.d)),
                  mul(self.d, other.d))

    __radd__ = __add__

    def __neg__(self):
        return RF(scale(self.n, -1), self.d)

    def __sub__(self, other):
        return self + (-self.coerce(other))

    def __rsub__(self, other):
        return self.coerce(other) - self

    def __mul__(self, other):
        other = self.coerce(other)
        return RF(mul(self.n, other.n), mul(self.d, other.d))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = self.coerce(other)
        assert other.n != (0,)
        return RF(mul(self.n, other.d), mul(self.d, other.n))

    def __rtruediv__(self, other):
        return self.coerce(other) / self

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        out = RF(1)
        for _ in range(n):
            out *= self
        return out

    def same(self, other):
        other = self.coerce(other)
        return mul(self.n, other.d) == mul(other.n, self.d)


def exact_family_identity():
    z = RF((0, 1))
    X = 4 * z + 4
    Y = X
    a = 2 * z - 1
    b = a
    d = 6 * z
    e = 3 * z
    t = 1 / (X + Y)
    w, v, h = 1 / d, 1 / e, RF(1, 2)
    eta = 1 / (h * d + (1 - h) * e)
    Gi = 1 / (1 - t - w)
    ci = 1 / (1 - 2 * w)
    c = 1 / (1 - w - v)
    L = Gi + X * ci + a * c
    D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
    U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
    row_sum = (1 - t - w) * (h + (1 - h) * w / (1 - t))
    A = row_sum - X * U
    delta = D - U
    ds = 1 / L - A
    s0 = delta - A - 3 * ci / L ** 2

    assert (X * a).same(Y * b)
    assert ((X - 4) * z).same((a + 1) * (b + 1))
    assert (a * c).same(2 * z)
    B = 216 * z ** 3 + 309 * z ** 2 + 73 * z - 32
    Af = 24 * z ** 2 + 17 * z - 4
    assert L.same(2 * z * B / (Af * (3 * z - 1)))

    coeff = (421888, 347168, -15014676, -24299489, 102679922,
             366144411, 459454428, 263399040, 58040064)
    denom = 144 * z ** 2 * (z + 1) * (8 * z + 7) * (9 * z + 2) * B ** 2
    assert (7 * ds - s0).same(4 * RF(coeff) / denom)
    shifted = shift(coeff, 1)
    expected = (1211172756, 7203701452, 18237928551, 25706162853,
                22106989277, 11904494403, 3928369500, 727719552,
                58040064)
    assert shifted == expected
    assert all(x > 0 for x in shifted)
    assert all(x > 0 for x in shift((-32, 73, 309, 216), 1))
    s1 = s0 - (1 - 2 / X) * ds
    stronger = (778240, 1463872, -26969880, -74264162, 140959135,
                876101616, 1569635739, 1396213956, 631006848, 115893504)
    stronger_denom = 72 * z ** 2 * (z + 1) ** 2 * (8 * z + 7) * (9 * z + 2) * B ** 2
    assert (6 * ds - s1).same(RF(stronger) / stronger_denom)
    assert shift(stronger, 1) == (
        4630818868, 29951484692, 84062395653, 134582229602,
        135706552624, 89553374118, 38746379511, 10616434884,
        1674048384, 115893504)
    assert all(x > 0 for x in shift(stronger, 1))
    print("PASS: exact all-z half-density profile gap dstar/s1 > 1/6")


def two_fifths_profile():
    z = RF((0, 1))
    X = 50 * z + 4
    a = 20 * z - 1
    d, e = 70 * z, 28 * z
    t, w, v, h = 1 / (2 * X), 1 / d, 1 / e, RF(1, 2)
    eta = 1 / (h * d + (1 - h) * e)
    Gi, ci, c = 1 / (1 - t - w), 1 / (1 - 2 * w), 1 / (1 - w - v)
    L = Gi + X * ci + a * c
    D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
    U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
    row_sum = (1 - t - w) * (h + (1 - h) * w / (1 - t))
    A = row_sum - X * U
    ds = 1 / L - A
    s0 = D - U - A - 3 * ci / L ** 2
    s1 = s0 - (1 - 2 / X) * ds
    assert ((X - 4) * (8 * z)).same((a + 1) ** 2)

    B = 857500 * z ** 3 + 102025 * z ** 2 + 1990 * z - 76
    N = (10211968, 224136672, -46758416560, -1635100863100,
         30670336405500, 2574324353916875, 57435242605781250,
         632070130901562500, 3532156493906250000, 8029544250000000000)
    denom = 4900 * z ** 2 * (25 * z + 2) ** 2 * (49 * z + 1) * (100 * z + 7) * B ** 2
    assert (14 * ds - 3 * s1).same(RF(N) / denom)
    expected = (
        12253809430478985105, 105305241877715545627,
        402124898530891127140, 895579504382204240150,
        1281970415586184896125, 1223143997687671416875,
        777864024988291718750, 317952915082151562500,
        75798054743906250000, 8029544250000000000)
    assert shift(N, 1) == expected
    assert all(x > 0 for x in expected)
    assert all(x > 0 for x in shift((-76, 1990, 102025, 857500), 1))
    print("PASS: exact all-z two-fifths profile gap dstar/s1 > 3/14")
    print("Two-fifths numerator N(1+t) coefficients:", expected)


def finite_cover_constant():
    # Universal-cover radial coordinates u_j=j(n-j). The graph argument and
    # all-n sum identities are in the manuscript; these are exact diagnostics.
    for n in range(3, 53):
        u = [j * (n - j) for j in range(1, n)]
        norm2 = sum(x * x for x in u)
        adjacent = sum(x * y for x, y in zip(u, u[1:]))
        assert norm2 == Q(n * (n ** 4 - 1), 30)
        assert 2 * (norm2 - adjacent) == Q(n * (n * n - 1), 3)
        assert Q(adjacent, norm2) == 1 - Q(5, n * n + 1)
    n = 20
    norm2, adjacent = 106666, 105336
    assert Q(2 * adjacent, norm2) == Q(792, 401)
    assert Q(140, 99) ** 2 < 2
    assert Q(792, 401) * Q(140, 99) == Q(1120, 401)
    M = 3 * 2 ** 19 - 2
    assert M == 1572862
    cutoff = Q(1203 * M, 41)
    assert cutoff == Q(1892152986, 41)
    first_z = 923002
    assert 50 * first_z + 4 > cutoff
    assert 50 * (first_z - 1) + 4 <= cutoff
    assert Q(83, 401) / (1 - Q(M, 50 * first_z + 4)) < Q(3, 14)
    print("PASS: exact radius-19 cover constants and all-z cutoff z >= 923002")


def variance_and_wave():
    # Polynomial identity used in the all-integer variance proof:
    # (k-u)(k-u-1) = (k-mu)^2 - theta(1-theta)
    #                    + (2theta-1)(k-mu), mu=u+theta.
    # The final linear term vanishes after summation because mu is the mean.
    for u in range(-3, 5):
        for den in range(1, 10):
            for num in range(den):
                theta = Q(num, den)
                mu = u + theta
                for k in range(-4, 10):
                    lhs = (k - u) * (k - u - 1)
                    rhs = (k - mu) ** 2 - theta * (1 - theta) + (2 * theta - 1) * (k - mu)
                    assert lhs == rhs
                    assert lhs >= 0

    # Independent finite evaluation checks the indexing convention; the
    # all-l proof is the elementary sum of squares in the manuscript.
    for ell in range(2, 102):
        wave = [Q(min(j, 2 * ell - j)) - Q(ell, 2)
                for j in range(2 * ell)]
        assert sum(wave) == 0
        norm2 = sum(x * x for x in wave)
        energy = sum((wave[(j + 1) % (2 * ell)] - wave[j]) ** 2
                     for j in range(2 * ell))
        assert norm2 == Q(ell * (ell * ell + 2), 6)
        assert energy == 2 * ell
        assert energy / norm2 == Q(12, ell * ell + 2)
        if ell >= 10:
            assert energy / norm2 < Q(1, 7)
        if ell >= 9:
            assert energy / norm2 < Q(1, 6)
    print("PASS: variance identity diagnostics and 100 exact triangular waves")


if __name__ == "__main__":
    exact_family_identity()
    two_fifths_profile()
    finite_cover_constant()
    variance_and_wave()
