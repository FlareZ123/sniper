"""Finite checks for the multipartite hypotheses in Erdős Problem 567.

This checks the finite partition reductions only. The uniform Ramsey formula
is proved analytically in the accompanying README using Tutte-Berge.
"""
from itertools import permutations
import unittest


def partitions(n, minimum=1):
    if n == 0:
        yield ()
        return
    for first in range(minimum, n + 1):
        for tail in partitions(n - first, first):
            yield (first,) + tail


def subset_sum(parts, target):
    reachable = {0}
    for size in parts:
        reachable |= {x + size for x in tuple(reachable)}
    return target in reachable


def contains_h5_in_k5_minus_edge():
    h5_edges = {
        (0, 1), (1, 2), (2, 3), (3, 4), (0, 4), (0, 2), (1, 3)
    }
    host_edges = {
        (i, j) for i in range(5) for j in range(i + 1, 5)
        if (i, j) != (0, 1)
    }
    for image in permutations(range(5)):
        if all(tuple(sorted((image[u], image[v]))) in host_edges
               for u, v in h5_edges):
            return True
    return False


class MultipartitePropertyTests(unittest.TestCase):
    def test_h5_five_vertices_at_least_four_parts(self):
        profiles = [p for p in partitions(5) if len(p) >= 4]
        self.assertEqual(profiles, [(1, 1, 1, 1, 1), (1, 1, 1, 2)])
        self.assertTrue(contains_h5_in_k5_minus_edge())

    def test_k33_six_vertices_at_least_four_parts(self):
        profiles = [p for p in partitions(6) if len(p) >= 4]
        self.assertEqual(len(profiles), 4)
        for profile in profiles:
            self.assertTrue(subset_sum(profile, 3), profile)

    def test_cube_eight_vertices_at_least_five_parts(self):
        profiles = [p for p in partitions(8) if len(p) >= 5]
        self.assertEqual(len(profiles), 7)
        for profile in profiles:
            self.assertTrue(subset_sum(profile, 4), profile)

    def test_matching_formulas(self):
        parameters = {
            "H5": ((5, 2), lambda n: max(n + 4, 2 * n + 2)),
            "K33": ((6, 3), lambda n: max(n + 5, 2 * n + 2)),
            "Q3": ((8, 4), lambda n: max(n + 7, 2 * n + 3)),
        }
        for (v, alpha), expected in parameters.values():
            tau = v - alpha
            for n in range(1, 101):
                self.assertEqual(
                    max(v + n - 1, 2 * n + tau - 1), expected(n)
                )


if __name__ == "__main__":
    unittest.main(verbosity=2)
