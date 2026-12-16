#!/usr/bin/env python3
"""Exhaustive perfect-planarizing-matching search for G(m,s).

Requires NetworkX. For cubic G(m,s), this checks every perfect matching and
tests whether the simple underlying graph of the contraction is planar.
Theorem 16's exact necessary matching hypothesis must be checked before
using a negative search result to infer non-stringness.
"""
import argparse
from itertools import count

import networkx as nx


def make_graph(m, s):
    graph = nx.Graph()
    for i in range(m):
        graph.add_edge(("e", i), ("o", i))
        graph.add_edge(("o", i), ("e", (i + 1) % m))
        graph.add_edge(("e", i), ("o", (i + s) % m))
    return graph


def contract_matching(graph, matching):
    representative = {vertex: vertex for vertex in graph}
    for u, v in matching:
        representative[v] = u

    quotient = nx.Graph()
    quotient.add_nodes_from(set(representative.values()))
    for u, v in graph.edges:
        a, b = representative[u], representative[v]
        if a != b:
            quotient.add_edge(a, b)
    return quotient


def search(m, s):
    graph = make_graph(m, s)
    adjacency = {v: tuple(sorted(graph.neighbors(v))) for v in graph}
    vertices = tuple(sorted(graph.nodes))
    tested = 0
    found = None

    def visit(remaining, matching):
        nonlocal tested, found
        if found is not None:
            return
        if not remaining:
            tested += 1
            quotient = contract_matching(graph, matching)
            if nx.check_planarity(quotient)[0]:
                found = list(matching)
            return

        vertex = remaining[0]
        later = set(remaining[1:])
        for neighbor in adjacency[vertex]:
            if neighbor in later:
                next_remaining = tuple(
                    item for item in remaining[1:] if item != neighbor
                )
                visit(next_remaining, matching + [(vertex, neighbor)])
                if found is not None:
                    return

    visit(vertices, [])
    return tested, found


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("m", type=int)
    parser.add_argument("s", type=int)
    args = parser.parse_args()
    if args.s < 2 or args.m < 2 * args.s + 3:
        parser.error("require s>=2 and m>=2s+3")

    tested, matching = search(args.m, args.s)
    if matching is None:
        print(
            f"EXHAUSTED: no perfect planarizing matching; "
            f"tested {tested} perfect matchings for G({args.m},{args.s})."
        )
    else:
        print(
            f"FOUND: planarizing perfect matching after testing {tested}; "
            f"G({args.m},{args.s}) quotient is planar."
        )
        print(matching)


if __name__ == "__main__":
    main()
