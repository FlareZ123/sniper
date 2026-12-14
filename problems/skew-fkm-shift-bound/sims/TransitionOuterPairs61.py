#!/usr/bin/env python3
"""Exact certificates for the four-row half-density outer-pair theorem.

All scalar computations use integers or fractions. The finite checker uses
the previously inspected literal determinant and exact Euclidean carry.
Run beside DenseOuterPairs61.py, DenseFourComplete61.py and DenseFour61.py.
No numerical approximation or external package is used.
"""
from fractions import Fraction as F
from math import comb, factorial
from DenseOuterPairs61 import small, quotient


def mul1(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return out


def pow1(p, n):
    q = [1]
    for _ in range(n):
        q = mul1(q, p)
    return q


def outer(p, q):
    return [[a*b for b in q] for a in p]


def continuous_kernel_certificate():
    """Clear 3 D0 <= 1/4 + 3 G0/4 on the full square [0,1/2]^2.

    Put u=r/(2(1+r)), v=s/(2(1+s)). The resulting positive
    denominator is 2^10(1+r)^5(1+s)^5. The numerator is Q below.
    Boundary u=1/2 or v=1/2 follows by continuity.
    """
    a = pow1([2, 3], 2)
    c = pow1([4, 5], 3)
    ac = mul1(a, c)
    rc = mul1(pow1([1, 1], 2), c)
    ar = mul1(a, pow1([1, 1], 3))
    q = [[ac[i]*ac[j] + 48*rc[i]*rc[j]
          - 96*(ac[i]*ar[j] + ar[i]*ac[j])
          for j in range(6)] for i in range(6)]
    expected = [
        [65536, 319488, 595968, 516608, 193536, 18816],
        [319488, 1523712, 2770944, 2325504, 826368, 67008],
        [595968, 2770944, 4915200, 4038528, 1422336, 123216],
        [516608, 2325504, 4038528, 3357760, 1316160, 187860],
        [193536, 826368, 1422336, 1316160, 710400, 184200],
        [18816, 67008, 123216, 187860, 184200, 71625],
    ]
    assert q == expected
    assert all(c > 0 for row in q for c in row)
    return 36


def scalar_checks():
    assert continuous_kernel_certificate() == 36
    A = 78
    p = 15
    raw = [1]
    for i in range(1, p+1):
        raw = mul1(raw, [A-i, i])
    fac = factorial(p)
    h = F(5**p * fac, raw[0])
    assert A*A*h < F(3, 50)
    assert all(F(8, 25*A)*raw[j-1] >= comb(p, j)*5**(p-j)*fac
               for j in range(1, p+1))
    assert all(F(31, 100*A*A)*raw[j-2] >= comb(p, j)*5**(p-j)*fac
               for j in range(2, p+1))
    # Absolute kernel bounds, valid for m>=40 and A>=2m-2.
    assert F(40, 158) < F(127, 500)
    assert F(40, 79)**4 < F(33, 500)
    assert F(79, 78)*F(127, 500) + F(81, 78)**3*F(33, 500) < F(17, 50)
    assert F(40**3, 79*80*81) < F(63, 500)
    assert (3+F(4, A))*F(126, 500)-F(1, 4) < F(13, 25)
    assert F(80*82, 16*79*81) < F(129, 2000)
    assert (3+F(18, A))*F(129, 2000) < F(21, 100)
    # Correlated bounds: the new gain over separate worst-case estimates.
    assert F(4, 9)/(1+F(1, 60)) == F(80, 183)
    assert F(79, 78)*F(40, 158)*F(183, 80)**2 + F(81, 78)**3*F(129, 2000) < F(3, 2)
    c = (1+F(4, 3*A))/(1-F(1, 4*40**2))
    assert (F(3, 4)*c+F(81, 64)*(c-1))*F(41, 40)**2 < F(9, 10)
    # Endpoint reserves.
    assert F(38, 41) > F(9, 10)
    assert F(80, 183) > F(43, 100)
    assert F(81, 100)-F(17, 50)*F(3, 50) > F(3, 4)
    assert 2*F(9, 10)*F(43, 100)-3*F(17, 50)*F(3, 50)-F(13, 25)*F(3, 50)/A > F(7, 10)
    assert (F(79, 100)-F(3, 2)*F(31, 100)-F(9, 10)*F(8, 25))*F(43, 100)**2 > F(1, 150)
    # Unscaled integral conductor, all m>=40.
    assert F(128, 27) > 4
    assert 4**40 >= 2700*40**4*161**3
    assert F(41, 40)**7 < 4


def finite_remainder():
    good = 0
    for m in range(2, 40):
        for x in range((m+1)//2, m+1):
            for z in range(x, m+1):
                # The equality diagonal is the moderate theorem; the
                # both-at-least-two-thirds cases are the dense theorem.
                if x+z == m or 3*x >= 2*m:
                    continue
                assert small(m, x, z), (m, x, z)
                good += 1
    assert good == 1591
    return good


def endpoint_diagnostics():
    checked = 0
    cases = 0
    for m in (40, 41, 60, 101):
        lo = (m+1)//2
        for x, z in sorted({(lo, lo), (lo, lo+1), (lo, m),
                            (lo, (2*m+2)//3), ((2*m+2)//3, m)}):
            if x+z == m:
                continue
            A = 4*m-x-z-2
            d = 3*m-x-z+2
            coeffs = quotient(m, x, z, A, -1, 1)
            n0 = factorial(4*m)//factorial(m)**4
            mu = factorial(m-1)**3//(factorial(x-1)*factorial(z-1))
            assert all(150*c >= n0*mu*A for c in coeffs[:-1])
            assert coeffs[-1] >= 0
            assert all(c >= d*(A-1)*A**d for c in coeffs[:-1])
            checked += len(coeffs)
            cases += 1
    return cases, checked


if __name__ == '__main__':
    scalar_checks()
    print('PASS 36 positive kernel coefficients, 29 exact root comparisons, all scalar and mass bounds', flush=True)
    n = finite_remainder()
    print('PASS new finite carry certificates', n, 'independent literal determinant evaluations', 2*n, flush=True)
    cases, coordinates = endpoint_diagnostics()
    print('PASS analytic-region diagnostics', cases, 'shapes;', coordinates, 'endpoint coordinates', flush=True)
