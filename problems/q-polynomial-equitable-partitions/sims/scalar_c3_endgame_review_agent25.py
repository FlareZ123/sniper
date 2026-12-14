#!/usr/bin/env python3
"""Exhaustive K4 check of the conditional scalar-C3 matching endgame.

This checks only the finite combinatorial predicates used by the Lean
endgame. It does not verify the Fourier or spectral lemmas that establish
those predicates.
"""
from itertools import combinations

VERTICES = range(4)
EDGES = [frozenset(e) for e in combinations(VERTICES, 2)]
MATCHINGS = [
    (frozenset((0, 1)), frozenset((2, 3))),
    (frozenset((0, 2)), frozenset((1, 3))),
    (frozenset((0, 3)), frozenset((1, 2))),
]


def complement(edge):
    return frozenset(set(VERTICES) - set(edge))


def has_z(edge, labels):
    return any(labels[v] == "Z" for v in edge)


def eligible(g, h, edge):
    return edge in g and edge in h and complement(edge) not in h


graphs = []
for mask in range(1 << len(EDGES)):
    graph = frozenset(EDGES[i] for i in range(len(EDGES)) if mask >> i & 1)
    matchings = [m for m in MATCHINGS if set(m) <= graph]
    if matchings:
        graphs.append((graph, matchings))

checked = 0
for g0, m0s in graphs:
    for g1, m1s in graphs:
        # The two pair graphs have no common perfect matching.
        if any(set(m) <= g1 for m in m0s):
            continue
        for code in range(3 ** 4):
            value = code
            labels = []
            for _ in VERTICES:
                labels.append(("X", "Y", "Z")[value % 3])
                value //= 3
            labels = tuple(labels)
            z_vertices = frozenset(v for v in VERTICES if labels[v] == "Z")

            for merge_mask in range(1 << 4):
                grade5 = frozenset(v for v in VERTICES if merge_mask >> v & 1)
                # At most one nonisolated primary can merge grade five.
                if not grade5 <= z_vertices or len(grade5) > 1:
                    continue
                checked += 1
                valid = True

                # Every matching edge with no Z is YY. An exclusive
                # complement forces a Z in the edge; a Z in the opposite
                # edge forces all Zs in this edge to merge grade five.
                for graph, other, matchings in (
                    (g0, g1, m0s),
                    (g1, g0, m1s),
                ):
                    for matching in matchings:
                        for edge in matching:
                            other_edge = complement(edge)
                            if not has_z(edge, labels):
                                if any(labels[v] != "Y" for v in edge):
                                    valid = False
                            if other_edge not in other:
                                if not has_z(edge, labels):
                                    valid = False
                                if has_z(other_edge, labels):
                                    if any(
                                        labels[v] == "Z" and v not in grade5
                                        for v in edge
                                    ):
                                        valid = False
                if not valid:
                    continue

                # Every Z lies in each eligible edge; no eligible edge has
                # a Y on both it and its exclusive complementary edge.
                for graph, other, matchings in (
                    (g0, g1, m0s),
                    (g1, g0, m1s),
                ):
                    for matching in matchings:
                        for edge in matching:
                            if eligible(graph, other, edge):
                                if not z_vertices <= edge:
                                    valid = False
                                if (
                                    any(labels[v] == "Y" for v in edge)
                                    and any(
                                        labels[v] == "Y"
                                        for v in complement(edge)
                                    )
                                ):
                                    valid = False
                if valid:
                    raise AssertionError(
                        (g0, g1, labels, grade5, "counterexample to endgame")
                    )

print(
    "PASS: no K4 counterexample under the conditional analytic predicates; "
    f"checked {checked} label/grade-five assignments."
)
