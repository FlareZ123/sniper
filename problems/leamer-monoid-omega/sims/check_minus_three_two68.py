#!/usr/bin/env python3
"""Exact residue and literal-monoid regressions for p=3h-1, numerator -3."""

from collections import defaultdict


def error(p: int, j: int) -> int:
    return (3 * j) % p


def records(p: int) -> list[int]:
    out = []
    best = p
    for j in range(1, p + 1):
        e = error(p, j)
        if e < best:
            out.append(j)
            best = e
    return out


def check_residues() -> tuple[int, int, int]:
    cases = positions = threshold_cases = 0
    for h in range(3, 5001):
        p = 3 * h - 1
        assert records(p) == [1, h, p], (h, records(p))
        for j in range(1, p + 1):
            e = error(p, j)
            if j < h:
                assert e == 3 * j
            elif j == h:
                assert e == 1
            elif j < p:
                assert e >= 2
            else:
                assert e == 0
            cases += 1
        exceptional = {h - 1, 2 * h - 1, p - 1}
        for t in range(p):
            assert (error(p, t) >= p - 3) == (t in exceptional), (h, t)
            threshold_cases += 1
        positions += 3
    return cases, positions, threshold_cases


def check_small_monoid(p: int, a: int, g: int = 1) -> tuple[int, int]:
    """Exhaustively check ordinary tall atoms in a bounded literal monoid."""
    h = (p + 1) // 3
    k = p * g
    delta = (a * p - 3) * g
    beta = delta + k
    M = p * beta + 1
    T = (M - 1) // beta
    step = M + beta
    D = a * p - 3
    xmax = (D + 1) * M + 2 * k
    ymax = xmax + T * step

    gamma = [False] * (ymax + 1)
    gamma[0] = True
    for n in range(1, ymax + 1):
        gamma[n] = any(n >= v and gamma[n - v] for v in range(M, M + k + 1))

    by_height = defaultdict(set)
    for x in range(1, xmax + 1):
        if not gamma[x]:
            continue
        height = 0
        while height < T and gamma[x + (height + 1) * step]:
            height += 1
        for j in range(1, height + 1):
            by_height[j].add(x)

    found = set()
    for j in range(2, T + 1):
        for x in by_height[j]:
            reducible = any(
                x1 < x and x - x1 in by_height[j - i]
                for i in range(1, j)
                for x1 in by_height[i]
            )
            if not reducible:
                q, B = divmod(x, M)
                if k * q - B >= delta * j:
                    found.add((q, B, j))

    expected = {(a * h - 1, R, h) for R in range(g + 1)} | {(D, 0, p)}
    assert found == expected, (p, a, g, found, expected)
    return sum(map(len, by_height.values())), len(found)


if __name__ == "__main__":
    cases, positions, threshold_cases = check_residues()
    print(f"PASS: {cases:,} strict-record residues; {positions:,} record positions; h=3..5000")
    print(f"PASS: {threshold_cases:,} a=1 small-deficit boundary residues")
    profiles = [
        (8, 1, 1), (8, 2, 1), (8, 1, 2), (8, 2, 2),
        (11, 1, 1), (11, 2, 1), (14, 1, 1), (17, 1, 1),
    ]
    for profile in profiles:
        cells, atoms = check_small_monoid(*profile)
        print(f"PASS: literal monoid p,a,g={profile}, {cells:,} members, {atoms} ordinary tall atoms")
