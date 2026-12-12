#!/usr/bin/env python3
"""Independent exact enumeration of the diameter >= 9 width-profile cap.

This checks the finite arithmetic inequality used for Problem 15 at n=20..30.
It does not prove the graph-theoretic BFS-layer reduction; that reduction is
stated and justified in im-results/p15-reviewB-agent46.md.
"""
from math import prod


def balanced(k: int, total: int) -> int:
    """Maximum product of k nonnegative integers with sum at most total."""
    if total < k:
        return 0
    q, r = divmod(total, k)
    return q ** (k - r) * (q + 1) ** r


def compositions(total: int, parts: int, prefix=()):
    """Positive ordered compositions of total into exactly parts terms."""
    if parts == 0:
        if total == 0:
            yield prefix
        return
    for first in range(1, total - parts + 2):
        yield from compositions(total - first, parts - 1, prefix + (first,))


def width_cap(columns: int, widths: tuple[int, ...]) -> int:
    """Upper bound on geodesics through the root row for one BFS profile."""
    diameter = len(widths) - 1
    single_row_columns = columns - diameter + 1
    total = 1 + single_row_columns + single_row_columns * (single_row_columns - 1) // 2

    for j in range(1, diameter + 1):
        trace_count = prod(widths[1 : j + 1])
        marked_budget = columns - max(0, diameter - j - 1)
        total += trace_count * balanced(j + 2, marked_budget + 2)

    for i in range(1, diameter + 1):
        for j in range(i, diameter + 1):
            trace_count = prod(w * (w - 1) for w in widths[1 : i + 1])
            trace_count *= prod(widths[i + 1 : j + 1])
            if i == j:
                trace_count //= 2
            marked_budget = columns - max(0, diameter - j - 1)
            total += trace_count * balanced(i + j + 2, marked_budget + 2)
    return total


def target(n: int) -> int:
    if n % 3 == 0:
        k = (n - 6) // 3
        return (121 * 3**k + 66 * k - 9) // 4
    if n % 3 == 1:
        k = (n - 10) // 3
        return (529 * 3**k + 66 * k + 31) // 4
    k = (n - 8) // 3
    return (253 * 3**k + 66 * k + 11) // 4


def main() -> None:
    for n in range(20, 31):
        gap = target(n) - target(n - 1)
        worst = (0, 0, 0)
        profile_count = 0
        for rows in range(10, n // 2 + 1):
            columns = n - rows
            for diameter in range(9, rows):
                for tail in compositions(rows - 1, diameter):
                    profile_count += 1
                    cap = width_cap(columns, (1,) + tail)
                    worst = max(worst, (cap, rows, diameter))
        assert worst[0] < gap, (n, gap, worst)
        print(
            f"n={n} gap={gap} profiles={profile_count} "
            f"max_cap={worst[0]} rows={worst[1]} diameter={worst[2]} PASS"
        )


if __name__ == "__main__":
    main()
