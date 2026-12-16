#!/usr/bin/env python3
"""Exact exponent-support checks for clique-union J_D Newton simplices."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd
import unittest


def elementary_symmetric(values, count):
    return sum(_product(values[i] for i in subset)
               for subset in combinations(range(len(values)), count))


def _product(values):
    result = 1
    for value in values:
        result *= value
    return result


def j_polynomial(clique_sizes):
    t = len(clique_sizes)
    out = {}
    for selected in product(*(range(a + 1) for a in clique_sizes)):
        exponent = tuple(elementary_symmetric(selected, k)
                         for k in range(1, t + 1))
        coefficient = _product(comb(a, s) for a, s in zip(clique_sizes, selected))
        out[exponent] = out.get(exponent, 0) + coefficient
    return out


def edge_specialization(clique_sizes):
    t = len(clique_sizes)
    degree = max(clique_sizes)
    coefficients = [0] * (degree + 1)
    coefficients[0] = 1
    for a in clique_sizes:
        for k in range(a + 1):
            coefficients[k] += comb(a, k)
        coefficients[0] -= 1
    return coefficients


def simplex_vertices(clique_sizes):
    t = len(clique_sizes)
    ordered = sorted(clique_sizes)
    vertices = [(0,) * t]
    for j in range(1, t + 1):
        chosen = ordered[t - j:]
        coords = tuple(elementary_symmetric(chosen, k) if k <= j else 0
                       for k in range(1, t + 1))
        vertices.append(coords)
    return vertices


def full_elementary_vector(values):
    return tuple(elementary_symmetric(values, k) for k in range(1, len(values) + 1))


def size_gcd(values):
    result = 0
    for value in values:
        result = gcd(result, value)
    return result


class CliqueUnionSimplexTests(unittest.TestCase):
    def test_edge_specialization_formula(self):
        for sizes in ((1, 2), (1, 2, 3), (2, 4, 6), (3, 3, 3)):
            support = j_polynomial(sizes)
            expected = edge_specialization(sizes)
            actual = [support.get((k,) + (0,) * (len(sizes) - 1), 0)
                      for k in range(max(sizes) + 1)]
            self.assertEqual(actual, expected)

    def test_equal_size_specialization(self):
        for t in range(2, 6):
            for a in range(1, 6):
                coefficients = edge_specialization((a,) * t)
                expected = [t * comb(a, k) for k in range(a + 1)]
                expected[0] -= t - 1
                self.assertEqual(coefficients, expected)

    def test_vertices_occur_in_exact_support(self):
        for sizes in ((1, 2), (1, 2, 3), (1, 3, 5), (1, 2, 3, 4), (2, 3, 4, 5)):
            with self.subTest(sizes=sizes):
                support = j_polynomial(sizes)
                for vertex in simplex_vertices(sizes):
                    if vertex != (0,) * len(sizes):
                        self.assertGreater(support.get(vertex, 0), 0)

    def test_successive_vertex_first_coordinates_are_clique_sizes(self):
        for sizes in ((1, 2, 3), (1, 2, 3, 4), (2, 3, 5, 7)):
            vertices = simplex_vertices(sizes)
            increments = [vertices[j][0] - vertices[j - 1][0]
                          for j in range(1, len(vertices))]
            self.assertEqual(increments, list(reversed(sorted(sizes))))

    def test_power_of_two_gcd_gives_power_of_two_face_content(self):
        for sizes in ((2, 2), (2, 4, 6), (4, 8, 12), (2, 6, 10, 14)):
            g = size_gcd(sizes)
            h = size_gcd(full_elementary_vector(sizes))
            self.assertEqual(g & (g - 1), 0)
            self.assertEqual(h & (h - 1), 0)

    def test_upper_edge_has_only_empty_and_full_subset(self):
        for sizes in ((1, 2, 3), (2, 4, 6), (2, 2, 2), (1, 3, 5, 7)):
            full = full_elementary_vector(sizes)
            first = full[0]
            for selected in product(*(range(a + 1) for a in sizes)):
                point = full_elementary_vector(selected)
                on_edge = all(point[k] * first == point[0] * full[k]
                              for k in range(len(sizes)))
                if on_edge:
                    self.assertTrue(all(x == 0 for x in selected)
                                    or tuple(selected) == tuple(sizes))

    def test_coprime_sizes_force_integral_scale(self):
        for sizes in ((1, 2, 3), (1, 3, 5), (2, 3, 5, 7)):
            self.assertEqual(size_gcd(sizes), 1)
            # If lambda*a_i are all integers, the denominator of lambda
            # must divide every a_i and hence must be 1.
            for denominator in range(2, 12):
                for numerator in range(1, denominator):
                    lam = Fraction(numerator, denominator)
                    self.assertTrue(any((lam * a).denominator != 1 for a in sizes))


if __name__ == "__main__":
    unittest.main()
