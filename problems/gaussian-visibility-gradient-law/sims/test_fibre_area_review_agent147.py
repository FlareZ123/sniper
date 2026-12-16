#!/usr/bin/env python3
"""Independent numerical regressions for the Gaussian fibre-area proof.

These tests check elementary margins and the sharpened chi-moment constant;
they do not purport to verify Birkhoff, Gaussian mixing, Fubini, or Fatou.
"""
from fractions import Fraction
import math
import random
import unittest


class FibreAreaReviewTests(unittest.TestCase):
    def test_blocking_cube_has_uniform_strict_margins(self):
        eps = Fraction(1, 16)
        first_margin = Fraction(2) - 2 * eps - 1
        second_upper = Fraction(0) + 2 * eps - 2
        self.assertEqual(first_margin, Fraction(7, 8))
        self.assertEqual(second_upper, Fraction(-15, 8))
        self.assertGreater(first_margin, 0)
        self.assertLess(second_upper, 0)

    def test_positive_slope_blockers(self):
        for m in (Fraction(1, 100), Fraction(1, 4), Fraction(1), Fraction(3), Fraction(100)):
            eps = min(Fraction(1, 16), m / 4)
            first_margin = 1 - 2 * eps
            second_upper = -2 * m + 2 * eps
            self.assertGreaterEqual(first_margin, Fraction(7, 8))
            self.assertLessEqual(second_upper, -3 * m / 2)
            self.assertLess(second_upper, 0)
        self.assertEqual(min(Fraction(1, 16), Fraction(1, 4)), Fraction(1, 16))

    def test_square_root_parameter_lipschitz(self):
        rng = random.Random(1476773)
        for _ in range(10000):
            a = 1.0 + 100.0 * rng.random()
            x = 100.0 * rng.random()
            y = 100.0 * rng.random()
            lhs = abs(math.sqrt(a + x) - math.sqrt(a + y))
            rhs = 0.5 * abs(x - y)
            self.assertLessEqual(lhs, rhs + 2e-14)

    def test_explicit_blocker_constant_from_symmetric_covariance_block(self):
        sin1_lo = Fraction(1) - Fraction(1, 6) + Fraction(1, 120) - Fraction(1, 5040)
        sin1_hi = sin1_lo + Fraction(1, 362880)
        sin2_lo = (Fraction(2) - Fraction(8, 6) + Fraction(32, 120)
                   - Fraction(128, 5040) + Fraction(512, 362880)
                   - Fraction(2048, 39916800))
        sin2_hi = sin2_lo + Fraction(8192, 6227020800)
        self.assertGreater(sin1_lo, Fraction(8414, 10000))
        self.assertLess(sin1_hi, Fraction(8416, 10000))
        self.assertGreater(sin2_lo, Fraction(9092, 10000))
        self.assertLess(sin2_hi, Fraction(9094, 10000))
        b_lo, b_hi = 3 * Fraction(8414, 10000), 3 * Fraction(8416, 10000)
        c_lo, c_hi = Fraction(3, 2) * Fraction(9092, 10000), Fraction(3, 2) * Fraction(9094, 10000)
        self.assertGreater(b_lo, c_hi)
        q_min = 9 + 3 * c_lo - 2 * b_hi * b_hi
        lambda_min = q_min / (6 + c_hi)
        self.assertEqual(q_min, Fraction(1069281, 3125000))
        self.assertEqual(lambda_min, Fraction(712854, 15341875))
        self.assertGreater(lambda_min, Fraction(46, 1000))
        exponent = Fraction(1091, 256) / (2 * lambda_min)
        self.assertEqual(exponent, Fraction(16737985625, 364981248))

    @staticmethod
    def chi_moment(n, steps=200000, upper=200.0):
        alpha = n / 2.0
        limit = math.sqrt(upper)
        h = limit / steps

        def f(u):
            return 2.0 * math.sqrt(1.0 + u * u) * u ** (n - 1) * math.exp(-u * u / 2.0)

        total = f(0.0) + f(limit)
        total += 4.0 * sum(f(i * h) for i in range(1, steps, 2))
        total += 2.0 * sum(f(i * h) for i in range(2, steps, 2))
        integral = total * h / 3.0
        return integral / (2.0 ** alpha * math.gamma(alpha))

    def test_strict_chi_moment_sharpening(self):
        for n in range(1, 13):
            m = self.chi_moment(n)
            self.assertGreater(m, 1.0)
            self.assertLess(m, math.sqrt(n + 1.0))
            self.assertLessEqual(m, math.sqrt(n + 1.0) + 1e-10)


if __name__ == "__main__":
    unittest.main(verbosity=2)
