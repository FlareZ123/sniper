#!/usr/bin/env python3
"""Exact rational regression checks for Agent 64's rich-circle families.

The general chord identities and geometric no-four arguments are proved in
rich-circle-obstruction-agent64.md. This standard-library-only script checks
representative exact instances and the Eisenstein coefficient conditions.
"""
from fractions import Fraction


def rational_center_point(i, t):
    u = i * t
    den = 1 + u * u
    return (Fraction(4, 5) * (1 - u * u) / den,
            Fraction(8, 5) * u / den)


def unit_edge_point_scaled(i, t):
    """Return A,B where the actual coordinates are (sqrt(3)*A,sqrt(3)*B)."""
    u = i * t
    den = 1 + u * u
    return (Fraction(1, 2) * (1 - u * u) / den, u / den)


def chord_sq(a, b):
    return (a[0] - b[0])**2 + (a[1] - b[1])**2


def is_prime(n):
    if n < 2:
        return False
    d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True


def verify_rational_center_fans():
    for k in range(2, 15):
        t = Fraction(1, 100 * k + 1)
        pts = [rational_center_point(i, t) for i in range(1, k + 1)]
        for y, z in pts:
            assert y*y + z*z == Fraction(16, 25)
            assert Fraction(9, 25) + y*y + z*z == 1
        for i in range(k):
            for j in range(i + 1, k):
                assert chord_sq(pts[i], pts[j]) < 1


def verify_unit_edge_books():
    for k in range(2, 15):
        t = Fraction(1, 100 * k + 1)
        pts = [unit_edge_point_scaled(i, t) for i in range(1, k + 1)]
        for a, b in pts:
            assert 3 * (a*a + b*b) == Fraction(3, 4)
            assert Fraction(1, 4) + 3 * (a*a + b*b) == 1
        for i in range(k):
            for j in range(i + 1, k):
                assert 3 * chord_sq(pts[i], pts[j]) < 1


def verify_eisenstein_samples():
    M = 201  # 100*k+1 for k=2; M is odd.
    for D in (3, 5, 7, 11, 13):
        assert is_prime(D) and D % 2 == 1
        leading = M**D
        constant = -2
        assert leading % 2 == 1
        assert constant % 2 == 0 and constant % 4 != 0
        # All intermediate coefficients of M^D*X^D-2 are zero.


if __name__ == "__main__":
    verify_rational_center_fans()
    verify_unit_edge_books()
    verify_eisenstein_samples()
    print("rational-center fans k=2..14: PASS")
    print("unit-edge books k=2..14: PASS")
    print("Eisenstein samples D=3,5,7,11,13: PASS")
