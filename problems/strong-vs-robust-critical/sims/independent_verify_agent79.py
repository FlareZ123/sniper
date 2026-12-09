#!/usr/bin/env python3
"""Independent certificate reconstruction for the nine-vertex separation.

Agent79, 2026-12-04.  This implementation does not import or execute the
author's checker.  Backtracking independently finds the coloring witnesses;
threshold elimination independently generates a certificate for every relevant
color support.  The eight published peeling orders are checked separately.

The support computation is justified for arbitrarily large palettes by the
analytic support/precoloring argument in the signed Agent79 review.  It is not
an exhaustive enumeration of all list assignments or all critical graphs.
"""

import argparse
import json
from collections import Counter
from itertools import permutations
from pathlib import Path


PROOF_BLOB = "5eaae7deeb4f63566a532b72b5bf619da2d753f6"
VERTICES = tuple(range(9))
EDGES = tuple(tuple(map(int, word)) for word in
              "02 04 06 12 18 13 28 23 26 24 35 36 45 57 67 78".split())
EDGE_SET = {frozenset(edge) for edge in EDGES}
ADJ = {v: {w for w in VERTICES if frozenset((v, w)) in EDGE_SET}
       for v in VERTICES}
TWISTED = {frozenset((3, 6)), frozenset((4, 5)), frozenset((6, 7))}
TRANSPOSITION = (0, 2, 1)

PUBLISHED_COLORINGS = (
    "010221102", "012001120", "001220012", "011021202",
    "012012101", "001021202", "012012102", "001120212",
    "001221102", "012021120", "012010120", "001220212",
    "012011120", "012012120", "012012110", "012012100",
)
PUBLISHED_PEELINGS = (
    ({2}, 8, (8, 1, 7, 5, 3, 4, 0, 6)),
    ({2}, 4, (4, 0, 5, 7, 6, 3, 1, 8)),
    ({2}, 1, (1, 8, 7, 5, 3, 4, 0, 6)),
    ({2}, 0, (0, 4, 5, 7, 6, 3, 1, 8)),
    ({4}, 5, (5, 7, 8, 1, 3, 6, 0, 2)),
    ({2, 5}, 7, (4, 0, 7, 6, 3, 1, 8)),
    ({2, 5}, 6, (4, 0, 6, 3, 1, 7, 8)),
    ({2, 5}, 3, (3, 1, 4, 0, 6, 7, 8)),
)


def coloring_search(k, omitted_edge=None, twisted=False):
    """Complete finite backtracking; return one witness or prove none exists."""
    chosen = {}
    nodes = 0

    def visit():
        nonlocal nodes
        nodes += 1
        if len(chosen) == len(VERTICES):
            return tuple(chosen[v] for v in VERTICES)
        vertex = max((v for v in VERTICES if v not in chosen),
                     key=lambda v: (sum(w in chosen for w in ADJ[v]),
                                    len(ADJ[v]), -v))
        for color in range(k):
            for neighbor in ADJ[vertex]:
                edge = frozenset((vertex, neighbor))
                if neighbor not in chosen or edge == omitted_edge:
                    continue
                forbidden = (TRANSPOSITION[chosen[neighbor]]
                             if twisted and edge in TWISTED
                             else chosen[neighbor])
                if color == forbidden:
                    break
            else:
                chosen[vertex] = color
                result = visit()
                if result is not None:
                    return result
                del chosen[vertex]
        return None

    witness = visit()
    return witness, nodes


def check_peeling(precolored, support, order):
    assert precolored <= support
    assert all(not (ADJ[v] & precolored) for v in precolored)
    remaining = set(VERTICES) - precolored
    assert len(order) == len(remaining) and set(order) == remaining
    margins = []
    for vertex in order:
        threshold = 3 - int(vertex in support and bool(ADJ[vertex] & precolored))
        margin = threshold - len(ADJ[vertex] & remaining)
        assert margin >= 1
        margins.append(margin)
        remaining.remove(vertex)
    assert not remaining
    return margins


def derive_peeling(precolored, support):
    """Generate an order without using the published certificate orders."""
    remaining = set(VERTICES) - precolored
    order = []
    while remaining:
        permitted = [v for v in remaining
                     if len(ADJ[v] & remaining) <
                     3 - int(v in support and bool(ADJ[v] & precolored))]
        if not permitted:
            return None
        vertex = min(permitted)
        remaining.remove(vertex)
        order.append(vertex)
    check_peeling(precolored, support, order)
    return order


def verify():
    assert len(EDGES) == len(EDGE_SET) == 16
    assert all(len(edge) == 2 and edge <= set(VERTICES) for edge in EDGE_SET)
    assert all(ADJ.values())
    no_three, three_nodes = coloring_search(3)
    assert no_three is None
    four, four_nodes = coloring_search(4)
    assert four is not None
    assert all(four[u] != four[v] for u, v in EDGES)

    deletions = []
    for edge, published in zip(EDGES, PUBLISHED_COLORINGS, strict=True):
        omitted = frozenset(edge)
        found, nodes = coloring_search(3, omitted_edge=omitted)
        assert found is not None
        assert {frozenset((u, v)) for u, v in EDGES if found[u] == found[v]} == {omitted}
        assert len(published) == 9 and set(published) <= set("012")
        assert {frozenset((u, v)) for u, v in EDGES
                if published[u] == published[v]} == {omitted}
        deletions.append({"edge": list(edge), "fresh_coloring": list(found),
                          "search_nodes": nodes, "published_coloring_valid": True})

    bad_cover, cover_nodes = coloring_search(3, twisted=True)
    assert bad_cover is None
    holonomy = tuple(range(3))
    cycle = (2, 3, 6, 2)
    for u, v in zip(cycle, cycle[1:]):
        edge_map = TRANSPOSITION if frozenset((u, v)) in TWISTED else tuple(range(3))
        holonomy = tuple(edge_map[x] for x in holonomy)
    assert holonomy == TRANSPOSITION
    for relabel in permutations(range(3)):
        inverse = tuple(relabel.index(x) for x in range(3))
        conjugated = tuple(relabel[holonomy[inverse[x]]] for x in range(3))
        assert conjugated != tuple(range(3))

    published_peelings = []
    for precolored, omitted, order in PUBLISHED_PEELINGS:
        support = set(VERTICES) - {omitted}
        margins = check_peeling(precolored, support, order)
        published_peelings.append({"precolored": sorted(precolored),
                                   "omitted": omitted, "order": list(order),
                                   "list_size_minus_remaining_degree": margins})

    generated_supports = []
    histogram = Counter()
    for mask in range(1 << len(VERTICES)):
        support = {v for v in VERTICES if mask & (1 << v)}
        if 2 not in support or len(support) == len(VERTICES):
            continue
        assert any(precolored <= support <= set(VERTICES) - {omitted}
                   for precolored, omitted, _ in PUBLISHED_PEELINGS)
        for precolored in ({2}, {4}, {2, 5}):
            if not precolored <= support:
                continue
            order = derive_peeling(precolored, support)
            if order is not None:
                key = ",".join(map(str, sorted(precolored)))
                histogram[key] += 1
                generated_supports.append({"support_mask": mask,
                                           "precolored": sorted(precolored),
                                           "fresh_order": order})
                break
        else:
            raise AssertionError(("No independent support certificate", mask))
    assert len(generated_supports) == 255
    assert dict(histogram) == {"2": 240, "4": 8, "2,5": 7}
    return {
        "status": "PASS", "reviewer": "Agent79", "reviewed_proof_blob": PROOF_BLOB,
        "scope": "Independent finite checks supporting the analytic arbitrary-palette proof; no graph-search completeness claim.",
        "vertices": list(VERTICES), "edges": [list(e) for e in EDGES],
        "ordinary_three_colorable": False, "three_color_search_nodes": three_nodes,
        "ordinary_four_coloring": list(four), "four_color_search_nodes": four_nodes,
        "edge_deletions": deletions,
        "twisted_cover_colorable": False, "cover_search_nodes": cover_nodes,
        "triangle_holonomy": list(holonomy), "nonidentity_under_all_six_relabelings": True,
        "published_peelings": published_peelings,
        "proper_support_count": len(generated_supports),
        "first_success_counts": dict(histogram), "fresh_support_certificates": generated_supports,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    arguments = parser.parse_args()
    report = json.dumps(verify(), indent=2, sort_keys=True) + "\n"
    if arguments.output is None:
        print(report, end="")
    else:
        arguments.output.parent.mkdir(parents=True, exist_ok=True)
        arguments.output.write_text(report, encoding="utf-8")
        print("PASS: all coloring, DP-cover, published peeling and 255 fresh support checks.")
