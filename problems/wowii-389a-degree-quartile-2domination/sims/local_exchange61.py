#!/usr/bin/env python3
"""Search for certified path-augmenting exchanges across a fixed graph cut."""
from __future__ import annotations

from collections.abc import Mapping

Graph = Mapping[int, set[int]]


def verify_two_domination(adj: Graph, chosen: set[int]) -> bool:
    return all(v in chosen or len(adj[v] & chosen) >= 2 for v in adj)


def find_path_exchange(adj: Graph, side_a: set[int], side_b: set[int], max_depth: int = 8):
    """Find U subset A and S subset B with |U|=|S|+1 and D=(A-U) union S 2-dominating.

    The search first tests a direct 2-for-1 exchange: b0 has exactly two
    A-neighbours a0,a1, and both have internal A-neighbours outside U. It then
    tests augmenting paths: a second selected B-vertex b1 meets both and a2;
    each later selected B-vertex meets the current A-endpoint and one fresh
    A-vertex. The final A-endpoint has an internal A-neighbour outside U.
    All unselected B-vertices must retain two A-neighbours outside U. These
    are sufficient certificates, not a complete search for arbitrary exchanges.
    """
    if side_a & side_b or set(adj) != side_a | side_b:
        raise ValueError("A and B must be a disjoint partition of the graph")
    if any(v not in adj[u] for u in adj for v in adj[u]):
        raise ValueError("adjacency must be symmetric")

    cross = {b: adj[b] & side_a for b in side_b}

    def finish(U: tuple[int, ...], S: tuple[int, ...], endpoint: int):
        if any(len(cross[x] - set(U)) < 2 for x in side_b - set(S)):
            return None
        D = (side_a - set(U)) | set(S)
        if len(D) != len(side_a) - 1 or not verify_two_domination(adj, D):
            return None
        witnesses = {u: tuple(sorted(adj[u] & D))[:2] for u in U}
        if any(len(witnesses[u]) != 2 for u in U):
            raise AssertionError("missing two-neighbour witness")
        return {
            "removed": U,
            "added": S,
            "domination_witnesses": witnesses,
            "dominating_set": tuple(sorted(D)),
        }

    def extend(U: tuple[int, ...], S: tuple[int, ...], endpoint: int, depth: int):
        cert = finish(U, S, endpoint)
        if cert is not None:
            return cert
        if depth >= max_depth:
            return None
        used_a, used_b = set(U), set(S)
        for b in sorted(side_b - used_b):
            if endpoint not in cross[b]:
                continue
            for fresh in sorted(cross[b] - used_a):
                result = extend(U + (fresh,), S + (b,), fresh, depth + 1)
                if result is not None:
                    return result
        return None

    for b0 in sorted(side_b):
        if len(cross[b0]) != 2:
            continue
        a0, a1 = sorted(cross[b0])
        direct = finish((a0, a1), (b0,), a1)
        if direct is not None:
            return direct
        for b1 in sorted(side_b - {b0}):
            if not {a0, a1} <= cross[b1]:
                continue
            for a2 in sorted(cross[b1] - {a0, a1}):
                result = extend((a0, a1, a2), (b0, b1), a2, 1)
                if result is not None:
                    return result
    return None


def add_edge(adj: dict[int, set[int]], u: int, v: int) -> None:
    adj[u].add(v)
    adj[v].add(u)


def fixture_direct():
    adj = {v: set() for v in range(7)}
    for u, v in [(4, 0), (4, 1), (0, 2), (1, 3),
                 (5, 2), (5, 3), (6, 2), (6, 3)]:
        add_edge(adj, u, v)
    return adj, set(range(4)), set(range(4, 7))


def fixture_one_step():
    adj = {v: set() for v in range(10)}
    for u, v in [(6, 0), (6, 1), (7, 0), (7, 1), (7, 2),
                 (2, 3), (8, 3), (8, 4), (9, 4), (9, 5)]:
        add_edge(adj, u, v)
    return adj, set(range(6)), set(range(6, 10))


def fixture_two_step():
    adj = {v: set() for v in range(13)}
    for u, v in [(8, 0), (8, 1), (9, 0), (9, 1), (9, 2),
                 (10, 2), (10, 3), (3, 4), (11, 4), (11, 5),
                 (12, 5), (12, 6)]:
        add_edge(adj, u, v)
    return adj, set(range(8)), set(range(8, 13))


def main():
    for fixture, expected_removed, expected_added in [
        (fixture_direct, (0, 1), (4,)),
        (fixture_one_step, (0, 1, 2), (6, 7)),
        (fixture_two_step, (0, 1, 2, 3), (8, 9, 10)),
    ]:
        adj, A, B = fixture()
        cert = find_path_exchange(adj, A, B)
        assert cert is not None
        assert cert["removed"] == expected_removed
        assert cert["added"] == expected_added
        assert len(cert["dominating_set"]) == len(A) - 1
        assert verify_two_domination(adj, set(cert["dominating_set"]))

    adj, A, B = fixture_direct()
    no_internal = {v: set(ns) for v, ns in adj.items()}
    no_internal[0].remove(2)
    no_internal[2].remove(0)
    assert find_path_exchange(no_internal, A, B) is None

    adj, A, B = fixture_one_step()
    deficient = {v: set(ns) for v, ns in adj.items()}
    deficient[8].remove(4)
    deficient[4].remove(8)
    assert find_path_exchange(deficient, A, B) is None
    print("path-augmenting 2-domination exchange: PASS")


if __name__ == "__main__":
    main()
