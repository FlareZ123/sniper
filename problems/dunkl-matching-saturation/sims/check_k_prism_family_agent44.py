#!/usr/bin/env python3
"""Independent exact checker for the K_k square K_2 obstruction family.

The all-k theorem is proved in the accompanying Markdown note. This script
exhaustively checks the perfect-matching classification and coefficient
functional for small k. Integer coefficients make the +/-1 witness valid
over every field after applying the canonical map Z -> F.
"""
from itertools import combinations


def graph_edges(k):
    edges = set()
    for i, j in combinations(range(k), 2):
        edges.add((i, j))
        edges.add((k + i, k + j))
    for i in range(k):
        edges.add((i, k + i))
    return edges


def perfect_matchings(k, edges):
    adj = [set() for _ in range(2 * k)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)

    def rec(remaining):
        if not remaining:
            yield ()
            return
        u = remaining[0]
        rem = set(remaining[1:])
        for v in sorted(adj[u] & rem):
            rest = tuple(x for x in remaining[1:] if x != v)
            for tail in rec(rest):
                yield ((u, v),) + tail

    yield from rec(tuple(range(2 * k)))


def cut_t1(k):
    return {i for i in range(k) if i != 1} | {k}


def cut_t2(k):
    return {i for i in range(k) if i != 0} | {k + 1}


def orient(k, edge):
    """One global orientation; the nonvertical edge b_0-a_1 is reversed."""
    u, v = edge
    if u >= k and v < k:
        u, v = v, u
    if u < k and v >= k:
        if (u, v) == (1, k):
            return (v, u)
        return (u, v)
    return (min(u, v), max(u, v))


def coefficient(k, cut, matching):
    """Coefficient of x_cut in the product of oriented edge differences."""
    value = 1
    for edge in matching:
        u, v = orient(k, edge)
        u_in, v_in = u in cut, v in cut
        if u_in == v_in:
            return 0
        value *= 1 if u_in else -1
    return value


def normalized(matching):
    return frozenset(tuple(sorted(edge)) for edge in matching)


def connected_after_delete(k, deleted, edges):
    remaining = set(range(2 * k)) - set(deleted)
    if not remaining:
        return True
    adj = {v: set() for v in remaining}
    for u, v in edges:
        if u in remaining and v in remaining:
            adj[u].add(v)
            adj[v].add(u)
    start = next(iter(remaining))
    seen = {start}
    stack = [start]
    while stack:
        u = stack.pop()
        for v in adj[u] - seen:
            seen.add(v)
            stack.append(v)
    return seen == remaining


def verify_connectivity(k):
    edges = graph_edges(k)
    for r in range(k):
        for deleted in combinations(range(2 * k), r):
            assert connected_after_delete(k, deleted, edges), (k, deleted)


def verify_matchings(k):
    edges = graph_edges(k)
    t1, t2 = cut_t1(k), cut_t2(k)
    m0 = [(0, 1), (k, k + 1)] + [(i, k + i) for i in range(2, k)]
    mstar = [(0, k + 2), (k, 1), (2, k + 1)] + [
        (i, k + i) for i in range(3, k)
    ]
    universe = set(range(2 * k))
    assert len(m0) == k and {v for e in m0 for v in e} == universe
    assert len(mstar) == k and {v for e in mstar for v in e} == universe

    m0_key = normalized(m0)
    crossings1, crossings2 = [], []
    count = 0
    for matching in perfect_matchings(k, edges):
        count += 1
        c1 = coefficient(k, t1, matching)
        c2 = coefficient(k, t2, matching)
        assert c1 - c2 == 0, (k, matching, c1, c2)
        if c1:
            crossings1.append(normalized(matching))
        if c2:
            crossings2.append(normalized(matching)

    assert crossings1 == [m0_key], (k, "T1 crossings", crossings1)
    assert crossings2 == [m0_key], (k, "T2 crossings", crossings2)
    assert coefficient(k, t1, m0) == 1
    assert coefficient(k, t2, m0) == 1
    assert coefficient(k, t1, mstar) == 1
    assert coefficient(k, t2, mstar) == 0
    return count


def main():
    for k in range(3, 10):
        count = verify_matchings(k)
        if k <= 8:
            verify_connectivity(k)
            connectivity = "connectivity deletion check passed"
        else:
            connectivity = "connectivity checked analytically"
        print(
            f"k={k}: {count} perfect matchings; "
            f"unique T1/T2 crossing=M0; L(M0)=0; L(M*)=1; {connectivity}"
        )


if __name__ == "__main__":
    main()
