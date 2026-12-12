#!/usr/bin/env python3
"""Check the exact local tables and anchor partition for Five Sages mask 4098."""

from __future__ import annotations

import argparse
import hashlib
import json
from collections import Counter
from pathlib import Path
from itertools import product

import numpy as np

from geometry107 import V, SV, VS, TV, pair_rows, join, word


MASK = 4098
EXPECTED = {
    "canonicalI": 56,
    "canonical": 146916,
    "fixed_collision": 62152,
    "nonforced": 84764,
    "words_sha256": "75dd4d87f221ed622d16ee15209302ebcc6c513bf219645e958d12c278880378",
}


def graph_components(edges):
    vertices = sorted({v for edge in edges for v in edge})
    adjacency = {v: set() for v in vertices}
    for a, b in edges:
        adjacency[a].add(b)
        adjacency[b].add(a)
    unseen = set(vertices)
    components = []
    while unseen:
        root = min(unseen)
        stack = [root]
        unseen.remove(root)
        component = []
        while stack:
            v = stack.pop()
            component.append(v)
            for w in sorted(adjacency[v] & unseen):
                unseen.remove(w)
                stack.append(w)
        components.append({
            "vertices": [list(V[v]) for v in sorted(component)],
            "edge_count": sum(len(adjacency[v]) for v in component) // 2,
            "degrees": sorted(len(adjacency[v]) for v in component),
        })
    return sorted(components, key=lambda x: (len(x["vertices"]), x["vertices"]))


def edge_pair_type(assignment, edges):
    types = {tuple(sorted((assignment[a], assignment[b]))) for a, b in edges}
    assert len(types) == 1
    return next(iter(types))


def one_mark(mark):
    seats = VS[mark]
    interior_pairs = [
        tuple(v for v in SV[s][1:4] if v != mark)
        for s in seats
    ]
    endpoint_pairs = [(SV[s][0], SV[s][4]) for s in seats]
    interior_views = sorted({v for pair in interior_pairs for v in pair})
    endpoint_views = sorted({v for pair in endpoint_pairs for v in pair})

    interior_table = pair_rows(interior_pairs, 6)
    endpoint_table = pair_rows(endpoint_pairs, 1)
    endpoint_components = graph_components(endpoint_pairs)
    endpoint_signature = sorted(
        (len(comp["vertices"]), comp["edge_count"], tuple(comp["degrees"]))
        for comp in endpoint_components
    )
    assert endpoint_signature == [
        (2, 1, (1, 1)), (2, 1, (1, 1)),
        (3, 2, (1, 1, 2)), (3, 2, (1, 1, 2))
    ]
    assert len(interior_table) == 24
    assert len(endpoint_table) == 51
    endpoint_type_counts = Counter(edge_pair_type(row, endpoint_pairs) for row in endpoint_table)
    expected_endpoint_type_counts = {
        (0, 0): 1, (0, 1): 16, (0, 2): 16,
        (1, 1): 1, (1, 2): 16, (2, 2): 1,
    }
    assert endpoint_type_counts == expected_endpoint_type_counts

    profiles = set()
    for assignment in interior_table:
        profile = tuple(sorted(
            sum(assignment[v] == color for v in interior_views)
            for color in range(3)
        ))
        profiles.add(profile)
    assert profiles == {(2, 3, 3)}

    return {
        "mark": list(V[mark]),
        "seat_indices": seats,
        "interior_views": [list(V[v]) for v in interior_views],
        "interior_pair_graph_components": graph_components(interior_pairs),
        "interior_table_rows": len(interior_table),
        "interior_color_profile": [2, 3, 3],
        "endpoint_views": [list(V[v]) for v in endpoint_views],
        "endpoint_pair_graph_components": endpoint_components,
        "endpoint_component_signature": [
            [size, edge_count, list(degrees)]
            for size, edge_count, degrees in endpoint_signature
        ],
        "endpoint_table_rows": len(endpoint_table),
        "endpoint_pair_type_counts": {
            f"{first}{second}": count
            for (first, second), count in sorted(endpoint_type_counts.items())
        },
    }, interior_table, endpoint_table


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--partition-dir", required=True)
    parser.add_argument("--output", default="mask4098-local.json")
    args = parser.parse_args()

    partition_dir = Path(args.partition_dir)
    receipt = json.loads((partition_dir / "partition.json").read_text())
    assert receipt["mask"] == MASK
    for key, value in EXPECTED.items():
        assert receipt[key] == value, (key, receipt[key], value)

    marks = [v for j, v in enumerate(TV) if (MASK >> j) & 1]
    assert len(marks) == 2
    stars = []
    interior_blocks = []
    endpoint_blocks = []
    for mark in marks:
        star, interior, endpoint = one_mark(mark)
        stars.append(star)
        interior_blocks.append(interior)
        endpoint_blocks.append(endpoint)

    joined_interior = join(interior_blocks)
    joined_endpoint = join(endpoint_blocks)
    wi = sorted(joined_interior[0])
    we = sorted(joined_endpoint[0])
    all_views = sorted(set(wi) | set(we) | set(marks))
    shared_endpoint = sorted(set(endpoint_blocks[0][0]) & set(endpoint_blocks[1][0]))
    endpoint_edges_by_mark = [
        [(SV[s][0], SV[s][4]) for s in VS[mark]]
        for mark in marks
    ]
    pair_type_combinations = sorted({
        (edge_pair_type(assignment, endpoint_edges_by_mark[0]),
         edge_pair_type(assignment, endpoint_edges_by_mark[1]))
        for assignment in joined_endpoint
    })
    assert len(pair_type_combinations) == 24
    for first, second in pair_type_combinations:
        intersection = set(first) & set(second)
        assert intersection
        if first != second:
            assert len(intersection) == 1

    pair_types = [(0, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 2)]
    def pair_type_multiplicity(first, second):
        intersection = set(first) & set(second)
        if not intersection:
            return 0
        if first == second:
            return 1 if first[0] == first[1] else 64
        if first[0] == first[1] or second[0] == second[1]:
            return 4
        return 16
    endpoint_join_formula = sum(
        pair_type_multiplicity(first, second)
        for first in pair_types for second in pair_types
    )
    expected_compatible = {
        (first, second)
        for first in pair_types for second in pair_types
        if set(first) & set(second)
    }
    assert set(pair_type_combinations) == expected_compatible
    assert endpoint_join_formula == len(joined_endpoint) == 339

    assert len(joined_interior) == 576
    assert len(joined_endpoint) == 339
    assert len(wi) == 16 and len(we) == 18 and len(all_views) == 36
    assert len(shared_endpoint) == 2
    for star in stars:
        component_of = {
            tuple(view): i
            for i, component in enumerate(star["endpoint_pair_graph_components"])
            for view in component["vertices"]
        }
        assert component_of[tuple(V[shared_endpoint[0]])] != component_of[tuple(V[shared_endpoint[1]])]
    assert set(wi).isdisjoint(we)
    assert set(marks).isdisjoint(wi) and set(marks).isdisjoint(we)
    assert wi == receipt["wi"] and we == receipt["we"] and marks == receipt["marks"]

    data = np.load(partition_dir / "partition.npz")
    ids = data["ids"]
    rows = data["A"]
    vs = data["vs"].tolist()
    assert int(data["mask"]) == MASK
    assert len(ids) == len(rows) == len(data["orbits"]) == EXPECTED["nonforced"]
    assert len(set(map(int, ids))) == len(ids)
    words_hash = hashlib.sha256(
        "".join(f"{int(i)} {word(vs, row)}\n" for i, row in zip(ids, rows)).encode()
    ).hexdigest()
    assert words_hash == EXPECTED["words_sha256"]

    result = {
        "mask": MASK,
        "mark_indices_in_TV": [j for j in range(60) if (MASK >> j) & 1],
        "marks": [list(V[v]) for v in marks],
        "stars": stars,
        "joined_tables": {
            "interior_rows": len(joined_interior),
            "endpoint_rows": len(joined_endpoint),
            "interior_view_count": len(wi),
            "endpoint_view_count": len(we),
            "marked_view_count": len(marks),
            "total_anchor_view_count": len(all_views),
            "shared_endpoint_views": [list(V[v]) for v in shared_endpoint],
            "compatible_endpoint_pair_type_combinations": [
                [list(first), list(second)] for first, second in pair_type_combinations
            ],
            "endpoint_join_formula": endpoint_join_formula,
        },
        "anchor_census": {key: receipt[key] for key in EXPECTED},
        "partition_rows": len(rows),
        "partition_words_sha256": words_hash,
    }
    Path(args.output).write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    print(json.dumps(result["joined_tables"], sort_keys=True))


if __name__ == "__main__":
    main()
