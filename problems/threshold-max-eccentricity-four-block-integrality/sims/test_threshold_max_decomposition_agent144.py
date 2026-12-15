#!/usr/bin/env python3
"""Finite entrywise replay of the MAX-criterion universal-vertex decomposition.

Checks E_MAX(G) = (J_t - I_t) direct-sum 2 A(complement(H)) for every
connected threshold creation sequence through order 10. This is finite
corroboration only; the general proof is in the accompanying research note.
"""
from itertools import product
import unittest


def adjacency(bits):
    n = len(bits) + 1
    a = [[0] * n for _ in range(n)]
    for v, bit in enumerate(bits, 1):
        if bit:
            for u in range(v):
                a[u][v] = a[v][u] = 1
    return a


def connected(a):
    seen = {0}
    stack = [0]
    while stack:
        u = stack.pop()
        for v, edge in enumerate(a[u]):
            if edge and v not in seen:
                seen.add(v)
                stack.append(v)
    return len(seen) == len(a)


def eccentricities(a):
    n = len(a)
    result = []
    for source in range(n):
        dist = [None] * n
        dist[source] = 0
        queue = [source]
        for u in queue:
            for v, edge in enumerate(a[u]):
                if edge and dist[v] is None:
                    dist[v] = dist[u] + 1
                    queue.append(v)
        if any(value is None for value in dist):
            raise ValueError("graph must be connected")
        result.append(max(dist))
    return result


def check_decomposition(a):
    n = len(a)
    ecc = eccentricities(a)
    universal = [u for u in range(n) if sum(a[u]) == n - 1]
    prefix = [u for u in range(n) if u not in universal]
    order = universal + prefix

    actual = [[0] * n for _ in range(n)]
    for u in range(n):
        for v in range(n):
            if u == v:
                continue
            distance = 1 if a[u][v] else 2
            if distance == max(ecc[u], ecc[v]):
                actual[order.index(u)][order.index(v)] = distance

    t = len(universal)
    expected = [[0] * n for _ in range(n)]
    for i in range(t):
        for j in range(t):
            if i != j:
                expected[i][j] = 1
    for i, u in enumerate(prefix):
        for j, v in enumerate(prefix):
            if i != j and not a[u][v]:
                expected[t + i][t + j] = 2
    return actual == expected


class MaxThresholdDecomposition(unittest.TestCase):
    def test_all_connected_creation_sequences_through_order_10(self):
        checked = 0
        for n in range(1, 11):
            for bits in product((0, 1), repeat=n - 1):
                a = adjacency(bits)
                if connected(a):
                    self.assertTrue(check_decomposition(a), (n, bits))
                    checked += 1
        self.assertEqual(checked, 512)


if __name__ == "__main__":
    unittest.main(verbosity=2)
