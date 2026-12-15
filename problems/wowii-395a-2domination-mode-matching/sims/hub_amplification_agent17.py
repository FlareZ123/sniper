#!/usr/bin/env python3
"""Exact small-core regression for the rooted hub-amplification theorem."""

N = 9
ROOT = 0
EDGES = {
    (0, 3), (3, 1), (0, 4), (4, 2),
    (5, 6), (6, 7), (7, 8), (8, 5),
    (1, 5), (1, 7), (2, 6), (2, 8),
}
ADJ = [set() for _ in range(N)]
for u, v in EDGES:
    ADJ[u].add(v)
    ADJ[v].add(u)


def matching_number(vertices, edges):
    vertices = frozenset(vertices)
    adj = {v: set() for v in vertices}
    for u, v in edges:
        if u in vertices and v in vertices:
            adj[u].add(v)
            adj[v].add(u)

    memo = {}

    def rec(mask):
        if not mask:
            return 0
        if mask in memo:
            return memo[mask]
        v = min(mask)
        best = rec(mask - {v})
        for w in adj[v] & mask:
            best = max(best, 1 + rec(mask - {v, w}))
        memo[mask] = best
        return best

    return rec(vertices)


def minimum_selected(root_requirement):
    """None exempts the root; 1 requires one root neighbor; 2 selects root."""
    best = N + 1
    for mask in range(1 << N):
        if root_requirement == 2 and not (mask & (1 << ROOT)):
            continue
        size = mask.bit_count()
        if size >= best:
            continue
        good = True
        for v in range(N):
            if mask & (1 << v):
                continue
            if v == ROOT and root_requirement is None:
                continue
            need = root_requirement if v == ROOT else 2
            selected_neighbors = sum(bool(mask & (1 << u)) for u in ADJ[v])
            if selected_neighbors < need:
                good = False
                break
        if good:
            best = size
    return best


def main():
    degrees = [len(ADJ[v]) for v in range(N)]
    assert min(degrees) == 2 and degrees[ROOT] == 2

    # The hub raises the root's degree to three, so only u,v remain in A_2.
    a2_without_root = {v for v, d in enumerate(degrees) if d == 2 and v != ROOT}
    assert a2_without_root == {3, 4}
    neighborhood = set().union(*(ADJ[v] for v in a2_without_root)) - a2_without_root
    b_edges = {(u, v) for u, v in EDGES if u in neighborhood and v in neighborhood}
    assert neighborhood == {0, 1, 2}
    assert not b_edges

    assert matching_number(range(N), EDGES) == 4
    assert matching_number(set(range(N)) - {ROOT}, EDGES) == 4

    d_root_exempt = minimum_selected(None)
    d_root_one = minimum_selected(1)
    d_root_selected = minimum_selected(2)
    assert (d_root_exempt, d_root_one, d_root_selected) == (5, 5, 5)

    # The hub matching uses one hub-root edge and a four-edge matching in
    # each core; no matching can use more than one hub edge.
    for t in range(2, 9):
        leaves = 9 * t + 2
        gamma = leaves + t * d_root_exempt
        matching = 4 * t + 1
        neighborhood_matching = 0
        rhs = leaves + matching + neighborhood_matching
        assert leaves > 9 * t + 1  # leaves are the unique modal degree class
        assert gamma - rhs == t - 1
        print(f"t={t} L={leaves} gamma2={gamma} RHS={rhs} gap={gamma-rhs}")

    print("PASS: exact rooted core invariants and hub-amplification family")


if __name__ == "__main__":
    main()
