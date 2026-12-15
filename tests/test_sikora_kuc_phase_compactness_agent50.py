"""Exact rational regression for Agent 50's even-phase coefficient lemma."""
from fractions import Fraction
from math import comb, factorial
import unittest


def complex_power_step(z, factor):
    x, y = z
    u, v = factor
    return (x * u - y * v, x * v + y * u)


def even_phase_coefficients(a, b, count):
    """Return E_m = Re(1+ia)^(2m) + Im(1+ib)^(2m), exactly."""
    a, b = Fraction(a), Fraction(b)
    za = zb = (Fraction(1), Fraction(0))
    fa = (1 - a * a, 2 * a)
    fb = (1 - b * b, 2 * b)
    out = []
    for _ in range(count + 1):
        out.append(za[0] + zb[1])
        za = complex_power_step(za, fa)
        zb = complex_power_step(zb, fb)
    return out


def binomial_parts(c, n):
    c = Fraction(c)
    re = sum(((-1) ** (j // 2)) * comb(n, j) * c**j
             for j in range(0, n + 1, 2))
    im = sum(((-1) ** ((j - 1) // 2)) * comb(n, j) * c**j
             for j in range(1, n + 1, 2))
    return re, im



def invert_matrix(matrix):
    n = len(matrix)
    aug = [list(row) + [Fraction(int(i == j)) for j in range(n)]
           for i, row in enumerate(matrix)]
    for col in range(n):
        pivot = next(row for row in range(col, n) if aug[row][col])
        aug[col], aug[pivot] = aug[pivot], aug[col]
        scale = aug[col][col]
        aug[col] = [x / scale for x in aug[col]]
        for row in range(n):
            if row == col:
                continue
            scale = aug[row][col]
            aug[row] = [x - scale * y for x, y in zip(aug[row], aug[col])]
    return [row[n:] for row in aug]


class EvenPhaseCompactnessTest(unittest.TestCase):
    def test_exact_power_recurrence_matches_binomial_expansion(self):
        for c in (Fraction(-2, 3), Fraction(-1, 4), Fraction(0),
                  Fraction(1, 5), Fraction(3, 2)):
            z = (Fraction(1), Fraction(0))
            factor = (1 - c * c, 2 * c)
            for m in range(20):
                self.assertEqual(z, binomial_parts(c, 2 * m))
                z = complex_power_step(z, factor)

    def test_nonzero_rational_phase_pairs_have_negative_even_coefficient(self):
        pairs = (
            (Fraction(1, 2), Fraction(1, 3)),
            (Fraction(0), Fraction(1, 2)),
            (Fraction(1, 3), Fraction(0)),
            (Fraction(1, 2), Fraction(-1, 2)),
            (Fraction(-1, 3), Fraction(1, 3)),
            (Fraction(1, 10), Fraction(1, 100)),
            (Fraction(1, 100), Fraction(1, 10)),
        )
        for a, b in pairs:
            values = even_phase_coefficients(a, b, 200)
            self.assertTrue(any(x < 0 for x in values[1:]), (a, b))

    def test_uniform_rational_grid(self):
        values = (
            Fraction(-2), Fraction(-3, 2), Fraction(-1), Fraction(-1, 2),
            Fraction(-1, 3), Fraction(0), Fraction(1, 3), Fraction(1, 2),
            Fraction(1), Fraction(3, 2), Fraction(2),
        )
        for a in values:
            for b in values:
                if a == 0 and b == 0:
                    continue
                coefficients = even_phase_coefficients(a, b, 100)
                self.assertTrue(any(x < 0 for x in coefficients[1:]), (a, b))

    def test_low_degree_coefficients_are_uniformly_positive_near_zero(self):
        for i in range(-10, 11):
            c0 = Fraction(i, 100)
            for j in range(-10, 11):
                c1 = Fraction(j, 100)
                f02 = 1 - c0 * c0 + 2 * c1
                f11 = 1 + c0
                f13 = 1 - 3 * c1 * c1 + 3 * c0 - c0**3
                self.assertGreaterEqual(f02, Fraction(79, 100))
                self.assertGreaterEqual(f11, Fraction(9, 10))
                self.assertGreaterEqual(f13, Fraction(67, 100))


    def test_vandermonde_coefficient_recovery_is_exact(self):
        for degree in range(6):
            size = degree + 1
            lam = Fraction(1, 10 * size)
            matrix = [
                [Fraction(k**n, factorial(n)) for n in range(size)]
                for k in range(1, size + 1)
            ]
            inverse = invert_matrix(matrix)
            coefficients = [Fraction(((-1)**n) * (n + 2), n + 1)
                            for n in range(size)]
            samples = []
            tails = []
            for k in range(1, size + 1):
                tail = sum(
                    Fraction(((-1)**n) * (n + 2), n + 1)
                    * (k * lam)**n / factorial(n)
                    for n in range(size, size + 5)
                )
                tails.append(tail)
                samples.append(sum(
                    coefficients[n] * (k * lam)**n / factorial(n)
                    for n in range(size)
                ) + tail)
            for n in range(size):
                recovered = lam**(-n) * sum(
                    inverse[n][k] * (samples[k] - tails[k])
                    for k in range(size)
                )
                self.assertEqual(recovered, coefficients[n])

    def test_origin_has_all_positive_even_coefficients(self):
        self.assertEqual(even_phase_coefficients(0, 0, 100), [Fraction(1)] * 101)


if __name__ == "__main__":
    unittest.main()
