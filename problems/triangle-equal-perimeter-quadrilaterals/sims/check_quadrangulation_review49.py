"""Exact rational regressions for Agent 49's quadrangulation review.

These finite checks supplement (and do not replace) the universal Lean
identities and the geometric continuity/Sperner arguments in the review.
"""
from fractions import Fraction as F


def short_poly(x, y, z):
    return (
        32*x**3*y + 4*x**3*z + 64*x**2*y**2 + 2*x**2*y*z
        + 24*x**2*z**2 + 40*x*y**3 + 12*x*y**2*z
        + 3*x*y*z**2 + 17*x*z**3 + 8*y**4 + 6*y**3*z
        - 3*y**2*z**2 + 4*y*z**3 + 3*z**4
    )


def endpoint_dot_products(a, b, c):
    L = a + b + c
    h = L / 3
    k = (b*b + c*c - a*a) / (2*b*c)
    at_b = h * ((2*h-c)*k - (c-h))
    at_c = h * ((2*h-b)*k - (b-h))
    expected_b = h*(a+b-c)*L*(c+2*b-2*a)/(6*b*c)
    expected_c = h*(a+c-b)*L*(b+2*c-2*a)/(6*b*c)
    assert at_b == expected_b
    assert at_c == expected_c


def check_strip_recurrence(a, b, c, k):
    L = a+b+c
    lam = (b+c-a)/L
    q3 = 2*a + L/3
    t = 2*a / ((1-lam**k)*q3 + 2*a*lam**k)
    p = t*q3
    assert 0 < lam < 1
    assert 2*a/q3 < t < 1
    assert p > 2*a
    r = t
    for i in range(k):
        rn = lam*r + p/L
        assert L*rn - (b+c-a)*r == p
        assert r < rn <= 1
        if i < k-1:
            assert rn < 1
        r = rn
    assert r == 1


def check_short_case(x, y, z):
    a = 2*x+y+z
    b = a+x
    c = b+y
    L = a+b+c
    h = L/3
    s = h-a
    kappa = (b*b+c*c-a*a)/(2*b*c)
    p1 = c*(1-s/a)
    p2 = b*s/a
    q2 = 2*h-c-s
    r1 = c-h+s
    dot_q = p1*r1 - (p2-q2)*q2 + kappa*((p2-q2)*r1-p1*q2)
    assert (18*a*b*c/L)*dot_q == short_poly(x, y, z)
    assert short_poly(x, y, z) > 0
    assert 2*(8*y**4-3*y*y*z*z+3*z**4) == (
        3*(y*y-z*z)**2 + 13*y**4 + 3*z**4
    )


def main():
    triangles = [(F(3),F(4),F(5)), (F(5),F(5),F(6)),
                 (F(4),F(7),F(8)), (F(10),F(11),F(12)),
                 (F(1),F(2),F(2))]
    for a,b,c in triangles:
        endpoint_dot_products(a,b,c)
        for k in range(1,13):
            check_strip_recurrence(a,b,c,k)
    for x in range(5):
        for y in range(5):
            for z in range(1,6):
                check_short_case(F(x),F(y),F(z))
    for y in range(-5,6):
        for z in range(1,6):
            y,z=F(y),F(z)
            assert 2*(8*y**4-3*y*y*z*z+3*z**4) == (
                3*(y*y-z*z)**2+13*y**4+3*z**4
            )
    print("PASS: endpoint factorizations; short-case polynomial; quartic identity; "
          "5 triangles x 12 strip counts; 125 short-case parameter triples")


if __name__ == "__main__":
    main()
