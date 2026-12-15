#!/usr/bin/env python3
"""Independent exact-arithmetic regression for Agent149's singleton theorem.

These finite checks corroborate quotient identities and Pell formulas; they are
not proofs of the infinite elliptic descent or Pell classification.
Only the Python standard library is required.
"""
from math import isqrt
import unittest


def padd(a, b):
    n = max(len(a), len(b))
    out = [0] * n
    for i in range(n):
        out[i] = (a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0)
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def pscale(a, c):
    return [c * x for x in a]


def pmul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def det3_poly(m):
    a, b, c = m[0]
    d, e, f = m[1]
    g, h, i = m[2]
    terms = [
        pmul(a, pmul(e, i)), pmul(b, pmul(f, g)), pmul(c, pmul(d, h)),
        pscale(pmul(c, pmul(e, g)), -1),
        pscale(pmul(b, pmul(d, i)), -1),
        pscale(pmul(a, pmul(f, h)), -1),
    ]
    out = [0]
    for term in terms:
        out = padd(out, term)
    return out


def quotient_charpoly(k, d, ell):
    # det(tI - M_ell), for the ordinary block quotient of J + ell*C.
    m = [
        [[-k, 1], [-(1 + ell), 0], [-d]],
        [[-(1 + ell) * k], [-1, 1], [-d]],
        [[-k], [-1], [-d, 1]],
    ]
    return det3_poly(m)


def pell_member(n):
    x, y = 5, 9
    for _ in range(n):
        x, y = 2 * x + y, 3 * x + 2 * y
    k = 2 * x * x + x * y + 1
    d2 = x * x + x * y - 4
    assert d2 % 2 == 0
    d = d2 // 2
    r2 = 5 * x * x + 3 * x * y + 4
    assert r2 % 2 == 0
    return x, y, k, d, r2 // 2


class SingletonClassificationRegression(unittest.TestCase):
    def test_quotient_characteristic_polynomial(self):
        for k in range(2, 13):
            for d in range(1, 13):
                n = k + d + 1
                for ell in (-2, -1, 1):
                    self.assertEqual(
                        quotient_charpoly(k, d, ell),
                        [ell * ell * k * d, -ell * (ell + 2) * k, -n, 1],
                        (k, d, ell),
                    )

    def test_pell_family_and_distance_vieta(self):
        for n in range(40):
            x, y, k, d, r = pell_member(n)
            self.assertEqual(y * y - 3 * x * x, 6)
            self.assertGreater(d, 0)
            s, q = x + 1, x - 1
            self.assertEqual(r + q - s, k + d + 1)
            self.assertEqual(q * r - s * (q + r), -3 * k)
            self.assertEqual(s * q * r, k * d)

    def test_distance_signless_discriminant_not_square_on_initial_pell_terms(self):
        for n in range(80):
            x, y, k, d, _ = pell_member(n)
            disc = d * d + 16 * k
            z = isqrt(disc)
            self.assertNotEqual(z * z, disc, (n, x, y, k, d, disc))

    def test_seidel_triangular_family_vieta(self):
        for s in range(2, 100):
            k = s * (s + 1) // 2
            d = k
            roots = (-s, s + 1, 2 * k)
            self.assertEqual(sum(roots), k + d + 1)
            self.assertEqual(
                roots[0] * roots[1] + roots[0] * roots[2] + roots[1] * roots[2],
                0,
            )
            self.assertEqual(roots[0] * roots[1] * roots[2], -4 * k * d)


if __name__ == "__main__":
    unittest.main(verbosity=2)
