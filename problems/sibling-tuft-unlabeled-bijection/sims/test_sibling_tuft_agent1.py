"""Regression tests for the explicit sibling/tuft and twin bijections.

The mathematical proof is in results/chain-bijection-agent1.md and
results/twin-bijection-agent1.md. These tests exercise exact maps, inverse,
relabeling invariance, and reduction preservation on all connected atlas
classes and a reproducible random sample; they are not a proof of novelty.
"""
from itertools import combinations
import random
import unittest

import networkx as nx

from exact_cap_lift_agent1 import verify


class SiblingTuftRegression(unittest.TestCase):
    def test_all_connected_graph_atlas_classes(self):
        rng = random.Random(274371)
        count = 0
        for graph in nx.graph_atlas_g():
            if graph and nx.is_connected(graph):
                verify(graph, rng)
                count += 1
        self.assertEqual(count, 996)

    def test_seeded_random_connected_graphs_through_order_25(self):
        rng = random.Random(274371)
        for _ in range(200):
            n = rng.randrange(3, 26)
            graph = nx.random_labeled_tree(n, seed=rng.randrange(2**32))
            density = rng.choice([0.0, 0.03, 0.1, 0.25, 0.5, 0.9])
            for u, v in combinations(graph, 2):
                if rng.random() < density:
                    graph.add_edge(u, v)
            self.assertTrue(nx.is_connected(graph))
            verify(graph, rng)


if __name__ == "__main__":
    unittest.main()
