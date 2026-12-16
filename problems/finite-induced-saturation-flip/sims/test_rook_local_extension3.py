#!/usr/bin/env python3
"""Exhaustive local classification for the 4x4 rook-graph neighborhood."""
from itertools import combinations

N = 8
EDGES = list(combinations(range(N), 2))
A = {2, 3, 4}
B = {5, 6, 7}
FIXED = {tuple(sorted(e)) for e in combinations(A, 2)} | {
    tuple(sorted(e)) for e in combinations(B, 2)
}
FORBIDDEN = {tuple(sorted((u, v))) for u in A for v in B}
FREE = [e for e in EDGES if e not in FIXED and e not in FORBIDDEN]


def is_two_triangles(adj, remaining):
    vertices = list(remaining)
    degrees = {
        u: sum(tuple(sorted((u, v))) in adj for v in vertices if v != u)
        for u in vertices
    }
    if any(d != 2 for d in degrees.values()):
        return False

    unseen = set(vertices)
    component_sizes = []
    while unseen:
        stack = [unseen.pop()]
        size = 0
        while stack:
            u = stack.pop()
            size += 1
            neighbors = [
                v for v in list(unseen)
                if tuple(sorted((u, v))) in adj
            ]
            for v in neighbors:
                unseen.remove(v)
                stack.append(v)
        component_sizes.append(size)
    return sorted(component_sizes) == [3, 3]


def is_two_k4(adj):
    degrees = {
        u: sum(tuple(sorted((u, v))) in adj for v in range(N) if v != u)
        for u in range(N)
    }
    if any(d != 3 for d in degrees.values()):
        return False
    unseen = set(range(N))
    sizes = []
    while unseen:
        stack = [unseen.pop()]
        size = 0
        while stack:
            u = stack.pop()
            size += 1
            neighbors = [
                v for v in list(unseen)
                if tuple(sorted((u, v))) in adj
            ]
            for v in neighbors:
                unseen.remove(v)
                stack.append(v)
        sizes.append(size)
    return sorted(sizes) == [4, 4]


def main():
    assert len(FREE) == 13
    survivors = 0
    for mask in range(1 << len(FREE)):
        adj = set(FIXED)
        for bit, edge in enumerate(FREE):
            if (mask >> bit) & 1:
                adj.add(edge)

        admissible = [
            (u, v) for u, v in EDGES
            if is_two_triangles(
                adj, [x for x in range(N) if x not in (u, v)]
            )
        ]
        covered = all(
            any(u in pair for pair in admissible) for u in range(N)
        )
        if covered:
            survivors += 1
            assert is_two_k4(adj), (mask, admissible, sorted(adj))

    assert survivors == 2, survivors
    print(
        "rook local classification PASS: 8192 candidates, "
        "2 labelled survivors, both 2K4"
    )


if __name__ == "__main__":
    main()
