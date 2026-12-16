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
        # g(0), g(1), g(2) lie in the open radius-1/4 cube about (0,2,0).
        eps = Fraction(1, 4)
        first_margin = Fraction(2) - 2 * eps - 1
        second_upper = Fraction(0) + 2 * eps - 2
        self.assertEqual(first_margin, Fraction(1, 2))
        self.assertEqual(second_upper, Fraction(-3, 2))
        self.assertGreater(first_margin, 0)
        self.assertLess(second_upper, 0)

    def test_square_root_parameter_lipschitz(self):
        # For a>=1, x,y>=0, |sqrt(a+x)-sqrt(a+y)| <= |x-y|/2.
        rng = random.Random(1476773)
        for _ in range(10000):
            a = 1.0 + 100.0 * rng.random()
            x = 100.0 * rng.random()
            y = 100.0 * rng.random()
            lhs = abs(math.sqrt(a + x) - math.sqrt(a + y))
            rhs = 0.5 * abs(x - y)
            self.assertLessEqual(lhs, rhs + 2e-14)

    def test_covariance_gram_is_numerically_positive(self):
        # Strict positivity is proved analytically by the spectral integral.
        b = 3.0 * math.sin(1.0)
        c = 1.5 * math.sin(2.0)
        det = 27.0 - 6.0 * b * b + 2.0 * b * b * c - 3.0 * c * c
        self.assertGreater(det, 0.5)
        self.assertLess(det, 0.7)

    @staticmethod
    def chi_moment(n, steps=200000, upper=200.0):
        # Simpson integration of E sqrt(1+chi_n^2), using r=u^2.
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
