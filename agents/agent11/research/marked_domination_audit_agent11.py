#!/usr/bin/env python3
"""Independent exact regression for elementary base cases of Prop. 2.1.

Finite corroboration only: this does not verify the minimum-counterexample
reduction or the unbounded structural argument in Sections 3--4.
"""


def graph_masks(n, edges):
    closed = [1 << i for i in range(n)]
    deg = [0] * n
    for u, v in edges:
        closed[u] |= 1 << v
        closed[v] |= 1 << u
        deg[u] += 1
        deg[v] += 1
    return closed, deg


def min_marked_domination(n, closed, marks):
    # Marked vertices may be selected; only unmarked vertices need domination.
    need = ((1 << n) - 1) ^ marks
    best = n + 1
    for chosen in range(1 << n):
        size = chosen.bit_count()
        if size >= best:
            continue
        covered = 0
        remaining = chosen
        while remaining:
            bit = remaining & -remaining
            covered |= closed[bit.bit_length() - 1]
            remaining ^= bit
        if need & ~covered == 0:
            best = size
    return best


def cyclic_gaps(n, marks):
    positions = [i for i in range(n) if (marks >> i) & 1]
    if not positions:
        return []
    return [
        (positions[(i + 1) % len(positions)] - positions[i]) % n
        for i in range(len(positions))
    ]


def check_component(n, edges, kind):
    closed, degrees = graph_masks(n, edges)
    assert all(degree <= 3 for degree in degrees)
    checked = 0
    for marks in range(1 << n):
        weight = sum(
            4 if (marks >> i) & 1 else (12, 8, 5, 4)[degree]
            for i, degree in enumerate(degrees)
        )
        gamma = min_marked_domination(n, closed, marks)
        c7 = int(kind == "cycle" and n == 7 and marks == 0)
        special = int(kind == "cycle" and marks != 0)
        gaps = cyclic_gaps(n, marks) if kind == "cycle" else []
        exceptional = int(kind == "cycle" and n == 8 and sorted(gaps) == [2, 3, 3])
        rhs = weight + c7 - 2 * special + exceptional
        if 12 * gamma > rhs:
            raise AssertionError(
                (kind, n, marks, gamma, weight, c7, special, exceptional, rhs)
            )
        checked += 1
    return checked


def main():
    total = 0
    for n in range(1, 11):
        edges = [(i, i + 1) for i in range(n - 1)]
        total += check_component(n, edges, "path")
    for n in range(6, 11):
        edges = [(i, (i + 1) % n) for i in range(n)]
        total += check_component(n, edges, "cycle")
    # Terminal cubic reduction: six distinct degree-two boundary vertices.
    for n in range(14, 501, 2):
        assert 6 * 5 + (n - 10) * 4 == 4 * n - 10
        assert 12 + (4 * n - 10) == 4 * n + 2
        assert (4 * n + 2) // 4 == n
    print(
        f"PASS: {total} exact marked path/cycle instances; "
        "terminal cubic arithmetic n=14..500 step 2"
    )


if __name__ == "__main__":
    main()
