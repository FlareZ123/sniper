#!/usr/bin/env python3
"""Exact field membership and degree of the three free endpoint covariances.

Requires the adjacent frozen verify_eleven_algebraic6.py.  Standard library
only.  The companion eleven-endpoint-field-agent6.md gives the interpretation
of the polynomial identities at the actual covariance endpoint.
"""
import verify_eleven_algebraic6 as base

PRIME = 13
MODULUS = [c % PRIME for c in base.P_COEFFICIENTS]
EXPECTED_L1 = [3, 9, 11, 7, 6, 0, 6, 2, 0, 3, 6, 10, 8, 0, 9, 0, 5]
EXPECTED_FREE = [
    [8, 6, 3, 7, 4, 4, 5, 3, 8, 8, 9, 4, 11, 6, 3, 0, 8],
    [3, 11, 2, 12, 7, 11, 4, 12, 7, 1, 6, 0, 4, 2, 12, 12, 11],
    [7, 12, 2, 8, 11, 11, 5, 4, 0, 2, 1, 3, 12, 1, 4, 12, 4],
]


def subtract_lambda(a, b):
    c = [base.Poly(0) for _ in range(max(len(a), len(b)))]
    for i, z in enumerate(a):
        c[i] += z
    for i, z in enumerate(b):
        c[i] -= z
    return base.trim(c)


class Field:
    """The field F_13[x]/P; its irreducibility is checked before use."""
    def __init__(self, value):
        if isinstance(value, Field):
            self.c = value.c
        else:
            c = [value] if isinstance(value, int) else list(value)
            self.c = base.mod_remainder(c, MODULUS, PRIME)

    def __add__(self, other):
        other = Field(other)
        return Field(base.mod_subtract(self.c, [-z for z in other.c], PRIME))

    __radd__ = __add__

    def __neg__(self):
        return Field([-z for z in self.c])

    def __sub__(self, other):
        return self + (-Field(other))

    def __rsub__(self, other):
        return Field(other) + (-self)

    def __mul__(self, other):
        return Field(base.mod_multiply(self.c, Field(other).c, MODULUS, PRIME))

    __rmul__ = __mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        return Field(base.mod_power(self.c, n, MODULUS, PRIME))

    def __truediv__(self, other):
        other = Field(other)
        assert other.c != [0], "A proposed denominator has zero reduction."
        inverse = other ** (PRIME**17-2)
        assert (other*inverse).c == [1]
        return self*inverse

    def __rtruediv__(self, other):
        return Field(other)/self


def evaluate(coefficients, at):
    out = Field(0)
    for c in reversed(coefficients):
        out = out*at + Field(c.c if isinstance(c, base.Poly) else c)
    return out


def main():
    base.verify_irreducible()
    Q = base.verify_elimination()
    q0, q1, q2, q3, q4 = Q
    derivative = [q1, 2*q2, 3*q3, 4*q4]
    R2 = 8*q4*q2-3*q3*q3
    R1 = 12*q4*q1-2*q3*q2
    R0 = 16*q4*q0-q3*q1
    R = [R0, R1, R2]
    first = subtract_lambda(
        [16*q4*z for z in Q],
        base.lambda_multiply([q3, 4*q4], derivative),
    )
    assert first == R

    L1 = 2*q2*R2*R2-4*q4*R0*R2-3*q3*R1*R2+4*q4*R1*R1
    L0 = q1*R2*R2-3*q3*R0*R2+4*q4*R1*R0
    second = subtract_lambda(
        [R2*R2*z for z in derivative],
        base.lambda_multiply([3*q3*R2-4*q4*R1, 4*q4*R2], R),
    )
    assert second == [L0, L1]
    residue_L1 = base.mod_remainder(L1.c, MODULUS, PRIME)
    assert residue_L1 == EXPECTED_L1 and residue_L1 != [0]
    print("PASS: both pseudo-remainder identities hold exactly in Z[x,p].")
    print("PASS: L1 is nonzero modulo P over Q, certified modulo 13.")

    x = Field([0, 1])
    p = -Field(L0.c)/Field(L1.c)
    assert evaluate(Q, p).c == [0] and evaluate(derivative, p).c == [0]
    A = x*(1-x)/(1-2*x)
    B = x*(1-2*x)/(1-3*x+x*x)
    alpha, beta = 1+2*p-3*p*p, 4*p-3*p*p
    C = 2-A-2*B-(A-B)*p
    r = (C*C+A*A*alpha-B*B*beta)/(2*A*C)
    s = (C*C-A*A*alpha+B*B*beta)/(2*B*C)
    assert (r*r-alpha).c == [0] and (s*s-beta).c == [0]
    assert (A*r+B*s-C).c == [0]
    u = 2*p/(1+p+r)
    v = 2*(1-p)/(2-p+s)
    d = (1-2*x)/(1-x)
    e = (1-3*x+x*x)/(1-2*x)
    free = [
        d*u+x/(1-x),
        A/(1+u)+B/(1+v),
        e*v+x*(1-x)/(1-2*x),
    ]
    residues = [z.c for z in free]
    assert residues == EXPECTED_FREE
    assert all(len(z) > 1 for z in residues)
    print("PASS: every denominator in the rational formulas has nonzero reduction.")
    for name, residue in zip(("K(72,108)", "K(432,648)", "K(2592,3888)"), residues):
        print(name, "modulo (13,P), ascending coefficients:", residue)
    print("PASS: all three free values are nonrational elements of Q(x_star).")
    print("DEGREES: each free value has degree 17 and generates Q(x_star).")
    print("All verification used exact integer polynomial arithmetic.")


if __name__ == "__main__":
    main()

