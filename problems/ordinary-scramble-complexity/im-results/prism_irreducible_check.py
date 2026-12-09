#!/usr/bin/env python3
"""Exact finite corroboration of the prism residual-obstruction theorem.

No external dependencies. All bonds are enumerated up to complement; for
every productive cheap bond, each direction is excluded by a necessary
edge-inseparability condition for BOTH published M and E profiles.
"""

from collections import Counter
import json


def prism(n):
    edges = []
    for i in range(n):
        edges.append((i, (i + 1) % n))
        edges.append((n + i, n + (i + 1) % n))
        edges.append((i, n + i))
    adj = [0] * (2 * n)
    for a, b in edges:
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return edges, adj


def connected(mask, adj):
    if not mask:
        return False
    seen = 0
    todo = mask & -mask
    while todo:
        bit = todo & -todo
        todo ^= bit
        if seen & bit:
            continue
        seen |= bit
        todo |= adj[bit.bit_length() - 1] & mask & ~seen
    return seen == mask


def max_edge_class(shore, edges, threshold):
    """Maximum class under pairwise local edge connectivity >= threshold."""
    vs = [v for v in range(shore.bit_length()) if shore >> v & 1]
    inv = {v: i for i, v in enumerate(vs)}
    local_edges = [(inv[a], inv[b]) for a, b in edges
                   if shore >> a & 1 and shore >> b & 1]
    classes = [(1 << len(vs)) - 1]
    for mask in range(1, 1 << (len(vs) - 1)):
        cap = sum(((mask >> a) ^ (mask >> b)) & 1 for a, b in local_edges)
        if cap < threshold:
            new_classes = []
            for c in classes:
                if c & mask:
                    new_classes.append(c & mask)
                if c & ~mask:
                    new_classes.append(c & ~mask)
            classes = new_classes
    return max(c.bit_count() for c in classes)


def classify(mask, n, edges):
    full = (1 << (2 * n)) - 1
    for side in (mask, full ^ mask):
        if side.bit_count() == 1:
            return "singleton"
        if side.bit_count() == 2:
            pair = tuple(v for v in range(2 * n) if side >> v & 1)
            if pair in edges or pair[::-1] in edges:
                return "adjacent_pair"
    if all(((mask >> i) & 1) == ((mask >> (n + i)) & 1) for i in range(n)):
        word = [mask >> i & 1 for i in range(n)]
        if sum(word[i] != word[(i + 1) % n] for i in range(n)) == 2:
            return "whole_rung_interval"
    raise AssertionError((n, mask, "unclassified low bond"))


def check(n, k=5):
    edges, adj = prism(n)
    full = (1 << (2 * n)) - 1
    counts = Counter()
    productive = 0
    exclusions = []
    for mask in range(1, 1 << (2 * n - 1)):
        cap = sum(((mask >> a) ^ (mask >> b)) & 1 for a, b in edges)
        if cap >= k:
            continue
        other = full ^ mask
        if not connected(mask, adj) or not connected(other, adj):
            continue
        kind = classify(mask, n, edges)
        counts[(cap, kind)] += 1
        boundary = [(a, b) if mask >> a & 1 else (b, a)
                    for a, b in edges if ((mask >> a) ^ (mask >> b)) & 1]
        ports_A = len({a for a, _ in boundary})
        ports_B = len({b for _, b in boundary})
        size_A = ports_A if ports_A >= 2 else 0
        size_B = ports_B if ports_B >= 2 else 0
        if other.bit_count() <= size_A or mask.bit_count() <= size_B:
            continue
        productive += 1
        assert cap == 4 and ports_A == ports_B == 4
        assert kind == "whole_rung_interval"
        for shore, anchors in ((other, [a for a, _ in boundary]),
                                (mask, [b for _, b in boundary])):
            multiplicity = Counter(anchors)
            p = len(multiplicity)
            majority_threshold = cap - min(multiplicity.values())
            majority_class = max_edge_class(shore, edges, majority_threshold)
            edge_class = max_edge_class(shore, edges, k)
            assert majority_class < 2 * p - 1
            assert edge_class < p
            exclusions.append((majority_class, edge_class))
    return {"n": n, "vertices": 2*n,
            "bonds": {f"{a}:{b}": c for (a, b), c in sorted(counts.items())},
            "productive_bonds": productive,
            "excluded_directions": len(exclusions),
            "largest_M_edge_class": max((x for x, _ in exclusions), default=0),
            "largest_E_edge_class": max((y for _, y in exclusions), default=0)}


if __name__ == "__main__":
    results = [check(n) for n in range(5, 9)]
    print(json.dumps({"threshold": 5, "all_passed": True, "cases": results}, indent=2))
