"""Exact Q(sqrt(2)) regression for the published curvature expansion."""
from dataclasses import dataclass
from fractions import Fraction
import unittest

@dataclass(frozen=True)
class Qsqrt2:
    a: Fraction = Fraction(0)
    b: Fraction = Fraction(0)

    def __init__(self, a=0, b=0):
        object.__setattr__(self, "a", Fraction(a))
        object.__setattr__(self, "b", Fraction(b))

    def __add__(self, other):
        other = as_qsqrt2(other)
        return Qsqrt2(self.a + other.a, self.b + other.b)
    __radd__ = __add__

    def __neg__(self):
        return Qsqrt2(-self.a, -self.b)

    def __sub__(self, other):
        return self + (-as_qsqrt2(other))

    def __rsub__(self, other):
        return as_qsqrt2(other) - self

    def __mul__(self, other):
        other = as_qsqrt2(other)
        return Qsqrt2(self.a * other.a + 2 * self.b * other.b,
                      self.a * other.b + self.b * other.a)
    __rmul__ = __mul__

    def __truediv__(self, other):
        other = as_qsqrt2(other)
        norm = other.a * other.a - 2 * other.b * other.b
        if norm == 0:
            raise ZeroDivisionError
        return self * Qsqrt2(other.a / norm, -other.b / norm)

    def __pow__(self, n):
        if n < 0:
            return Qsqrt2(1) / (self ** (-n))
        out, base = Qsqrt2(1), self
        while n:
            if n & 1:
                out = out * base
            base = base * base
            n >>= 1
        return out

    def __eq__(self, other):
        other = as_qsqrt2(other)
        return self.a == other.a and self.b == other.b


def as_qsqrt2(value):
    return value if isinstance(value, Qsqrt2) else Qsqrt2(value)


class CurvatureCoefficientTests(unittest.TestCase):
    def test_curvature_root_and_slope(self):
        u = Qsqrt2(2, -1)  # kappa_0 = 2 - sqrt(2)
        one = Qsqrt2(1)
        c = 2 - (u / (one - u)) ** 2
        cp = -2 * u / (one - u) ** 3
        self.assertEqual(c, Qsqrt2(0))
        self.assertEqual(u / (one - u), Qsqrt2(0, 1))
        self.assertEqual(cp, Qsqrt2(-8, -6))

    def test_next_cut_coefficient_and_transition_shift(self):
        u = Qsqrt2(2, -1)
        d = 2 * (u**3 - 12*u**2 + 12*u - 4) / (u - 1)**3
        cp = -2 * u / (1 - u)**3
        self.assertEqual(d, Qsqrt2(8, 12))
        self.assertEqual(-d / cp, Qsqrt2(10, -6))

    def test_curvature_decreases_through_the_root(self):
        cp = Qsqrt2(-8, -6)
        self.assertLess(float(cp.a), 0.0)
        self.assertLess(float(cp.b), 0.0)


if __name__ == "__main__":
    unittest.main(verbosity=2)
