#!/usr/bin/env python3
"""Exhaustive local-packing upper bounds for the eleven-histogram problem.

For distinct histogram types t,u and color c, compute g_c(t,u): the maximum
number of color-c views of one fixed type-t seating that can be covered by a
pairwise view-disjoint collection of type-u-compatible neighboring seatings.

This is a local relaxation, hence an upper bound on the corresponding global
pair overlap. Only the Python standard library is required.
"""
from __future__ import annotations

import argparse
import itertools
import json
from collections import Counter
from pathlib import Path

TYPES = [(a, b, 5 - a - b) for a in range(6) for b in range(6 - a)]
PERMS = list(itertools.permutations(range(5)))


def local_views(p):
    q = (-1,) + tuple(p) + (-1,)
    return tuple(q[i:i + 3] for i in range(5))


def build_neighborhood():
    seat_views = [local_views(p) for p in PERMS]
    base = PERMS.index((0, 1, 2, 3, 4))
    base_views = seat_views[base]
    base_set = set(base_views)

    neighbors = []
    for q_index, q_views in enumerate(seat_views):
        if q_index == base:
            continue
        q_set = set(q_views)
        shared_positions = tuple(
            i for i, view in enumerate(base_views) if view in q_set
        )
        if shared_positions:
            shared_mask = sum(1 << i for i in shared_positions)
            neighbors.append({
                "seat": q_index,
                "shared_positions": shared_positions,
                "shared_mask": shared_mask,
                "view_set": q_set,
            })

    conflicts = [0] * len(neighbors)
    for i, left in enumerate(neighbors):
        for j in range(i + 1, len(neighbors)):
            if left["view_set"] & neighbors[j]["view_set"]:
                conflicts[i] |= 1 << j
                conflicts[j] |= 1 << i

    independent = []

    def visit(available, chosen_mask, shared_mask):
        independent.append((chosen_mask, shared_mask))
        while available:
            bit = available & -available
            i = bit.bit_length() - 1
            available ^= bit
            visit(
                available & ~conflicts[i],
                chosen_mask | bit,
                shared_mask | neighbors[i]["shared_mask"],
            )

    visit((1 << len(neighbors)) - 1, 0, 0)

    # Every independent collection has pairwise-disjoint intersections with
    # the fixed seating. The union mask therefore records the shared views.
    for _, shared_mask in independent:
        positions = [i for i in range(5) if (shared_mask >> i) & 1]
        assert len(positions) == shared_mask.bit_count()

    return seat_views, base, base_views, neighbors, independent


def compute_table():
    seat_views, base, base_views, neighbors, independent = build_neighborhood()
    table = [[[0, 0, 0] for _ in TYPES] for _ in TYPES]

    colorings = {
        t: sorted(set(itertools.permutations(
            [0] * t[0] + [1] * t[1] + [2] * t[2]
        )))
        for t in TYPES
    }

    for ti, t in enumerate(TYPES):
        for coloring in colorings[t]:
            # For each neighboring seating, record the colors of the shared
            # views. It can be completed to type u iff these counts are <= u.
            shared_counts = []
            for neighbor in neighbors:
                counts = [0, 0, 0]
                for pos in neighbor["shared_positions"]:
                    counts[coloring[pos]] += 1
                shared_counts.append(tuple(counts))

            for ui, u in enumerate(TYPES):
                if ti == ui:
                    continue
                eligible = 0
                for qi, counts in enumerate(shared_counts):
                    if all(counts[c] <= u[c] for c in range(3)):
                        eligible |= 1 << qi

                best = [0, 0, 0]
                for chosen_mask, shared_mask in independent:
                    if chosen_mask & ~eligible:
                        continue
                    covered = [
                        sum(
                            1 for pos in range(5)
                            if ((shared_mask >> pos) & 1)
                            and coloring[pos] == c
                        )
                        for c in range(3)
                    ]
                    for c in range(3):
                        best[c] = max(best[c], covered[c])

                for c in range(3):
                    table[ti][ui][c] = max(table[ti][ui][c], best[c])

    # Basic consistency checks for the finite computation.
    assert len(PERMS) == 120
    all_views = set(v for row in seat_views for v in row)
    assert len(all_views) == 100
    degrees = Counter(v for row in seat_views for v in row)
    assert set(degrees.values()) == {6}
    for ti, t in enumerate(TYPES):
        for ui, u in enumerate(TYPES):
            for c in range(3):
                assert 0 <= table[ti][ui][c] <= min(t[c], 5)
                if ti == ui or t[c] == 0 or u[c] == 0:
                    assert table[ti][ui][c] == 0

    return {
        "types": [list(t) for t in TYPES],
        "g_c_t_u": table,
        "metadata": {
            "seatings": len(PERMS),
            "views": len(all_views),
            "base_seating": list(PERMS[base]),
            "neighbor_seatings": len(neighbors),
            "pairwise_disjoint_neighbor_collections": len(independent),
            "meaning": "local-packing upper bound; not a global realization",
        },
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=Path("eleven_type_pair_packing.json"))
    args = parser.parse_args()
    result = compute_table()
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result["metadata"], sort_keys=True))
    print("wrote", args.output)


if __name__ == "__main__":
    main()
