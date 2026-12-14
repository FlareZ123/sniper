#!/usr/bin/env python3
"""Exact stdlib replay for the 30-vertex, 49-edge Cheeger--Pareto attainer.

Enumerates all 2^17 whole-bundle profiles. Arbitrary vertex subsets are
covered by the manuscript's private-leaf rounding proof, not enumerated.
"""

from itertools import combinations
import hashlib
import json


def main():
    n = 30
    centers = [4 * i for i in range(4)]
    p_bundles = [tuple(range(4 * i, 4 * i + 4)) for i in range(4)]
    pairs = list(combinations(range(4), 2))
    q_records = [
        (16 + 2 * k + t, i, j)
        for k, (i, j) in enumerate(pairs)
        for t in range(2)
    ]
    hub, hub_leaf = 28, 29
    bundles = p_bundles + [(q,) for q, _, _ in q_records] + [(hub, hub_leaf)]
    roots = centers + [q for q, _, _ in q_records] + [hub]
    weights = [len(bundle) for bundle in bundles]

    raw_edges = []
    for i, bundle in enumerate(p_bundles):
        raw_edges.extend((centers[i], leaf) for leaf in bundle[1:])
    for q, i, j in q_records:
        raw_edges.extend([(q, centers[i]), (q, centers[j]), (q, hub)])
    raw_edges.append((hub, hub_leaf))
    edges = sorted(tuple(sorted(edge)) for edge in raw_edges)
    assert len(edges) == len(set(edges)) == 49
    assert all(0 <= u < v < n for u, v in edges)
    assert sorted(vertex for bundle in bundles for vertex in bundle) == list(range(n))
    assert len(bundles) == len(roots) == 17
    assert weights == [4] * 4 + [1] * 12 + [2]

    adjacency = [0] * n
    for u, v in edges:
        adjacency[u] |= 1 << v
        adjacency[v] |= 1 << u
    seen = {0}
    frontier = [0]
    while frontier:
        u = frontier.pop()
        for v in range(n):
            if adjacency[u] & (1 << v) and v not in seen:
                seen.add(v)
                frontier.append(v)
    assert len(seen) == n

    root_set = set(roots)
    private_leaves = 0
    for root, bundle in zip(roots, bundles):
        assert root in bundle
        for vertex in bundle:
            if vertex != root:
                assert adjacency[vertex] == 1 << root
                private_leaves += 1
    assert private_leaves == 13
    root_edges = [(u, v) for u, v in edges if u in root_set and v in root_set]
    assert len(root_edges) == 36

    bundle_masks = [sum(1 << v for v in bundle) for bundle in bundles]
    profile_count = 1 << len(bundles)
    full_vertex_mask = (1 << n) - 1
    whole_masks = [0] * profile_count
    direct_weights = [0] * profile_count
    small_profiles = 0
    small_hub_profiles = 0
    min_small_expansion_slack = None
    min_global_expansion_slack = None
    min_small_hub_cut = None
    cut_histogram = {}

    for profile in range(profile_count):
        if profile:
            lowbit = profile & -profile
            bundle_index = lowbit.bit_length() - 1
            previous = profile ^ lowbit
            whole_masks[profile] = whole_masks[previous] | bundle_masks[bundle_index]
            direct_weights[profile] = direct_weights[previous] + weights[bundle_index]
        vertex_mask = whole_masks[profile]
        w_direct = direct_weights[profile]
        assert w_direct == vertex_mask.bit_count()
        cut_direct = sum(
            bool(vertex_mask & (1 << u)) != bool(vertex_mask & (1 << v))
            for u, v in edges
        )

        p_mask = profile & 15
        q_mask = (profile >> 4) & ((1 << 12) - 1)
        a = p_mask.bit_count()
        b = q_mask.bit_count()
        z = (profile >> 16) & 1
        e = sum(
            ((p_mask >> i) & 1) + ((p_mask >> j) & 1)
            for k, (_, i, j) in enumerate(q_records)
            if q_mask & (1 << k)
        )
        w_formula = 4 * a + b + 2 * z
        c_formula = 6 * a + 3 * b - 2 * e + 12 * z - 2 * b * z
        assert w_direct == w_formula
        assert cut_direct == c_formula
        assert e <= 2 * b and e <= 6 * a and e <= b + a * (a - 1)
        assert cut_direct >= min(w_direct, n - w_direct)
        slack = cut_direct - min(w_direct, n - w_direct)
        if min_global_expansion_slack is None or slack < min_global_expansion_slack:
            min_global_expansion_slack = slack
        if 0 < w_direct <= 15:
            small_profiles += 1
            assert cut_direct >= w_direct
            slack = cut_direct - w_direct
            if min_small_expansion_slack is None or slack < min_small_expansion_slack:
                min_small_expansion_slack = slack
        if w_direct <= 15 and z:
            small_hub_profiles += 1
            assert cut_direct >= 12
            if min_small_hub_cut is None or cut_direct < min_small_hub_cut:
                min_small_hub_cut = cut_direct
        complement = (profile_count - 1) ^ profile
        assert (full_vertex_mask ^ vertex_mask).bit_count() == n - w_direct
        cut_histogram[cut_direct] = cut_histogram.get(cut_direct, 0) + 1

    # These are the four actual vertex sets used for h<=1 and Pareto maximality.
    tight_sets = []
    covered = 0
    for i in range(4):
        vertices = set(p_bundles[i]) | {hub, hub_leaf}
        vertices.update(q for q, j, k in q_records if i in (j, k))
        mask = sum(1 << v for v in vertices)
        boundary = sum((u in vertices) != (v in vertices) for u, v in edges)
        assert len(vertices) == boundary == 12
        assert hub in vertices
        covered |= mask
        tight_sets.append({
            "center_index": i,
            "vertices": sorted(vertices),
            "size": len(vertices),
            "boundary": boundary,
            "load": 12,
        })
    assert covered == full_vertex_mask
    assert min_small_expansion_slack == 0
    assert min_global_expansion_slack == 0
    assert min_small_hub_cut == 12
    assert sum(cut_histogram.values()) == profile_count

    edge_bytes = json.dumps(edges, separators=(",", ":")).encode("ascii")
    report = {
        "status": "PASS",
        "vertices": n,
        "edges": len(edges),
        "connected": True,
        "bundles": len(bundles),
        "private_leaves": private_leaves,
        "root_edges": len(root_edges),
        "whole_bundle_profiles_checked": profile_count,
        "nonempty_whole_profiles_of_size_at_most_15": small_profiles,
        "hub_whole_profiles_of_size_at_most_15": small_hub_profiles,
        "minimum_nonempty_small_expansion_slack": min_small_expansion_slack,
        "minimum_global_expansion_slack": min_global_expansion_slack,
        "minimum_small_whole_hub_cut": min_small_hub_cut,
        "cheeger_constant_via_rounding_and_tight_set": "1",
        "pareto_mass": 12,
        "sharp_ratio": "4/5",
        "edge_list_sha256": hashlib.sha256(edge_bytes).hexdigest(),
        "edge_list": edges,
        "tight_sets": tight_sets,
        "cut_histogram": dict(sorted(cut_histogram.items())),
        "scope": (
            "Exhaustive whole-bundle profiles; arbitrary subsets follow from "
            "the exact private-leaf identities in the analytic proof."
        ),
    }
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
