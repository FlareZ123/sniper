import unittest
from fractions import Fraction


class DirectionalComplement14Tests(unittest.TestCase):
    def test_exact_linear_budget_constants(self):
        # 3 r (eta j) < 4 Q and Q >= 50 r imply
        # 8r - ell - 2 eta j > (797/150) r.
        self.assertEqual(Fraction(8) - Fraction(1, 50) - Fraction(8, 3),
                         Fraction(797, 150))
        self.assertGreater(Fraction(797, 150), 0)

    def test_primary_factor_lower_bound(self):
        # Q >= 50r and Q2 <= 8r-3 force Q1=Q/Q2 > 6.
        for r in range(1, 10000):
            self.assertLess(6 * (8 * r - 3), 50 * r)

    def test_extremal_integer_examples(self):
        for r in range(33, 250):
            ell_max = (r - 1) // 50
            w_max = (4 * r - 1) // 3
            if ell_max < 1:
                continue
            ell = ell_max
            w = w_max
            m = 8 * r - ell - 2 * w
            self.assertGreater(Fraction(m, r), Fraction(797, 150))
            self.assertLessEqual(m, 8 * r - 3)


if __name__ == "__main__":
    unittest.main()
