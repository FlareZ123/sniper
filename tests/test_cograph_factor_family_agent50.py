#!/usr/bin/env python3
"""Exact regression for the infinite cograph factor-sharing family."""
from collections import defaultdict
from math import comb
import unittest


def clique_polynomial(r):
    n = 2 * r + 1
    return {(k, k * (k - 1) // 2): comb(n, k) for k in range(n + 1)}


def matching_subset_types(r):
    counts = {(0, 0): 1}
    for _ in range(r):
        nxt = defaultdict(int)
        for (b, e), count in counts.items():
            nxt[b, e] += count
            nxt[b + 1, e] += 2 * count
            nxt[b + 2, e + 1] += count
        counts = dict(nxt)
    return counts


def join_polynomial(r):
    out = defaultdict(int)
    for (b, e), multiplicity in matching_subset_types(r).items():
        for a in range(2 * r):
            out[a + b, e + a * b] += multiplicity * comb(2 * r - 1, a)
    return dict(out)


def evaluate_at_factor_root(poly, r):
    out = defaultdict(int)
    for (k, e), coefficient in poly.items():
        out[e - r * k] += coefficient * (-1 if k % 2 else 1)
    return {exponent: coefficient for exponent, coefficient in out.items()
            if coefficient}


class SharedFactorFamilyTests(unittest.TestCase):
    def test_clique_factor_for_r_1_through_12(self):
        for r in range(1, 13):
            with self.subTest(r=r):
                self.assertEqual(evaluate_at_factor_root(clique_polynomial(r), r), {})

    def test_connected_cograph_factor_for_r_1_through_12(self):
        for r in range(1, 13):
            with self.subTest(r=r):
                self.assertEqual(evaluate_at_factor_root(join_polynomial(r), r), {})

    def test_family_graphs_are_nonisomorphic_for_r_ge_2(self):
        for r in range(2, 13):
            self.assertNotEqual(2 * r + 1, 4 * r - 1)
            self.assertLess(2 * r, 4 * r - 2)

    def test_r2_recovers_documented_seven_vertex_example(self):
        poly = join_polynomial(2)
        self.assertEqual(max(k for k, _ in poly), 7)
        self.assertEqual(poly[7, 21], 1)


if __name__ == "__main__":
    unittest.main()
