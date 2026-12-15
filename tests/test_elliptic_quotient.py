"""Exact arithmetic checks for the symmetric quartic-to-elliptic reduction."""
from fractions import Fraction
from math import comb
import unittest


def B(n: int) -> int:
    return comb(n + 4, 4)


def pair_data(a: int, b: int):
    D = B(a) + B(b)
    x, y = 2 * a + 5, 2 * b + 5
    S, t = a + b + 5, a - b
    numerator = t * t + 3 * S * S - 5
    assert numerator % 2 == 0
    v = numerator // 2
    return D, x, y, S, t, v


class EllipticQuotientIdentities(unittest.TestCase):
    def check_pair(self, a: int, b: int) -> None:
        D, x, y, S, t, v = pair_data(a, b)

        self.assertEqual(
            384 * D,
            x**4 + y**4 - 10 * (x * x + y * y) + 18,
        )
        self.assertEqual(
            192 * D - 9,
            S**4 + 6 * S * S * t * t + t**4
            - 10 * S * S - 10 * t * t,
        )
        self.assertEqual(
            v * v,
            2 * S**4 - 5 * S * S + 48 * D + 4,
        )
        self.assertEqual(t * t, 5 - 3 * S * S + 2 * v)
        self.assertEqual(
            (4 * S * S - 5) ** 2 - 8 * v * v,
            -(384 * D + 7),
        )

        C = 48 * D + 4
        L = 384 * D + 7
        I = 24 * C + 25
        J = -720 * C + 250
        self.assertEqual(I, 3 * L + 100)
        self.assertEqual(J, -10 * (9 * L + 200))

    def test_small_grid(self):
        for a in range(0, 40):
            for b in range(0, 40):
                with self.subTest(a=a, b=b):
                    self.check_pair(a, b)

    def test_known_two_representation_level(self):
        self.check_pair(27, 42)
        self.check_pair(44, 4)
        self.assertEqual(B(27) + B(42), B(44) + B(4))

    def test_weierstrass_scaling(self):
        for D in (0, 1, 2, 194650, 20214242140):
            L = 384 * D + 7
            for u in (-7, -1, 0, 2, 11):
                y2 = (
                    Fraction(u**3)
                    - Fraction(3 * L + 100, 3) * u
                    + Fraction(10 * (9 * L + 200), 27)
                )
                lhs = 729 * y2
                rhs = (
                    (9 * u) ** 3
                    - 27 * (3 * L + 100) * (9 * u)
                    + 270 * (9 * L + 200)
                )
                self.assertEqual(lhs, rhs)


if __name__ == "__main__":
    unittest.main()
