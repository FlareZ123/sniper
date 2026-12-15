#!/usr/bin/env python3
"""Search for a certified 3-for-2 exchange across a fixed graph cut."""
from __future__ import annotations

from collections.abc import Mapping

Graph = Mapping[int, set[int]]


def verify_two_domination(adj: Graph, chosen: set[int]) -> bool:
    for v in adj:
        if v not in chosen and len(adj[v] & chosen) < 2:
            return False
    return True


def find_three_for_two(adj: Graph, side_a: set[int], side_b: set[int]):
    """Find U subset A, |U|=3 and S subset B, |S|=2 with a valid exchange.

    Search the local motif: b has exactly two A-neighbours u,v; another
    vertex c in B is adjacent to u,v and to w; w has an internal A-neighbour
    p outside U. Every other B vertex must retain at least two A-neighbours
    after U is removed. Then (A minus U) union {b,c} is 2-dominating and has
    size |A|-1. Internal B edges are ignored, making the test sufficient.
    """
    if side_a & side_b:
        raise ValueError("cut sides must be disjoint")
    if set(adj) != side_a | side_b:
        raise ValueError("cut must partition all graph vertices")
    if any(v not in adj[u] for u in adj for v in adj[u]):
        raise ValueError("adjacency must be symmetric")

    cross = {b: adj[b] & side_a for b in side_b}
    for b in sorted(side_b):
        pair = cross[b]
        if len(pair) != 2:
            continue
        u, v = sorted(pair)
        for c in sorted(side_b - {b}):
            if not {u, v} <= cross[c]:
                continue
            for w in sorted(cross[c] - {u, v}):
                U = {u, v, w}
                internal_w = (adj[w] & side_a) - U
                if not internal_w:
                    continue
                if any(len(cross[x] - U) < 2 for x in side_b - {b, c}):
                    continue
                D = (side_a - U) | {b, c}
                if len(D) != len(side_a) - 1:
                    raise AssertionError("exchange cardinality mismatch")
                if not verify_two_domination(adj, D):
                    raise AssertionError("local certificate failed full domination replay")
                return {
                    "removed": tuple(sorted(U)),
                    "added": (b, c),
                    "internal_witness": min(internal_w),
                    "dominating_set": tuple(sorted(D)),
                }
    return None


def add_edge(adj: dict[int, set[int]], u: int, v: int) -> None:
    adj[u].add(v)
    adj[v].add(u)


def synthetic_fixture():
    # A={0,...,5}; B={6,...,9}. 6 has exactly two crossing neighbours
    # 0,1; 7 is adjacent to 0,1,2; 2 has internal neighbour 3.
    adj = {v: set() for v in range(10)}
    for u, v in [(6, 0), (6, 1), (7, 0), (7, 1), (7, 2),
                 (2, 3), (8, 3), (8, 4), (9, 4), (9, 5)]:
        add_edge(adj, u, v)
    return adj, set(range(6)), set(range(6, 10))


def main():
    adj, A, B = synthetic_fixture()
    cert = find_three_for_two(adj, A, B)
    assert cert is not None
    assert cert["removed"] == (0, 1, 2)
    assert cert["added"] == (6, 7)
    assert cert["internal_witness"] == 3
    assert len(cert["dominating_set"]) == 5
    assert verify_two_domination(adj, set(cert["dominating_set"]))

    no_internal = {v: set(ns) for v, ns in adj.items()}
    no_internal[2].remove(3)
    no_internal[3].remove(2)
    assert find_three_for_two(no_internal, A, B) is None

    deficient = {v: set(ns) for v, ns in adj.items()}
    deficient[8].remove(4)
    deficient[4].remove(8)
    assert find_three_for_two(deficient, A, B) is None

    print("three-for-two local exchange: PASS")
    print(cert)


if __name__ == "__main__":
    main()
