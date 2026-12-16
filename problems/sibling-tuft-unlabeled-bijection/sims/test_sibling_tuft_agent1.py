from itertools import combinations
import random
import unittest
import networkx as nx
from exact_cap_lift_agent1 import verify
from chain_bijection_agent1 import verify as verify_chain


class SiblingTuftRegression(unittest.TestCase):
    def test_all_connected_graph_atlas_classes(self):
        rng = random.Random(274371)
        count = 0
        for graph in nx.graph_atlas_g():
            if graph and nx.is_connected(graph):
                verify(graph, rng)
                count += 1
        self.assertEqual(count, 996)

    def test_all_bounded_caps_on_small_atlas_classes(self):
        rng = random.Random(921325)
        count = 0
        for graph in nx.graph_atlas_g():
            degrees = sorted(dict(graph.degree()).values()) if graph else []
            is_star = len(graph) >= 3 and degrees == [1] * (len(graph) - 1) + [len(graph) - 1]
            if graph and nx.is_connected(graph) and 3 <= len(graph) <= 6 and not is_star:
                verify_chain(graph, rng, all_bounds=True)
                count += 1
        self.assertEqual(count, 137)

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
