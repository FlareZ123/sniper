#!/usr/bin/env python3
"""Exact certificate for the sharp top-triple ULC failure thresholds.

Standard library only. Coefficient formulas are A19/A100's analytic input.
Checks all finite cases, positive shifts and the polynomial identity which
propagates failure to every n >= 93. This is not whole-row enumeration.
"""
from fractions import Fraction
from math import comb


def coefficients(n):
    a, b = 4**n, comb(2*n, n)
    b0 = Fraction(b, n+1)
    b1 = Fraction((n+3)*a - 4*(n+1)*b, 8)
    b2 = (Fraction(-35*n**3-51*n**2+340*n+924, 512)*a
          + Fraction(88*n**5+744*n**4-1029*n**3-8481*n**2
                     -3082*n+4200, 1680*(2*n-1))*b)
    assert all(x.denominator == 1 for x in (b0, b1, b2))
    return tuple(int(x) for x in (b0, b1, b2))


def trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add(p, q):
    return trim([(p[i] if i < len(p) else 0)
                 + (q[i] if i < len(q) else 0)
                 for i in range(max(len(p), len(q)))])


def mul(p, q):
    r = [0]*(len(p)+len(q)-1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i+j] += a*b
    return trim(r)


def scale(a, p):
    return trim([a*x for x in p])


def prod(*ps):
    r = [1]
    for p in ps:
        r = mul(r, p)
    return r


def shift(p, a):
    return trim([sum(p[j]*comb(j, i)*a**(j-i)
                     for j in range(i, len(p))) for i in range(len(p))])


def symbolic_certificate():
    n, n1, n2, n3, n4 = [0, 1], [1, 1], [2, 1], [3, 1], [4, 1]
    nm1, twonm1, twonp1 = [-1, 1], [-1, 2], [1, 2]
    p = [-10602, -27933, -64740, -51709, -18264, -3215, -240, 3]
    q = [-68040, -211035, -373386, 359235, 1784894,
         1910717, 906176, 205835, 20876, 728]
    assert shift(p, 93) == [1457838849708, 2306270860446, 142162587942,
                            3708721238, 51807846, 407752, 1713, 3]
    assert shift(q, 1) == [4536000, 23864520, 49046764, 53163934,
                           33688392, 12931092, 2992701, 399051, 27428, 728]
    assert min(shift(p, 93)) > 0 and min(shift(q, 1)) > 0
    # U = 26880(n+1)(2n-1) times the unnormalized ULC margin.
    # Its coefficients below multiply A^2, AB, B^2 respectively.
    u = [scale(420, prod(nm1, n3, n3, n1, twonm1)),
         scale(105, mul(twonm1, [96, -796, -404, -77, 3])),
         scale(-32, [-210, 4200, -2242, -8061, -1659, 324, 88])]
    den = prod(nm1, n3, n3, twonm1)
    num = scale(16, prod(n, n1, n2, n4, n4, twonp1))
    factors = [scale(16, mul(n1, n1)),
               scale(8, mul(n1, twonp1)),
               scale(4, mul(twonp1, twonp1))]
    expected = [[0], scale(-840, prod(n1, twonm1, twonp1, p)),
                scale(-128, mul(twonp1, q))]
    for coeff, factor, rhs in zip(u, factors, expected):
        lhs = add(prod(den, shift(coeff, 1), factor), scale(-1, mul(num, coeff)))
        assert lhs == rhs
    print('Polynomial transport identity and both positive shifts: PASS')


def finite_certificate():
    for n in range(2, 94):
        b0, b1, b2 = coefficients(n)
        full = (n-1)*b1*b1 - 2*n*b0*b2
        assert (full > 0) if n <= 60 else (full < 0)
        if n >= 3:
            reduced = (n-2)*b1*b1 - 2*(n-1)*b0*b2
            assert (reduced > 0) if n <= 59 else (reduced < 0)
            assert (n-1)*reduced == (n-2)*full-2*b0*b2
        a, b = 4**n, comb(2*n, n)
        u = (420*(n-1)*(n+3)**2*(n+1)*(2*n-1)*a*a
             +105*(2*n-1)*(3*n**4-77*n**3-404*n**2-796*n+96)*a*b
             -32*(88*n**6+324*n**5-1659*n**4-8061*n**3
                   -2242*n**2+4200*n-210)*b*b)
        assert u == 26880*(n+1)*(2*n-1)*full
    assert coefficients(60) == (1583850964596120042686772779038896,
        7520915747175131159698739844305847528,
        17558793722486595100613948373097771296576)
    assert coefficients(61) == (6182127958584855650487080847216336,
        30653245928717215372685656540621228640,
        74820371400846112959399075444715630860952)
    for n, shift_degree in [(60, 1), (61, 0)]:
        b0, b1, b2 = coefficients(n)
        degree = n-shift_degree
        margin = (degree-1)*b1*b1-2*degree*b0*b2
        print(f'n={n}, degree={degree}, (b0,b1,b2)={b0,b1,b2}')
        print(f'exact ULC margin={margin}')
    print('All finite cases n=2..93: PASS; full threshold=61, reduced threshold=60')


if __name__ == '__main__':
    symbolic_certificate()
    finite_certificate()
