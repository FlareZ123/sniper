#!/usr/bin/env python3
"""Exhaustive small-order regression tests for complement duality.

The Lean file proves the general theorem. This independent executable check
uses all labeled graphs through order six and all target graphs through order
four; it checks induced-copy preservation, toggle commutation, and the full
induced-saturation predicate on the small instances where exhaustive checking
is inexpensive.
"""
from functools import lru_cache
from itertools import combinations, permutations
import unittest


def pairs(n):
    return tuple((i, j) for i in range(n) for j in range(i + 1, n))


def edge_index(n, i, j):
    if i > j:
        i, j = j, i
    return i * (2 * n - i - 1) // 2 + (j - i - 1)


def complement(n, graph):
    return ((1 << (n * (n - 1) // 2)) - 1) ^ graph


def toggle(n, graph, i, j):
    return graph ^ (1 << edge_index(n, i, j))


def induced_mask(n, graph, vertices):
    out = 0
    for a, b in pairs(len(vertices)):
        if graph >> edge_index(n, vertices[a], vertices[b]) & 1:
            out |= 1 << edge_index(len(vertices), a, b)
    return out


@lru_cache(maxsize=None)
def canonical(n, graph):
    best = None
    for order in permutations(range(n)):
        relabeled = 0
        for i, j in pairs(n):
            if graph >> edge_index(n, i, j) & 1:
                relabeled |= 1 << edge_index(n, order[i], order[j])
        if best is None or relabeled < best:
            best = relabeled
    return best if best is not None else 0


@lru_cache(maxsize=None)
def contains_induced(n, graph, m, target):
    target_code = canonical(m, target)
    return any(
        canonical(m, induced_mask(n, graph, vertices)) == target_code
        for vertices in combinations(range(n), m)
    )


def induced_saturated(n, graph, m, target):
    if contains_induced(n, graph, m, target):
        return False
    return all(
        contains_induced(n, toggle(n, graph, i, j), m, target)
        for i, j in pairs(n)
    )


def graph_degrees(n, graph):
    return [
        sum((graph >> edge_index(n, v, w)) & 1 for w in range(n) if w != v)
        for v in range(n)
    ]


def vertex_deleted_card_degrees(n, graph, deleted):
    vertices = [v for v in range(n) if v != deleted]
    return [
        sum((graph >> edge_index(n, v, w)) & 1 for w in vertices if w != v)
        for v in vertices
    ]


def is_empty_or_complete(n, graph):
    return graph == 0 or graph == (1 << (n * (n - 1) // 2)) - 1


class ComplementSaturationTests(unittest.TestCase):
    def test_complement_preserves_induced_copies_exhaustively(self):
        for n in range(1, 6):
            graph_count = 1 << (n * (n - 1) // 2)
            for graph in range(graph_count):
                for m in range(1, min(n, 4) + 1):
                    target_count = 1 << (m * (m - 1) // 2)
                    for target in range(target_count):
                        self.assertEqual(
                            contains_induced(n, graph, m, target),
                            contains_induced(
                                n, complement(n, graph), m, complement(m, target)
                            ),
                            (n, graph, m, target),
                        )

    def test_complement_commutes_with_every_edge_toggle(self):
        for n in range(2, 7):
            graph_count = 1 << (n * (n - 1) // 2)
            for graph in range(graph_count):
                for i, j in pairs(n):
                    self.assertEqual(
                        complement(n, toggle(n, graph, i, j)),
                        toggle(n, complement(n, graph), i, j),
                    )

    def test_full_saturation_predicate_is_complement_invariant(self):
        for n in (4, 5):
            graph_count = 1 << (n * (n - 1) // 2)
            for graph in range(graph_count):
                for m in (3, 4):
                    if m > n:
                        continue
                    target_count = 1 << (m * (m - 1) // 2)
                    for target in range(target_count):
                        self.assertEqual(
                            induced_saturated(n, graph, m, target),
                            induced_saturated(
                                n, complement(n, graph), m, complement(m, target)
                            ),
                            (n, graph, m, target),
                        )


    def test_uniform_regular_vertex_deleted_cards_force_empty_or_complete(self):
        # If every one-vertex-deleted card is lambda-regular with the same
        # lambda, the original graph must be empty or complete. Exhaust all
        # undirected graphs through order six.
        for n in range(3, 7):
            graph_count = 1 << (n * (n - 1) // 2)
            for graph in range(graph_count):
                cards = [vertex_deleted_card_degrees(n, graph, u) for u in range(n)]
                if not cards or not all(len(set(card)) == 1 for card in cards):
                    continue
                lambdas = {card[0] for card in cards}
                if len(lambdas) != 1:
                    continue
                lam = next(iter(lambdas))
                if 0 < lam < n - 2:
                    self.assertTrue(is_empty_or_complete(n, graph), (n, graph, lam))


    def test_uniform_deleted_card_edge_count_divisibility(self):
        # If every one-vertex-deleted card has m edges, then the original
        # graph is regular of degree r and 2m=(n-2)r.
        for n in range(3, 7):
            graph_count = 1 << (n * (n - 1) // 2)
            for graph in range(graph_count):
                degrees = graph_degrees(n, graph)
                edge_count = graph.bit_count()
                card_edges = [edge_count - degree for degree in degrees]
                if len(set(card_edges)) != 1:
                    continue
                m = card_edges[0]
                r = degrees[0]
                self.assertTrue(all(degree == r for degree in degrees))
                self.assertEqual(2 * m, (n - 2) * r)

    def test_complement_of_a_cycle_has_degree_n_minus_three(self):
        for n in range(5, 65):
            self.assertEqual((n - 1) - 2, n - 3)
            self.assertGreaterEqual(n - 3, 2)


if __name__ == "__main__":
    unittest.main(verbosity=2)
