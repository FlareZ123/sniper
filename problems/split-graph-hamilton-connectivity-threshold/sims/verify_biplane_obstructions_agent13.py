#!/usr/bin/env python3
"""Verify explicit biplanes and their forbidden-star split-graph obstructions."""

from itertools import combinations


def designs():
    # 2-(4,3,2): all complements of singleton points.
    w3 = tuple(range(4))
    b3 = [frozenset(set(w3) - {x}) for x in w3]
    yield 3, w3, b3

    # 2-(7,4,2): complements of the seven lines of PG(2,2).
    w4 = tuple(range(1, 8))
    lines = {frozenset((a, b, a ^ b)) for a, b in combinations(w4, 2)}
    b4 = [frozenset(set(w4) - set(line)) for line in lines]
    yield 4, w4, b4

    # 2-(11,5,2): cyclic difference set used by Tian--Dong.
    v5 = 11
    d5 = {1, 3, 4, 5, 9}
    w5 = tuple(range(v5))
    b5 = [frozenset((i + d) % v5 for d in d5) for i in w5]
    yield 5, w5, b5

    # 2-(16,6,2): Kummer configuration on a 4x4 array.
    w6 = tuple((i, j) for i in range(4) for j in range(4))
    b6 = []
    for i, j in w6:
        block = {(i, k) for k in range(4) if k != j}
        block.update((k, j) for k in range(4) if k != i)
        b6.append(frozenset(block))
    yield 6, w6, b6


def verify_biplane(r, points, blocks):
    v = r * (r - 1) // 2 + 1
    assert len(points) == len(blocks) == v
    assert len(set(blocks)) == v
    assert all(len(block) == r for block in blocks)
    assert all(sum(point in block for block in blocks) == r for point in points)
    for x, y in combinations(points, 2):
        assert sum(x in block and y in block for block in blocks) == 2


def verify_forbidden_induced_subgraphs(r, points, blocks):
    """Check that the clique-completion has no induced K_(1,r+1) or K_(1,r+1)+e."""
    block_points = [set(block) for block in blocks]
    point_blocks = {
        point: {j for j, block in enumerate(blocks) if point in block}
        for point in points
    }

    # A J-centre has degree r, so it cannot be the centre of either forbidden
    # (r+2)-vertex graph. Check every possible leaf set at every W-centre.
    for point in points:
        neighbors = (
            [("w", other) for other in points if other != point]
            + [("j", j) for j in point_blocks[point]]
        )
        for leaves in combinations(neighbors, r + 1):
            leaf_edges = 0
            for a, b in combinations(leaves, 2):
                if a[0] == b[0] == "w":
                    leaf_edges += 1
                elif a[0] == "w" and b[0] == "j":
                    leaf_edges += int(a[1] in block_points[b[1]])
                elif a[0] == "j" and b[0] == "w":
                    leaf_edges += int(b[1] in block_points[a[1]])
                if leaf_edges > 1:
                    break
            assert leaf_edges > 1, (
                f"forbidden induced subgraph at centre {point}: {leaves}"
            )



def find_two_matching(points, blocks):
    """Return a 2-matching saturating every block-vertex by integral max-flow."""
    n, m = len(blocks), len(points)
    source, j0, w0, sink = 0, 1, 1 + n, 1 + n + m
    size = sink + 1
    residual = [[0] * size for _ in range(size)]

    for j in range(n):
        residual[source][j0 + j] = 2
    for j, block in enumerate(blocks):
        for w, point in enumerate(points):
            if point in block:
                residual[j0 + j][w0 + w] = 1
    for w in range(m):
        residual[w0 + w][sink] = 2

    value = 0
    while True:
        parent = [-1] * size
        parent[source] = source
        queue = [source]
        for u in queue:
            for v, capacity in enumerate(residual[u]):
                if capacity > 0 and parent[v] == -1:
                    parent[v] = u
                    queue.append(v)
                    if v == sink:
                        break
            if parent[sink] != -1:
                break
        if parent[sink] == -1:
            break

        amount, v = 10**9, sink
        while v != source:
            u = parent[v]
            amount = min(amount, residual[u][v])
            v = u
        v = sink
        while v != source:
            u = parent[v]
            residual[u][v] -= amount
            residual[v][u] += amount
            v = u
        value += amount

    chosen = {
        (j, w)
        for j, block in enumerate(blocks)
        for w, point in enumerate(points)
        if point in block and residual[j0 + j][w0 + w] == 0
    }
    assert value == 2 * n
    assert all(sum(jj == j for jj, _ in chosen) == 2 for j in range(n))
    assert all(sum(ww == w for _, ww in chosen) <= 2 for w in range(m))
    return chosen


def main():
    for r, points, blocks in designs():
        verify_biplane(r, points, blocks)
        verify_forbidden_induced_subgraphs(r, points, blocks)
        factor = find_two_matching(points, blocks)
        v = len(points)
        print(
            f"r={r}: biplane 2-({v},{r},2) PASS; "
            f"incidence 2-matching PASS ({len(factor)} edges); "
            f"split-graph order={2*v}; "
            f"not Hamilton-connected (two W endpoints); "
            f"n_HC(r)>={2*v+1}"
        )


if __name__ == "__main__":
    main()
