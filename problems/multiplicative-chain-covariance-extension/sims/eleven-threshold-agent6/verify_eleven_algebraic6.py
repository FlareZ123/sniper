#!/usr/bin/env python3
"""Exact elimination, root isolation, and algebraic degree for the 11-index threshold.

Python standard library only.  The companion eleven-algebraic-agent6.md gives
the identification with the previously proved covariance transition.  This
file checks the elimination identity, excludes its other factors on the
isolating interval, counts roots by Sturm's theorem, and proves irreducibility
by reduction modulo 13.  No floating point arithmetic is used.
"""
from fractions import Fraction as F
from math import gcd, isqrt, lcm

P_COEFFICIENTS = (
    -81, 2673, -40419, 371061, -2309985, 10316295, -34101597,
    84870747, -160217406, 229406904, -247428024, 198192612,
    -115234036, 46981420, -12756520, 2130688, -191232, 6912,
)
T_COEFFICIENTS = (
    6, -95, 636, -2338, 5125, -6803, 5306, -2251, 457, -39, 1,
)
LOW = F(4980344813, 10**10)**2
HIGH = F(4980344814, 10**10)**2


def trim(a):
    a = list(a)
    while len(a) > 1 and not a[-1]:
        a.pop()
    return a


class Poly:
    """Small exact Z[x] implementation, coefficients in ascending order."""
    def __init__(self, a):
        if isinstance(a, Poly):
            self.c = a.c
        elif isinstance(a, int):
            self.c = (a,)
        else:
            self.c = tuple(trim(a))

    def __bool__(self):
        return self.c != (0,)

    def __eq__(self, other):
        return self.c == Poly(other).c

    def __neg__(self):
        return Poly([-x for x in self.c])

    def __add__(self, other):
        b = Poly(other).c
        c = [0]*max(len(self.c), len(b))
        for i, x in enumerate(self.c):
            c[i] += x
        for i, x in enumerate(b):
            c[i] += x
        return Poly(c)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) + (-self)

    def __mul__(self, other):
        b = Poly(other).c
        c = [0]*(len(self.c)+len(b)-1)
        for i, x in enumerate(self.c):
            for j, y in enumerate(b):
                c[i+j] += x*y
        return Poly(c)

    __rmul__ = __mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        result, z = Poly(1), self
        while n:
            if n & 1:
                result *= z
            z *= z
            n //= 2
        return result

    def exact_divide(self, other):
        b = Poly(other).c
        assert b != (0,)
        a = list(self.c)
        out = [0]*max(1, len(a)-len(b)+1)
        while a != [0] and len(a) >= len(b):
            k = len(a)-len(b)
            q, r = divmod(a[-1], b[-1])
            assert r == 0
            out[k] = q
            for j, z in enumerate(b):
                a[k+j] -= q*z
            a = trim(a)
        assert a == [0]
        return Poly(out)

    def evaluate(self, x):
        out = 0
        for c in reversed(self.c):
            out = out*x + c
        return out


def lambda_multiply(a, b):
    """Multiply polynomials in lambda whose coefficients lie in Z[x]."""
    c = [Poly(0) for _ in range(len(a)+len(b)-1)]
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def bareiss_determinant(matrix):
    """Fraction-free determinant over Z[x], with exact divisions checked."""
    C = [list(row) for row in matrix]
    n = len(C)
    old = Poly(1)
    sign = 1
    for k in range(n-1):
        if not C[k][k]:
            row = next(i for i in range(k+1, n) if C[i][k])
            C[k], C[row] = C[row], C[k]
            sign = -sign
        pivot = C[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                C[i][j] = (pivot*C[i][j]-C[i][k]*C[k][j]).exact_divide(old)
        for i in range(k+1, n):
            C[i][k] = Poly(0)
        old = pivot
    return sign*C[-1][-1]


def verify_elimination():
    x = Poly((0, 1))
    d1, d2 = 1-2*x, 1-3*x+x*x
    D = d1*d2
    a = x*(1-x)*d2
    b = x*d1*d1
    alpha = [Poly(1), Poly(2), Poly(-3)]
    beta = [Poly(0), Poly(4), Poly(-3)]
    C = [2*D-a-2*b, b-a]
    C2 = lambda_multiply(C, C)
    J = [C2[i]-a*a*alpha[i]-b*b*beta[i] for i in range(3)]
    J2 = lambda_multiply(J, J)
    ab = lambda_multiply(alpha, beta)
    Q = [(J2[i]-4*a*a*b*b*ab[i]).exact_divide(16) for i in range(5)]
    assert Q[4] == x**8*(a*a+a*b+b*b)

    # Sylvester resultant of the quartic Q and its lambda derivative.
    leading = list(reversed(Q))
    derivative = [4*Q[4], 3*Q[3], 2*Q[2], Q[1]]
    rows = []
    for shift in range(3):
        rows.append([Poly(0)]*shift + leading + [Poly(0)]*(2-shift))
    for shift in range(4):
        rows.append([Poly(0)]*shift + derivative + [Poly(0)]*(3-shift))
    resultant = bareiss_determinant(rows)
    discriminant = resultant.exact_divide(Q[4])

    P, T = Poly(P_COEFFICIENTS), Poly(T_COEFFICIENTS)
    expected = -x**18*(1-x)**7*d1**11*d2**8*T*T*P
    assert discriminant == expected

    # This identity will exclude T from the isolating interval.
    S_num = (a**3+5*a*a*b-4*a*a*D+5*a*b*b-9*a*b*D
             +3*a*D*D+b**3-4*b*b*D+3*b*D*D)
    assert S_num == x*(1-x)*T

    # Safe rational interval bounds on A=a/D and B=b/D.
    lo, hi = LOW, HIGH
    assert 0 < lo < hi < F(1, 4)
    d2lo, d2hi = 1-3*lo+lo*lo, 1-3*hi+hi*hi
    Amin = lo*(1-hi)/(1-2*lo)
    Amax = hi*(1-lo)/(1-2*hi)
    Bmin = lo*(1-2*hi)/d2lo
    Bmax = hi*(1-2*lo)/d2hi
    assert F(37, 100) < Amin <= Amax < F(38, 100)
    assert F(39, 100) < Bmin <= Bmax < F(40, 100)
    al, ah, bl, bh = F(37, 100), F(38, 100), F(39, 100), F(40, 100)
    S_lower = (al**3+5*al*al*bl+5*al*bl*bl+3*al+bl**3+3*bl
               -4*ah*ah-9*ah*bh-4*bh*bh)
    assert S_lower == F(44089, 125000) > 0
    return Q


def rational_remainder(a, b):
    a, b = [F(x) for x in a], [F(x) for x in b]
    while a != [0] and len(a) >= len(b):
        k, q = len(a)-len(b), a[-1]/b[-1]
        for j, z in enumerate(b):
            a[k+j] -= q*z
        a = trim(a)
    return a


def positive_primitive(a):
    """Multiply by a positive rational scalar; preserve every sign."""
    m = lcm(*(x.denominator for x in a))
    z = [int(x*m) for x in a]
    g = gcd(*z)
    assert g > 0
    return [x//g for x in z]


def sturm_sequence(a):
    out = [list(a), [i*a[i] for i in range(1, len(a))]]
    while len(out[-1]) > 1:
        r = rational_remainder(out[-2], out[-1])
        assert r != [0]
        out.append(positive_primitive([-x for x in r]))
    return out


def sign(a):
    return 1 if a > 0 else -1 if a < 0 else 0


def sign_variations(sequence, x):
    signs = [sign(Poly(p).evaluate(x)) for p in sequence]
    filtered = [s for s in signs if s]
    count = sum(a != b for a, b in zip(filtered, filtered[1:]))
    return signs, count


def mod_remainder(a, b, prime):
    a, b = trim([c % prime for c in a]), trim([c % prime for c in b])
    inv = pow(b[-1], -1, prime)
    while a != [0] and len(a) >= len(b):
        k, q = len(a)-len(b), a[-1]*inv % prime
        for j, z in enumerate(b):
            a[k+j] = (a[k+j]-q*z) % prime
        a = trim(a)
    return a


def mod_multiply(a, b, f, prime):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] = (out[i+j]+x*y) % prime
    return mod_remainder(out, f, prime)


def mod_power(a, n, f, prime):
    out = [1]
    while n:
        if n & 1:
            out = mod_multiply(out, a, f, prime)
        a = mod_multiply(a, a, f, prime)
        n //= 2
    return out


def mod_subtract(a, b, prime):
    c = [0]*max(len(a), len(b))
    for i, x in enumerate(a):
        c[i] += x
    for i, x in enumerate(b):
        c[i] -= x
    return trim([z % prime for z in c])


def verify_irreducible():
    prime = 13
    f = [c % prime for c in P_COEFFICIENTS]
    assert len(trim(f)) == 18 and gcd(*P_COEFFICIENTS) == 1
    X = [0, 1]
    z = X
    first = None
    for j in range(17):
        z = mod_power(z, prime, f, prime)
        if j == 0:
            first = z
    assert z == X                       # X^(13^17) = X mod f.
    a, b = f, mod_subtract(first, X, prime)
    while b != [0]:
        a, b = b, mod_remainder(a, b, prime)
    assert len(a) == 1                  # gcd(f, X^13-X) = 1.
    norm = F(-P_COEFFICIENTS[0], P_COEFFICIENTS[-1])
    assert norm == F(3, 256)
    assert isqrt(norm.numerator)**2 != norm.numerator
    return norm


def main():
    verify_elimination()
    print("PASS: exact quartic Sylvester discriminant factorization")
    print("PASS: every non-P factor is nonzero throughout the isolating interval")
    sequence = sturm_sequence(P_COEFFICIENTS)
    slo, vlo = sign_variations(sequence, LOW)
    shi, vhi = sign_variations(sequence, HIGH)
    assert slo[0] == -1 and shi[0] == 1 and vlo-vhi == 1
    print("Sturm degrees:", [len(p)-1 for p in sequence])
    print("LOW signs:", slo, "variations:", vlo)
    print("HIGH signs:", shi, "variations:", vhi)
    print("PASS: exactly one root in ((0.4980344813)^2, (0.4980344814)^2)")
    verify_irreducible()
    print("PASS: irreducible modulo 13 by the degree-17 Frobenius criterion")
    print("DEGREES: x=tau_star^2 has degree 17; tau_star has degree 34")
    print("All verification used exact integers or Fraction.")


if __name__ == "__main__":
    main()

