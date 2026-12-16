#!/usr/bin/env python3
"""Exact regression for regular-graph factor sharing in cograph joins."""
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


def graph_polynomial(n, edges):
    adjacency = [0] * n
    for a, b in edges:
        adjacency[a] |= 1 << b
        adjacency[b] |= 1 << a
    out = defaultdict(int)
    for subset in range(1 << n):
        size = subset.bit_count()
        twice_edges = sum((adjacency[v] & subset).bit_count()
                          for v in range(n) if subset >> v & 1)
        out[size, twice_edges // 2] += 1
    return dict(out)


def multiply_polynomials(left, right):
    out = defaultdict(int)
    for (a, e), x in left.items():
        for (b, f), y in right.items():
            out[a + b, e + f] += x * y
    return dict(out)


def polynomial_power(poly, exponent):
    out = {(0, 0): 1}
    for _ in range(exponent):
        out = multiply_polynomials(out, poly)
    return out


def join_polynomial(r, d, base_polynomial):
    independent_size = 2 * r - d
    out = defaultdict(int)
    for (b, e), multiplicity in base_polynomial.items():
        for a in range(independent_size + 1):
            out[a + b, e + a * b] += multiplicity * comb(independent_size, a)
    return dict(out)


def recover_base_polynomial(r, d, joined):
    independent_size = 2 * r - d
    recovered = {}
    for k in range(2 * r + 1):
        row = {e: c for (degree, e), c in joined.items() if degree == k}
        for j in range(1, min(independent_size, k) + 1):
            b = k - j
            for e, coefficient in recovered[b].items():
                row[e + j * b] = row.get(e + j * b, 0) - comb(independent_size, j) * coefficient
        recovered[k] = {e: c for e, c in row.items() if c}
    return {(k, e): c for k, row in recovered.items() for e, c in row.items()}


def evaluate_at_factor_root(poly, r):
    out = defaultdict(int)
    for (k, e), coefficient in poly.items():
        out[e - r * k] += coefficient * (-1 if k % 2 else 1)
    return {exponent: coefficient for exponent, coefficient in out.items()
            if coefficient}


def reciprocal_holds(poly, r, d):
    signed = {(b, e): ((-1) ** b) * count for (b, e), count in poly.items()}
    for (b, e), coefficient in signed.items():
        if signed.get((2 * r - b, d * r + e - d * b), 0) != coefficient:
            return False
    return True


def complete_graph_4():
    return graph_polynomial(4, [(a, b) for a in range(4) for b in range(a + 1, 4)])


def complete_bipartite_33():
    return graph_polynomial(6, [(a, b) for a in range(3) for b in range(3, 6)])


def two_k4():
    edges = []
    for offset in (0, 4):
        edges.extend((offset + a, offset + b)
                     for a in range(4) for b in range(a + 1, 4))
    return graph_polynomial(8, edges)


class RegularFactorFamilyTests(unittest.TestCase):
    def test_clique_factor_for_r_1_through_12(self):
        for r in range(1, 13):
            with self.subTest(r=r):
                self.assertEqual(evaluate_at_factor_root(clique_polynomial(r), r), {})

    def test_matching_join_for_r_1_through_12(self):
        for r in range(1, 13):
            with self.subTest(r=r):
                base = matching_subset_types(r)
                self.assertTrue(reciprocal_holds(base, r, 1))
                joined = join_polynomial(r, 1, base)
                self.assertEqual(evaluate_at_factor_root(joined, r), {})

    def test_other_odd_regular_cograph_bases(self):
        examples = [(3, 3, complete_bipartite_33()),
                    (4, 3, two_k4())]
        for r, d, base in examples:
            with self.subTest(r=r, d=d):
                self.assertTrue(reciprocal_holds(base, r, d))
                joined = join_polynomial(r, d, base)
                self.assertEqual(evaluate_at_factor_root(joined, r), {})
                self.assertEqual(max(k for k, _ in joined), 4 * r - d)

    def test_independent_side_transform_is_injective_on_examples(self):
        for r in range(1, 7):
            base = matching_subset_types(r)
            joined = join_polynomial(r, 1, base)
            self.assertEqual(recover_base_polynomial(r, 1, joined), base)
        k33 = complete_bipartite_33()
        self.assertEqual(recover_base_polynomial(3, 3, join_polynomial(3, 3, k33)), k33)

    def test_two_no_universal_cographs_share_factor_but_not_P(self):
        k4 = complete_graph_4()
        k33 = complete_bipartite_33()
        base_h = polynomial_power(k4, 3)       # 3 K4
        base_j = polynomial_power(k33, 2)      # 2 K3,3
        self.assertEqual(base_h[3, 0], 64)
        self.assertEqual(base_j[3, 0], 76)
        h = join_polynomial(6, 3, base_h)
        j = join_polynomial(6, 3, base_j)
        self.assertEqual(evaluate_at_factor_root(h, 6), {})
        self.assertEqual(evaluate_at_factor_root(j, 6), {})
        self.assertEqual(h[3, 0] - j[3, 0], -12)

    def test_r2_matching_join_has_14_edges(self):
        joined = join_polynomial(2, 1, matching_subset_types(2))
        self.assertEqual(joined[7, 14], 1)


if __name__ == "__main__":
    unittest.main()
