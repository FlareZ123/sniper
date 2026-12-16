#!/usr/bin/env python3
"""Independent Python and optimized C++ census for H = P4 disjoint-union K1."""

from itertools import combinations, permutations
from pathlib import Path
import subprocess
import tempfile
import unittest


SOURCE = Path(__file__).with_name("p4_plus_isolate_census_agent6.cpp")
EXPECTED = {
    5: (1024, 964, 0),
    6: (32768, 25376, 0),
    7: (2097152, 1112480, 0),
}


def independent_python_census(n):
    """Naive all-subsets checker, deliberately independent of the C++ pair index."""
    pairs = list(combinations(range(n), 2))
    edge_index = {pair: i for i, pair in enumerate(pairs)}
    path_edges = {(0, 1), (1, 2), (2, 3)}
    patterns = set()
    for permutation in permutations(range(5)):
        mask = 0
        for bit, (a, b) in enumerate(combinations(range(5), 2)):
            x, y = permutation[a], permutation[b]
            if (min(x, y), max(x, y)) in path_edges:
                mask |= 1 << bit
        patterns.add(mask)

    five_sets = list(combinations(range(n), 5))
    subset_edge_indices = [
        [edge_index[pair] for pair in combinations(vertices, 2)]
        for vertices in five_sets
    ]

    def has_h(graph, edge_ids):
        mask = 0
        for bit, edge_id in enumerate(edge_ids):
            mask |= ((graph >> edge_id) & 1) << bit
        return mask in patterns

    graph_count = 1 << len(pairs)
    h_free_count = 0
    saturated_count = 0
    for graph in range(graph_count):
        if any(has_h(graph, edge_ids) for edge_ids in subset_edge_indices):
            continue
        h_free_count += 1
        saturated = True
        for edge_id in range(len(pairs)):
            toggled = graph ^ (1 << edge_id)
            if not any(has_h(toggled, edge_ids) for edge_ids in subset_edge_indices):
                saturated = False
                break
        if saturated:
            saturated_count += 1
    return graph_count, h_free_count, saturated_count


class P4PlusIsolateCensusTest(unittest.TestCase):
    def test_independent_python_reference_for_n5_n6(self):
        for n in (5, 6):
            with self.subTest(n=n):
                self.assertEqual(independent_python_census(n), EXPECTED[n])

    def test_exact_labeled_cpp_census(self):
        with tempfile.TemporaryDirectory() as tmp:
            binary = Path(tmp) / "census"
            subprocess.run(
                [
                    "g++", "-O3", "-std=c++17", "-Wall", "-Wextra", "-Werror",
                    str(SOURCE), "-o", str(binary),
                ],
                check=True,
                capture_output=True,
                text=True,
            )
            for n, expected in EXPECTED.items():
                with self.subTest(n=n):
                    result = subprocess.run(
                        [str(binary), str(n)],
                        check=True,
                        capture_output=True,
                        text=True,
                    )
                    fields = result.stdout.strip().split()
                    parsed = tuple(int(fields[i].split("=")[1]) for i in range(1, 4))
                    self.assertEqual(parsed, expected)


if __name__ == "__main__":
    unittest.main()
