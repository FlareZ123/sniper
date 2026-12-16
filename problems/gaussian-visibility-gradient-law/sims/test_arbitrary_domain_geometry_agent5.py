#!/usr/bin/env python3
"""Exact geometric regressions for the arbitrary-domain blocker reduction.

These tests validate cube erosion and the denominator sandwich only; they do
not prove the stochastic or ergodic theorem.
"""
from fractions import Fraction
import itertools
import unittest


def segment_stays_in_cube(side, point, velocity, time):
    return all(0 <= point[i] + time * velocity[i] <= side for i in range(len(point)))


class ArbitraryDomainGeometryTests(unittest.TestCase):
    def test_eroded_cube_contains_every_short_segment(self):
        for dimension in range(1, 5):
            for margin in (1, 2, 3):
                for side in (4 * margin + 1, 4 * margin + 5):
                    coords = (2 * margin, side - 2 * margin)
                    for point in itertools.product(coords, repeat=dimension):
                        for velocity in itertools.product((-margin, 0, margin), repeat=dimension):
                            for time in map(Fraction, (0, 1, 2)):
                                self.assertTrue(
                                    segment_stays_in_cube(side, point, velocity, time),
                                    (dimension, margin, side, point, velocity, time),
                                )

    def test_eroded_volume_ratio_tends_to_one(self):
        for dimension in range(1, 6):
            for margin in (1, 2, 5):
                ratios = [
                    Fraction((side - 4 * margin) ** dimension, side ** dimension)
                    for side in (100 * margin, 1000 * margin, 10000 * margin)
                ]
                self.assertEqual(sorted(ratios), ratios)
                self.assertLess(ratios[0], ratios[1])
                self.assertLess(ratios[1], ratios[2])
                self.assertLess(Fraction(1) - ratios[2], Fraction(1, 10))

    def test_inscribed_circumscribed_area_sandwich(self):
        for blocked, area_d, area_c in (
            (Fraction(1, 7), Fraction(2, 3), Fraction(5, 6)),
            (Fraction(3, 11), Fraction(7, 9), Fraction(8, 9)),
            (Fraction(1, 13), Fraction(1, 2), Fraction(1)),
        ):
            self.assertLessEqual(blocked, area_d)
            self.assertLessEqual(area_d, area_c)
            self.assertLessEqual(blocked / area_c, blocked / area_d)


if __name__ == "__main__":
    unittest.main()
