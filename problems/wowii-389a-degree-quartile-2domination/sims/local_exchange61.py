#!/usr/bin/env python3
"""Search for certified path-augmenting exchanges across a fixed graph cut."""
from __future__ import annotations

from collections.abc import Mapping
from itertools import combinations

Graph = Mapping[int, set[int]]


def verify_two_domination(adj: Graph, chosen: set[int]) -> bool:
    return all(v in chosen or len(adj[v] & chosen) >= 2 for v in adj)


def find_path_exchange(adj: Graph, side_a: set[int], side_b: set[int], max_depth: int = 8):
    """Find U subset A and S subset B with |U|=|S|+1 and D=(A-U) union S 2-dominating.

    Start with b0 and any two distinct A-neighbours a0,a1. One endpoint
    of this initial pair is fixed; the other is extended along a simple
    alternating path b1-a2, b2-a3, ... . Both A-endpoints must have an
    internal A-neighbour outside U. Every unselected B-vertex must retain
    two A-neighbours outside U. This gives direct 2-for-1 exchanges (depth 0)
    and arbitrary open-path exchanges; it is sufficient, not complete.
    """
    if side_a & side_b or set(adj) != side_a | side_b:
        raise ValueError("A and B must be a disjoint partition of the graph")
    if any(v not in adj[u] for u in adj for v in adj[u]):
        raise ValueError("adjacency must be symmetric")

    cross = {b: adj[b] & side_a for b in side_b}

    def finish(U: tuple[int, ...], S: tuple[int, ...], start: int, endpoint: int):
        Uset, Sset = set(U), set(S)
        if not (adj[start] & side_a) - Uset:
            return None
        if not (adj[endpoint] & side_a) - Uset:
            return None
        if any(len(cross[x] - Uset) < 2 for x in side_b - Sset):
            return None
        D = (side_a - Uset) | Sset
        if len(D) != len(side_a) - 1 or not verify_two_domination(adj, D):
            return None
        witnesses = {u: tuple(sorted(adj[u] & D))[:2] for u in U}
        if any(len(witnesses[u]) != 2 for u in U):
            raise AssertionError("missing two-neighbour witness")
        return {
            "removed": U,
            "added": S,
            "endpoint_witnesses": {
                start: min((adj[start] & side_a) - Uset),
                endpoint: min((adj[endpoint] & side_a) - Uset),
            },
            "domination_witnesses": witnesses,
            "dominating_set": tuple(sorted(D)),
        }

    def extend(U: tuple[int, ...], S: tuple[int, ...], start: int,
               endpoint: int, depth: int):
        cert = finish(U, S, start, endpoint)
        if cert is not None:
            return cert
        if depth >= max_depth:
            return None
        used_a, used_b = set(U), set(S)
        for b in sorted(side_b - used_b):
            if endpoint not in cross[b]:
                continue
            for fresh in sorted(cross[b] - used_a):
                result = extend(U + (fresh,), S + (b,), start, fresh, depth + 1)
                if result is not None:
                    return result
        return None

    for b0 in sorted(side_b):
        for a0, a1 in combinations(sorted(cross[b0]), 2):
            for start, endpoint in ((a0, a1), (a1, a0)):
                result = extend((a0, a1), (b0,), start, endpoint, 0)
                if result is not None:
                    return result
    return None



def find_tree_exchange(adj: Graph, side_a: set[int], side_b: set[int],
                       max_depth: int = 8, max_states: int = 50000):
    """Search connected branching exchanges with |U|=|S|+1.

    Begin with two A-neighbours of one selected B-vertex. Each subsequent
    move selects a new B-vertex meeting the current U and adds one fresh
    A-neighbour of it. Thus the incidence subgraph on U union S stays
    connected; unlike find_path_exchange, additions may branch from any
    previously removed A-vertex. The search is bounded and sufficient, not
    complete for arbitrary strict exchanges.
    """
    if side_a & side_b or set(adj) != side_a | side_b:
        raise ValueError("A and B must be a disjoint partition of the graph")
    if any(v not in adj[u] for u in adj for v in adj[u]):
        raise ValueError("adjacency must be symmetric")
    cross = {b: adj[b] & side_a for b in side_b}
    seen = set()
    states = 0

    def finish(U: frozenset[int], S: frozenset[int]):
        if len(U) != len(S) + 1:
            return None
        if any(len(cross[x] - U) < 2 for x in side_b - S):
            return None
        D = (side_a - U) | S
        if not verify_two_domination(adj, D):
            return None
        witnesses = {u: tuple(sorted(adj[u] & D))[:2] for u in U}
        if any(len(witnesses[u]) != 2 for u in U):
            raise AssertionError("missing two-neighbour witness")
        return {"removed": tuple(sorted(U)), "added": tuple(sorted(S)),
                "domination_witnesses": witnesses,
                "dominating_set": tuple(sorted(D))}

    def dfs(U: frozenset[int], S: frozenset[int], depth: int):
        nonlocal states
        key = (U, S)
        if key in seen:
            return None
        seen.add(key)
        states += 1
        cert = finish(U, S)
        if cert is not None:
            cert["states_examined"] = states
            return cert
        if depth >= max_depth or states >= max_states:
            return None
        for b in sorted(side_b - S, key=lambda x: (len(cross[x] - U), x)):
            if not (cross[b] & U) or not (cross[b] - U):
                continue
            for fresh in sorted(cross[b] - U):
                result = dfs(U | {fresh}, S | {b}, depth + 1)
                if result is not None:
                    return result
                if states >= max_states:
                    return None
        return None

    for b0 in sorted(side_b):
        for pair in combinations(sorted(cross[b0]), 2):
            result = dfs(frozenset(pair), frozenset({b0}), 0)
            if result is not None:
                return result
            if states >= max_states:
                return None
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
    for u, v in [(6, 0), (6, 1), (7, 1), (7, 2),
                 (0, 4), (2, 3), (8, 3), (8, 4), (9, 4), (9, 5)]:
        add_edge(adj, u, v)
    return adj, set(range(6)), set(range(6, 10))


def fixture_two_step():
    adj = {v: set() for v in range(13)}
    for u, v in [(8, 0), (8, 1), (9, 1), (9, 2),
                 (10, 2), (10, 3), (0, 7), (3, 4),
                 (11, 4), (11, 5), (12, 5), (12, 6)]:
        add_edge(adj, u, v)
    return adj, set(range(8)), set(range(8, 13))



def fixture_branching():
    # b0 meets two A-vertices; two further B-vertices branch from the
    # shared A-vertex. Each branch has its own internal A witness.
    adj = {v: set() for v in range(14)}
    for u, v in [(9, 0), (9, 3), (10, 0), (10, 1), (11, 0), (11, 2),
                 (1, 4), (2, 5), (3, 6), (12, 4), (12, 5), (13, 5), (13, 6)]:
        add_edge(adj, u, v)
    return adj, set(range(9)), set(range(9, 14))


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

    adj, A, B = fixture_branching()
    assert find_path_exchange(adj, A, B) is None
    tree_cert = find_tree_exchange(adj, A, B)
    assert tree_cert is not None
    assert len(tree_cert["removed"]) == len(tree_cert["added"]) + 1
    assert verify_two_domination(adj, set(tree_cert["dominating_set"]))
    print("path and branching-tree 2-domination exchanges: PASS")


if __name__ == "__main__":
    main()
