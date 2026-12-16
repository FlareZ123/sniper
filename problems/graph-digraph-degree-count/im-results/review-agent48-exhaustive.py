#!/usr/bin/env python3
"""Independent exact check of the graph/digraph counting inequality.

Enumerates every loopless simple digraph and every simple undirected graph
for n <= 5. It checks
    2^n D(d) <= 5^n prod_i max(1,d_i) G(d)^2
using integer arithmetic, for every even-sum balanced digraph degree vector.
This is finite corroboration only; it is not used in the proof.
"""
from collections import Counter
from itertools import combinations
from math import prod


def digraph_counts(n):
    arcs = [(u, v) for u in range(n) for v in range(n) if u != v]
    counts = Counter()
    for mask in range(1 << len(arcs)):
        out = [0] * n
        incoming = [0] * n
        bits = mask
        while bits:
            lsb = bits & -bits
            u, v = arcs[lsb.bit_length() - 1]
            out[u] += 1
            incoming[v] += 1
            bits ^= lsb
        if out == incoming and sum(out) % 2 == 0:
            counts[tuple(out)] += 1
    return counts


def graph_counts(n):
    edges = list(combinations(range(n), 2))
    counts = Counter()
    for mask in range(1 << len(edges)):
        degree = [0] * n
        bits = mask
        while bits:
            lsb = bits & -bits
            u, v = edges[lsb.bit_length() - 1]
            degree[u] += 1
            degree[v] += 1
            bits ^= lsb
        counts[tuple(degree)] += 1
    return counts


def main():
    for n in range(1, 6):
        digraphs = digraph_counts(n)
        graphs = graph_counts(n)
        for degree, d_count in digraphs.items():
            g_count = graphs[degree]
            assert g_count > 0, (n, degree, d_count)
            lhs = d_count * (2 ** n)
            rhs = (5 ** n) * prod(max(1, x) for x in degree) * (g_count ** 2)
            assert lhs <= rhs, (n, degree, d_count, g_count, lhs, rhs)
        print(
            f"n={n}: {len(digraphs)} even-sum degree vectors, "
            f"{sum(digraphs.values())} balanced digraphs; all checks pass"
        )


if __name__ == "__main__":
    main()
