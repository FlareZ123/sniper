#!/usr/bin/env python3
"""Exact arithmetic regression checks for Agent 14's directional factor bound."""
from fractions import Fraction
import unittest


class DirectionalComplement14Tests(unittest.TestCase):
    def test_exact_lower_constant(self):
        # M/r > 8 - 1/50 - 8/3 = 797/150.
        self.assertEqual(Fraction(8) - Fraction(1, 50) - Fraction(8, 3),
                         Fraction(797, 150))
        self.assertGreater(Fraction(797, 150), 0)

    def test_exact_upper_constant(self):
        # ell >= 1 and w=eta*j >= 1 give M <= 8r - 3.
        for r in range(1, 10000):
            self.assertLessEqual(8 * r - 1 - 2, 8 * r - 3)

    def test_q1_is_at_least_seven(self):
        # 6(8r-3) = 48r-18 < 50r <= Q.
        for r in range(1, 10000):
            self.assertLess(6 * (8 * r - 3), 50 * r)

    def test_extremal_integer_examples(self):
        # Exercise the sharpest admissible ell and w at a range of r values.
        for r in range(33, 1000):
            ell = max(1, (r - 1) // 50)
            w = max(1, (4 * r - 1) // 3)
            if 50 * ell >= r or 3 * w >= 4 * r:
                continue
            m = 8 * r - ell - 2 * w
            self.assertGreater(Fraction(m, r), Fraction(797, 150))
            self.assertLessEqual(m, 8 * r - 3)


if __name__ == "__main__":
    unittest.main()
