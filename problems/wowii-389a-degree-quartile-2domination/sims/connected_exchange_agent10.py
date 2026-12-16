#!/usr/bin/env python3
r"""Complete bounded search for connected crossing-certified 2-domination exchanges.

For a fixed cut A|B, an exchange is U subset A, S subset B, with
D=(A\U) union S. A crossing certificate requires every b outside S to
retain at least two A-neighbours outside U. The search enumerates every
connected U-S incidence set up to a stated total-vertex bound.
"""
from __future__ import annotations

from collections import deque
from itertools import combinations
import random


def verify_two_domination(adj: dict[int, set[int]], chosen: set[int]) -> bool:
    return all(v in chosen or len(adj[v] & chosen) >= 2 for v in adj)


def normalize_unit_margin(adj: dict[int, set[int]], side_a: set[int], side_b: set[int],
                          removed: set[int], added: set[int]):
    """Normalize any strict 2-domination exchange to margin one by monotonicity."""
    if not removed <= side_a or not added <= side_b or len(removed) <= len(added):
        raise ValueError("not a strict exchange across the supplied cut")
    unit_removed = set(sorted(removed)[:len(added) + 1])
    D = (side_a - unit_removed) | added
    if not verify_two_domination(adj, D):
        raise AssertionError("monotonicity normalization failed")
    return {"removed": tuple(sorted(unit_removed)), "added": tuple(sorted(added)),
            "dominating_set": tuple(sorted(D)), "improvement": 1}


def find_connected_exchange(adj: dict[int, set[int]], side_a: set[int], side_b: set[int],
                            max_vertices: int = 12, max_states: int = 100000):
    if side_a & side_b or set(adj) != side_a | side_b:
        raise ValueError("A and B must partition the graph")
    if any(v not in adj[u] for u in adj for v in adj[u]):
        raise ValueError("adjacency must be symmetric")
    if any(len(adj[b] & side_a) < 2 for b in side_b):
        raise ValueError("every B vertex must have at least two crossing neighbours")
    cross = {b: adj[b] & side_a for b in side_b}
    seen: set[tuple[frozenset[int], frozenset[int]]] = set()
    queue = deque((frozenset({a}), frozenset()) for a in sorted(side_a))
    states = 0

    while queue:
        U, S = queue.popleft()
        key = (U, S)
        if key in seen:
            continue
        seen.add(key)
        states += 1
        if states > max_states:
            return {"status": "state-limit", "states_examined": states - 1}

        if len(U) == len(S) + 1:
            if all(len(cross[b] - U) >= 2 for b in side_b - S):
                D = (side_a - set(U)) | set(S)
                if verify_two_domination(adj, D):
                    return {"status": "found", "removed": tuple(sorted(U)),
                            "added": tuple(sorted(S)), "dominating_set": tuple(sorted(D)),
                            "improvement": 1, "states_examined": states}

        if len(U) + len(S) >= max_vertices:
            continue
        frontier_b = {b for b in side_b - S if cross[b] & U}
        frontier_a = {a for b in S for a in cross[b] if a not in U}
        for b in sorted(frontier_b):
            queue.append((U, S | {b}))
        for a in sorted(frontier_a):
            queue.append((U | {a}, S))

    return {"status": "none-within-bound", "states_examined": states}


def brute_exchange_exists(adj, A, B):
    for ru in range(1, len(A) + 1):
        for U0 in combinations(sorted(A), ru):
            U = set(U0)
            for rs in range(len(B) + 1):
                for S0 in combinations(sorted(B), rs):
                    S = set(S0)
                    if len(U) <= len(S):
                        continue
                    if any(len((adj[b] & A) - U) < 2 for b in B - S):
                        continue
                    D = (A - U) | S
                    if verify_two_domination(adj, D):
                        return True
    return False


def random_small_regression():
    rng = random.Random(389010)
    for _ in range(300):
        A, B = set(range(4)), set(range(4, 7))
        adj = {v: set() for v in A | B}
        for b in B:
            ns = set(rng.sample(sorted(A), rng.randint(2, 4)))
            for a in ns:
                adj[a].add(b); adj[b].add(a)
        for a, a2 in combinations(sorted(A), 2):
            if rng.random() < 0.25:
                adj[a].add(a2); adj[a2].add(a)
        for b, b2 in combinations(sorted(B), 2):
            if rng.random() < 0.25:
                adj[b].add(b2); adj[b2].add(b)
        expected = brute_exchange_exists(adj, A, B)
        got = find_connected_exchange(adj, A, B, max_vertices=7)
        assert (got["status"] == "found") == expected, (adj, expected, got)


def exhaustive_three_by_three_regression():
    A, B = set(range(3)), set(range(3, 6))
    choices = [set(c) for r in (2, 3) for c in combinations(sorted(A), r)]
    checked = 0
    for n0 in choices:
        for n1 in choices:
            for n2 in choices:
                for internal_mask in range(1 << 3):
                    adj = {v: set() for v in A | B}
                    for b, ns in zip(sorted(B), (n0, n1, n2)):
                        for a in ns:
                            adj[a].add(b); adj[b].add(a)
                    pairs = list(combinations(sorted(A), 2))
                    for bit, (a, a2) in enumerate(pairs):
                        if internal_mask & (1 << bit):
                            adj[a].add(a2); adj[a2].add(a)
                    expected = brute_exchange_exists(adj, A, B)
                    got = find_connected_exchange(adj, A, B, max_vertices=6)
                    assert (got["status"] == "found") == expected, (adj, expected, got)
                    checked += 1
    assert checked == 512
    return checked


def unit_margin_normalization_fixture():
    A, B = set(range(6)), {6, 7}
    adj = {v: set() for v in A | B}
    for u, v in [(0, 3), (1, 4), (2, 5), (6, 0), (6, 1), (6, 2), (7, 3), (7, 4)]:
        adj[u].add(v); adj[v].add(u)
    U, S = {0, 1, 2}, {6}
    D = (A - U) | S
    assert verify_two_domination(adj, D)
    normalized = normalize_unit_margin(adj, A, B, U, S)
    assert len(normalized["removed"]) == len(normalized["added"]) + 1
    assert verify_two_domination(adj, set(normalized["dominating_set"]))


def fixtures():
    A, B = set(range(9)), set(range(9, 14))
    adj = {v: set() for v in A | B}
    for u, v in [(9, 0), (9, 3), (10, 0), (10, 1), (11, 0), (11, 2),
                 (1, 4), (2, 5), (3, 6), (12, 4), (12, 5), (13, 5), (13, 6)]:
        adj[u].add(v); adj[v].add(u)
    cert = find_connected_exchange(adj, A, B, max_vertices=8)
    assert cert["status"] == "found"
    assert len(cert["removed"]) == len(cert["added"]) + 1
    assert verify_two_domination(adj, set(cert["dominating_set"]))
    random_small_regression()
    unit_margin_normalization_fixture()
    assert exhaustive_three_by_three_regression() == 512


if __name__ == "__main__":
    fixtures()
    print("connected unit-margin exchange search, normalization, 512 exhaustive and 300 seeded regressions: PASS")
