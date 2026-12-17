#!/usr/bin/env python3
"""Regressions for cube erosion and the squared-exponential blocker bound.

These tests check geometry and covariance formulas, not the stochastic proof.
"""
from fractions import Fraction
import itertools
import math
import unittest


def segment_stays_in_cube(side, point, velocity, time):
    return all(0 <= point[i] + time * velocity[i] <= side for i in range(len(point)))


def covariance_terms(t):
    a = 1.0 - math.exp(-t * t / 2.0)
    b = 1.0 - math.exp(-2.0 * t * t)
    return a, b, b * (4.0 * a - b)


class ArbitraryDomainGeometryTests(unittest.TestCase):
    def test_eroded_cube_contains_every_short_segment(self):
        for dimension in range(1, 5):
            for margin in (1, 2, 3):
                for side in (4 * margin + 1, 4 * margin + 5):
                    coords = (2 * margin, side - 2 * margin)
                    for point in itertools.product(coords, repeat=dimension):
                        for velocity in itertools.product((-margin, 0, margin), repeat=dimension):
                            for time in map(Fraction, (0, 1, 2)):
                                self.assertTrue(segment_stays_in_cube(side, point, velocity, time))

    def test_eroded_volume_ratio_tends_to_one(self):
        for dimension in range(1, 6):
            for margin in (1, 2, 5):
                ratios = [
                    Fraction((side - 4 * margin) ** dimension, side ** dimension)
                    for side in (100 * margin, 1000 * margin, 10000 * margin)
                ]
                self.assertEqual(sorted(ratios), ratios)
                self.assertLess(Fraction(1) - ratios[-1], Fraction(1, 10))

    def test_inscribed_circumscribed_area_sandwich(self):
        for blocked, area_d, area_c in (
            (Fraction(1, 7), Fraction(2, 3), Fraction(5, 6)),
            (Fraction(3, 11), Fraction(7, 9), Fraction(8, 9)),
            (Fraction(1, 13), Fraction(1, 2), Fraction(1)),
        ):
            self.assertLessEqual(blocked, area_d)
            self.assertLessEqual(area_d, area_c)
            self.assertLessEqual(blocked / area_c, blocked / area_d)

    def test_squared_exponential_determinant_lower_bound(self):
        for r in range(1, 8):
            a_min = 1.0 - math.exp(-1.0 / (2.0 * r * r))
            b_min = 1.0 - math.exp(-2.0 / (r * r))
            d_min = b_min * (4.0 * a_min - b_min)
            self.assertGreater(d_min, 0.0)
            for j in range(101):
                t = 1.0 / r + (r - 1.0 / r) * j / 100.0
                a, b, det = covariance_terms(t)
                self.assertGreater(a, 0.0)
                self.assertGreater(b, 0.0)
                self.assertGreaterEqual(det + 1e-14, d_min)
                self.assertLessEqual(2.0 * a + 2.0 * b, 4.0 + 1e-14)

    def test_common_blocker_rectangle_for_all_slopes(self):
        for r in range(1, 8):
            for m in (-r, -r / 2.0, 0.0, r / 2.0, r):
                for x1 in (r + 1.01, r + 1.99):
                    for x2 in (-2 * r - 1.99, -2 * r - 1.01):
                        self.assertGreater(x1, m)
                        self.assertLess(x2, 2.0 * m)


if __name__ == "__main__":
    unittest.main()
