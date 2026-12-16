#!/usr/bin/env python3
"""Pure-Python evaluation of the exact high-frequency periodic visibility limit."""
import math
import unittest


def adaptive_simpson(f, a, b, tol=1e-10, depth=20):
    fa, fb = f(a), f(b)
    m = (a + b) / 2.0
    fm = f(m)
    whole = (b - a) * (fa + 4.0 * fm + fb) / 6.0

    def recurse(a, b, fa, fm, fb, whole, tol, depth):
        m = (a + b) / 2.0
        lm, rm = (a + m) / 2.0, (m + b) / 2.0
        flm, frm = f(lm), f(rm)
        left = (m - a) * (fa + 4.0 * flm + fm) / 6.0
        right = (b - m) * (fm + 4.0 * frm + fb) / 6.0
        delta = left + right - whole
        if depth <= 0 or abs(delta) <= 15.0 * tol:
            return left + right + delta / 15.0
        return (recurse(a, m, fa, flm, fm, left, tol / 2.0, depth - 1)
                + recurse(m, b, fm, frm, fb, right, tol / 2.0, depth - 1))

    return recurse(a, b, fa, fm, fb, whole, tol, depth)


def delta_root(rho, mu):
    alpha = math.acos(mu / rho)
    upper = 2.0 * math.pi - 2.0 * alpha
    tan_alpha = math.tan(alpha)

    def equation(delta):
        return delta - math.sin(delta) + tan_alpha * (1.0 - math.cos(delta)) - 2.0 * math.pi

    lo, hi = 0.0, upper
    for _ in range(90):
        mid = (lo + hi) / 2.0
        if equation(mid) < 0.0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2.0


def visible_area_fraction(rho, mu):
    mu = abs(mu)
    if mu == 0.0:
        return 0.0
    if rho <= mu:
        return 1.0
    alpha = math.acos(mu / rho)
    delta = delta_root(rho, mu)
    weight = lambda t: math.sqrt(1.0 + rho * rho * math.cos(t) ** 2)
    numerator = adaptive_simpson(weight, alpha, alpha + delta, 1e-9)
    denominator = adaptive_simpson(weight, 0.0, 2.0 * math.pi, 1e-9)
    return numerator / denominator


def expected_limit(m):
    mu = abs(m)
    f = lambda rho: visible_area_fraction(rho, mu) * rho * math.exp(-rho * rho / 2.0)
    return adaptive_simpson(f, 0.0, 10.0, 1e-8, depth=25)


class PeriodicVisibilityLimitTests(unittest.TestCase):
    def test_delta_equation_and_interval(self):
        for rho, mu in ((1.1, 1.0), (1.5, 0.5), (3.0, 1.0), (5.0, 2.0)):
            alpha = math.acos(mu / rho)
            delta = delta_root(rho, mu)
            residual = delta - math.sin(delta) + math.tan(alpha) * (1.0 - math.cos(delta)) - 2.0 * math.pi
            self.assertLess(abs(residual), 1e-10)
            self.assertGreater(delta, 0.0)
            self.assertLess(delta, 2.0 * math.pi - 2.0 * alpha)

    def test_expected_limit_is_symmetric_in_slope(self):
        self.assertAlmostEqual(expected_limit(1.0), expected_limit(-1.0), places=10)

    def test_unit_slope_numeric_value(self):
        self.assertAlmostEqual(expected_limit(1.0), 0.7460135, delta=2e-6)

    def test_zero_slope_limit(self):
        self.assertEqual(expected_limit(0.0), 0.0)


if __name__ == "__main__":
    unittest.main(exit=False)
    for slope in (0.25, 0.5, 1.0, 2.0):
        print(f"m={slope:g}: limiting expected visible area fraction={expected_limit(slope):.10f}")
