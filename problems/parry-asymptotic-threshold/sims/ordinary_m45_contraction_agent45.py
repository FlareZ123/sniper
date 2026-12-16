#!/usr/bin/env python3
"""Independent exact real-algebra certificate for sparse ordinary m=4,5.

No numerical root solver, complex residues, author script, or long sequence scan.
The universal implication is proved in ordinary_m45_contraction_agent45.md.
Only rational interval arithmetic and polynomial identities are checked here.
"""
from fractions import Fraction as F


def trim(p):
    p = list(map(F, p))
    while len(p) > 1 and not p[-1]:
        p.pop()
    return tuple(p)


def add(p, q):
    r = [F(0)] * max(len(p), len(q))
    for i, a in enumerate(p):
        r[i] += a
    for i, a in enumerate(q):
        r[i] += a
    return trim(r)


def scale(p, a):
    return trim([a * x for x in p])


def mul(p, q):
    r = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return trim(r)


def mod(p, f):
    p = list(trim(p))
    assert f[-1] == 1
    while len(p) >= len(f):
        offset, c = len(p) - len(f), p[-1]
        for i, a in enumerate(f):
            p[offset + i] -= c * a
        p = list(trim(p))
    return trim(p)


def evaluate(p, x):
    y = F(0)
    for a in reversed(p):
        y = y * x + a
    return y


def interval(p, lo, hi):
    """Sound monomial interval enclosure on 0 < lo < hi."""
    assert 0 < lo < hi
    lower = upper = F(0)
    for i, a in enumerate(p):
        v, w = a * lo**i, a * hi**i
        lower += min(v, w)
        upper += max(v, w)
    return lower, upper


def matrix_mul(a, b, f):
    return [[mod(sum_poly(mul(a[i][k], b[k][j])
                          for k in range(len(b))), f)
             for j in range(len(b[0]))] for i in range(len(a))]


def sum_poly(terms):
    result = (F(0),)
    for p in terms:
        result = add(result, p)
    return result


def matrix_power(a, n, f):
    size = len(a)
    result = [[(F(i == j),) for j in range(size)] for i in range(size)]
    for _ in range(n):
        result = matrix_mul(result, a, f)
    return result


def matrix_envelope(a, lo, hi):
    bounds = []
    for row in a:
        bounds.append(sum(max(abs(v), abs(w))
                          for v, w in (interval(p, lo, hi) for p in row)))
    return bounds


def check_m4():
    f = tuple(map(F, [-1, 0, 0, -1, 1]))
    lo, hi = F(69, 50), F(1381, 1000)
    assert evaluate(f, lo) < 0 < evaluate(f, hi)
    # f is strictly increasing on x>1, hence lo<alpha<hi.
    xminus1, x2minusx, x3minusx2 = (-1, 1), (0, -1, 1), (0, 0, -1, 1)
    c = [[scale(xminus1, -1), scale(x2minusx, -1), scale(x3minusx2, -1)],
         [(1,), (0,), (0,)], [(0,), (1,), (0,)]]
    expected = [[(5, -4), (2, 4, -4), (3, 0, 4, -4)],
                [(4, -3), (1, 3, -3), (2, 0, 3, -3)],
                [(3, -2), (1, 2, -2), (1, 0, 2, -2)]]
    c7 = matrix_power(c, 7, f)
    assert c7 == [[trim(p) for p in row] for row in expected]
    bounds = matrix_envelope(c7, lo, hi)
    assert max(bounds) < 1

    periodic = [F(8, 7), F(9, 7), F(11, 7)]
    for n in range(3):
        assert periodic[n] - periodic[(n - 1) % 3] - periodic[(n - 4) % 3] == -1 - (n == 0)
    # A and S at indices 0..8: derived directly from the first length block.
    a = [1, 2, 3, 4, 5, 7, 10, 14, 19]
    s = [0, 0, 0, 1, 2, 3, 5, 7, 10]
    for n in range(4, 9):
        assert a[n] == a[n - 1] + a[n - 4]
    for n in range(3, 9):
        assert s[n] == a[n - 3] + s[n - 3]
    rho_lo, rho_hi = (lo - 1) / (2 - lo), (hi - 1) / (2 - hi)
    for n in range(9):
        lower = a[n] * rho_lo - s[n] - periodic[n % 3]
        upper = a[n] * rho_hi - s[n] - periodic[n % 3]
        assert -F(3, 5) < lower <= upper < F(3, 5)
    # Etilde_n = (2-alpha) E_n. Verify the reduced cubic at n=3.
    etilde = [add(scale(xminus1, a[n]),
                  scale((2, -1), -s[n] - periodic[n % 3])) for n in range(4)]
    base = sum_poly([etilde[3], mul(xminus1, etilde[2]),
                     mul(x2minusx, etilde[1]), mul(x3minusx2, etilde[0])])
    assert mod(base, f) == (F(0),)
    assert F(8, 7) - F(3, 5) == F(19, 35) > 0
    print('m=4: exact C^7, row bounds', bounds,
          '; initial envelope 3/5; universal T_n > 19/35 PASS')


def check_m5():
    f = tuple(map(F, [-1, -1, 0, 1]))
    lo, hi = F(33, 25), F(4, 3)
    assert evaluate(f, lo) < 0 < evaluate(f, hi)
    # f is strictly increasing on x>1, hence lo<alpha<hi.
    h, rho, b = (0, 2, 1), (-F(2, 5), F(2, 5), F(1, 5)), (-1, 0, 1)
    assert mod(add(mul(rho, (2, -1)), (1, -1)), f) == (F(0),)
    periodic = list(map(lambda v: (F(v, 15),), [16, 17, 19, 23]))
    z = [add(scale(h, -F(3, 35)), (-F(1, 15),)),
         add(scale(h, -F(1, 35)), (-F(2, 15),))]
    for _ in range(4):
        z.append(add(z[-1], scale(z[-2], -1)))
    for n in range(6):
        assert add(add(z[n], scale(z[(n - 1) % 6], -1)), z[(n - 2) % 6]) == (F(0),)
    v = [add(periodic[n % 4], z[n % 6]) for n in range(12)]
    for n in range(12):
        residual = sum_poly([v[n], scale(v[(n - 1) % 12], -1),
                             scale(v[(n - 5) % 12], -1), (1 + (n % 4 == 0),)])
        assert residual == (F(0),)
    # These are the only six initial lengths/discounted sums needed.
    a, s = [1, 2, 3, 4, 5, 6], [0, 0, 0, 0, 1, 2]
    y = [add(add(scale(rho, a[n]), (-s[n],)), scale(v[n], -1)) for n in range(6)]
    expected = [add(scale(h, k), (constant,)) for k, constant in
                [(F(2, 7), -F(7, 5)), (F(3, 7), -F(9, 5)),
                 (F(19, 35), -F(12, 5)), (F(5, 7), -F(16, 5)),
                 (F(34, 35), -F(21, 5)), (F(44, 35), -F(28, 5))]]
    assert y == expected
    for n in range(2, 6):
        assert mod(sum_poly([y[n], mul((0, 1), y[n - 1]), mul(b, y[n - 2])]), f) == (F(0),)
    for yi in y:
        lower, upper = interval(yi, lo, hi)
        assert -F(1, 5) < lower <= upper < F(1, 5)
    c = [[(0, -1), scale(b, -1)], [(1,), (0,)]]
    c5 = matrix_power(c, 5, f)
    expected_c5 = [[(2, -1), (2, 0, -1)], [(1, -1), (2, 0, -1)]]
    assert c5 == [[trim(p) for p in row] for row in expected_c5]
    bounds = matrix_envelope(c5, lo, hi)
    assert max(bounds) < 1
    # Uniform bound on the periodic part; H in (2739/625,40/9).
    h_lo, h_hi = interval(h, lo, hi)
    assert h_lo == F(2739, 625) and h_hi == F(40, 9)
    assert h_lo > F(7, 6)
    for zi in z:
        lower, upper = interval(zi, lo, hi)
        assert max(abs(lower), abs(upper)) <= 3 * h_hi / 35 + F(1, 15)
    assert F(16, 15) - (3 * h_hi / 35 + F(1, 15)) == F(13, 21)
    assert F(13, 21) - F(1, 5) == F(44, 105) > 0
    print('m=5: exact C^5, row bounds', bounds,
          '; initial envelope 1/5; universal T_n > 44/105 PASS')


if __name__ == '__main__':
    check_m4()
    check_m5()
