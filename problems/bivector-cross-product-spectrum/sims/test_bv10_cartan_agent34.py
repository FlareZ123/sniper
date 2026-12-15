#!/usr/bin/env python3
"""Replay the exact certificate and check the four displayed comass witnesses."""
import runpy
import unittest
from pathlib import Path

SCRIPT = Path(__file__).with_name("bv10_cartan_agent34.py")
CERT = runpy.run_path(str(SCRIPT), run_name="bv10_certificate_replay")

# Independently restated oriented affine-plane line classes.
CLASSES = (
    ((0, 1, 2), (3, 4, 5), (6, 7, 8)),
    ((0, 3, 6), (1, 4, 7), (2, 5, 8)),
    ((0, 4, 8), (1, 5, 6), (2, 3, 7)),
    ((0, 5, 7), (1, 3, 8), (2, 4, 6)),
)

# Coefficient signs, nine vector-coordinate signs in group order, numerator.
WITNESSES = (
    ((1, -1, -1), (-1, -1, 1, -1, 1, 1, -1, 1, 1), -7),
    ((1, -1, 1), (-1, -1, 1, -1, -1, 1, -1, -1, 1), -7),
    ((1, 1, -1), (-1, -1, -1, -1, -1, -1, -1, -1, -1), -9),
    ((1, 1, 1), (-1, -1, 1, -1, 1, -1, -1, 1, 1), -7),
)


def permutation_sign(base, ordered):
    positions = [base.index(x) for x in ordered]
    inversions = sum(
        positions[i] > positions[j]
        for i in range(len(positions))
        for j in range(i + 1, len(positions))
    )
    return -1 if inversions % 2 else 1


def oriented_beta_coefficient(ordered_triple, coefficient_signs):
    value = 0
    target = set(ordered_triple)
    for sign, parallel_class in zip(coefficient_signs, CLASSES[:3]):
        for oriented_line in parallel_class:
            if set(oriented_line) == target:
                value += sign * permutation_sign(oriented_line, ordered_triple)
    return value


def witness_numerator(coefficient_signs, vector_signs):
    groups = CLASSES[3]
    total = 0
    for i in range(3):
        for j in range(3):
            for k in range(3):
                triple = (groups[0][i], groups[1][j], groups[2][k])
                total += (
                    oriented_beta_coefficient(triple, coefficient_signs)
                    * vector_signs[i]
                    * vector_signs[3 + j]
                    * vector_signs[6 + k]
                )
    return total


class TestBV10CartanCertificate(unittest.TestCase):
    def test_combinatorial_dimensions(self):
        self.assertEqual(len(CERT["P"]), 36)
        self.assertEqual(len(CERT["T"]), 84)
        self.assertEqual(len(CERT["Q"]), 126)

    def test_four_nonzero_parameters(self):
        CERT["branch_four"]()

    def test_three_nonzero_parameters(self):
        CERT["branch_three"]()

    def test_two_nonzero_parameters(self):
        CERT["branch_two"]()

    def test_displayed_equal_triple_witnesses(self):
        script_classes = tuple(tuple(tuple(line) for line in group) for group in CERT["CLASSES"])
        self.assertEqual(CLASSES, script_classes)
        for coefficient_signs, vector_signs, expected in WITNESSES:
            with self.subTest(coefficient_signs=coefficient_signs):
                self.assertEqual(
                    witness_numerator(coefficient_signs, vector_signs),
                    expected,
                )
                self.assertGreater(2 * expected * expected, 81)


if __name__ == "__main__":
    unittest.main(verbosity=2)
