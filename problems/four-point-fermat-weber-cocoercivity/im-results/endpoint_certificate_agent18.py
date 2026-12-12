"""Exact polynomial certificates for the signed-matching endpoint theorem.

Python 3 standard library only.  Coefficients are unbounded exact integers.
No sampling, tolerances, CAS dependency, or numerical optimization.
"""
from collections import defaultdict

ZERO_EXP = (0, 0, 0, 0)


class Poly(dict):
    """Sparse polynomial in four indeterminates, exponent tuple -> integer."""

    def __add__(self, other):
        if isinstance(other, int):
            other = Poly({ZERO_EXP: other})
        out = Poly(self)
        for exp, coeff in other.items():
            out[exp] = out.get(exp, 0) + coeff
        return Poly({m: c for m, c in out.items() if c})

    __radd__ = __add__

    def __neg__(self):
        return Poly({m: -c for m, c in self.items()})

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return -self + other

    def __mul__(self, other):
        if isinstance(other, int):
            return Poly({m: c * other for m, c in self.items() if c * other})
        out = defaultdict(int)
        for m, c in self.items():
            for n, d in other.items():
                out[tuple(i + j for i, j in zip(m, n))] += c * d
        return Poly({m: c for m, c in out.items() if c})

    __rmul__ = __mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        out = Poly({ZERO_EXP: 1})
        for _ in range(n):
            out = out * self
        return out


def basis():
    return [Poly({tuple(int(i == j) for i in range(4)): 1}) for j in range(4)]


def matching_polynomial(a, b, c, d):
    S = a*a + b*b + c*c + d*d
    product = a*b*c*d
    Cs = S*(a*d + b*c) - 8*product
    Cp = S*(a*b + c*d) - 8*product
    return (a*a + a*b)*(c*c + a*b)*Cs**2 - (a*b)**2*Cp**2


def verify(name, polynomial, expected_count, degree, minimum=None):
    assert len(polynomial) == expected_count, (name, len(polynomial))
    assert all(sum(m) == degree for m in polynomial), name
    assert all(isinstance(c, int) and c > 0 for c in polynomial.values()), name
    if minimum is not None:
        assert min(polynomial.values()) == minimum, name
    print(name, "degree", degree, "positive terms", len(polynomial),
          "minimum", min(polynomial.values()), "PASS")


def main():
    # Sorted lengths: a <= e2 <= e3 <= d; left gap >= right gap.
    a, x, y, z = basis()
    e2, e3, d = a+x+z, a+x+z+y, a+x+y+2*z
    verify("separated/left-gap", matching_polynomial(a, e2, e3, d), 331, 12)
    verify("interleaved/left-gap", matching_polynomial(a, e3, e2, d), 324, 12)

    # Right gap >= left gap.  Multiply lengths by L.  Then
    # a'=2*x+y+z+slack, e2'=a'+L*x, e3'=a'+L*(x+y),
    # d'=a'+L*(2*x+y+z).  The constraint d <= (L+1)*a is exact.
    for interleaved, L, power, count, degree, minimum in [
        (False, 13, 3, 793, 15, 1370928),
        (True, 10, 1, 540, 13, 480000),
    ]:
        x, y, z, slack = basis()
        a = 2*x+y+z+slack
        e2, e3, d = a+L*x, a+L*(x+y), a+L*(2*x+y+z)
        b, c = (e3, e2) if interleaved else (e2, e3)
        verify("interleaved/ratio11" if interleaved else "separated/ratio14",
               a**power * matching_polynomial(a, b, c, d), count, degree, minimum)


if __name__ == "__main__":
    main()
