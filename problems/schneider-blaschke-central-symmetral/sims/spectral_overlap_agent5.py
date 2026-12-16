"""Exact polynomial identities for the global spectral-overlap theorem.

Uses a minimal rational multivariate-polynomial ring, not floating-point tests.
The geometric/global theorem is proved in the accompanying Markdown manuscript.
"""

from fractions import Fraction


class P:
    def __init__(self, value=0):
        if isinstance(value, P):
            self.d = dict(value.d)
        elif isinstance(value, dict):
            self.d = {k: Fraction(v) for k, v in value.items() if v}
        else:
            self.d = {(0,) * 6: Fraction(value)} if value else {}

    def __add__(self, other):
        out = dict(self.d)
        for k, v in P(other).d.items():
            out[k] = out.get(k, 0) + v
        return P(out)

    __radd__ = __add__

    def __neg__(self):
        return P({k: -v for k, v in self.d.items()})

    def __sub__(self, other):
        return self + -P(other)

    def __rsub__(self, other):
        return P(other) + -self

    def __mul__(self, other):
        out = {}
        for a, va in self.d.items():
            for b, vb in P(other).d.items():
                k = tuple(x + y for x, y in zip(a, b))
                out[k] = out.get(k, 0) + va * vb
        return P(out)

    __rmul__ = __mul__

    def __pow__(self, n):
        out = P(1)
        for _ in range(n):
            out = out * self
        return out

    def __eq__(self, other):
        return self.d == P(other).d


def var(i):
    key = [0] * 6
    key[i] = 1
    return P({tuple(key): 1})


def run():
    x, y, z, p, r, d = (var(i) for i in range(6))
    sigma2 = x * y + x * z + y * z
    assert r * (y + z) - y * z - (-sigma2) == (r + x) * (y + z)
    assert (2 * r * z - z**2) - (r * (y + z) - y * z) == (r - z) * (z - y)
    assert (2 * r * p - p**2) - (2 * r * z - z**2) == (p - z) * (2 * r - p - z)
    assert (-y * (y + z) - y * z) - (-sigma2) == (x - y) * (y + z)
    assert -y * (y + z) - y * z == z**2 - (y + z)**2
    assert (2 * r * p - p**2) - p**2 == 2 * p * (r - p)
    assert r**2 - (2 * r * p - p**2) == (r - p)**2
    assert (-2 * x * p * z - p * (d + p**2)
            == p * (-(x * p + x * z + p * z) - d)
            + p * (z - p) * (p - x))
    assert (2 * p * z * (d + p * z) - p * (d + p**2) * (p + z)
            == p * (z - p) * (d + p * (2 * z + p)))
    # Monotonicity comparison used after p>=t (the variable x stands for t).
    assert p * (d + p**2) - x * (d + x**2) == (p - x) * (d + p**2 + p * x + x**2)
    # Substitute d=2rt-t^2 in t(d+t^2)/2=rt^2 without fractions.
    assert x * ((2 * r * x - x**2) + x**2) == 2 * r * x**2
    print("PASS: eleven exact multivariate polynomial identities.")
    print("Geometric compact-gradient and spectral-overlap proof remains analytic.")


if __name__ == "__main__":
    run()
