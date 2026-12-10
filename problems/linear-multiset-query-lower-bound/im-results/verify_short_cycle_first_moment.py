#!/usr/bin/env python3
"""Exact finite checks for one-arm and two-equal-arm first-moment matrices.

This is supporting evidence only; the general statements are proved in the
accompanying Markdown notes. All arithmetic and rank computations are exact.
"""
from fractions import Fraction
from math import ceil


def trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add(p, q):
    n = max(len(p), len(q))
    return trim([(p[i] if i < len(p) else 0) +
                 (q[i] if i < len(q) else 0) for i in range(n)])


def sub(p, q):
    n = max(len(p), len(q))
    return trim([(p[i] if i < len(p) else 0) -
                 (q[i] if i < len(q) else 0) for i in range(n)])


def mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i + j] += x * y
    return trim(out)


def pad(p, n):
    if len(p) > n:
        raise ValueError("polynomial degree exceeds vertex count")
    return list(p) + [0] * (n - len(p))


def S(k):
    return [1] * k


def R(m):
    return list(range(1, m + 1)) + [1]


def exact_rank(rows):
    a = [[Fraction(x) for x in row] for row in rows]
    nr = len(a)
    nc = len(a[0]) if nr else 0
    rank = 0
    for col in range(nc):
        pivot = next((i for i in range(rank, nr) if a[i][col]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        scale = a[rank][col]
        a[rank] = [x / scale for x in a[rank]]
        for i in range(nr):
            if i != rank and a[i][col]:
                scale = a[i][col]
                a[i] = [x - scale * y for x, y in zip(a[i], a[rank])]
        rank += 1
        if rank == nr:
            break
    return rank


def first_moment_matrix(a, m, equal_arms):
    arm_count = 2 if equal_arms else 1
    n = m + 1 + arm_count * a
    A = S(a + 1)
    Q = mul(A, A) if equal_arms else A
    Q_minus_1 = sub(Q, [1])
    Rm = R(m)
    root = mul(Q, Rm)
    columns = [pad(root, n)]

    for j in range(1, m + 1):
        cycle_pair = mul(S(j), S(m + 1 - j))
        columns.append(pad(sub(root, mul(Q_minus_1, cycle_pair)), n))

    arm_factor = A if equal_arms else [1]
    for _arm in range(arm_count):
        for j in range(1, a + 1):
            arm_sum = mul(arm_factor, S(j))
            arm_pair = mul(S(j), S(a + 1 - j))
            columns.append(pad(sub(add(root, arm_pair), mul(Rm, arm_sum)), n))

    return [[columns[j][i] for j in range(len(columns))] for i in range(n)]


def main():
    max_a = 10
    max_m = 30
    checked_one = 0
    checked_two = 0
    failures = []

    for a in range(1, max_a + 1):
        for m in range(max(4, a + 1), max_m + 1):
            expected = 1 + ceil(m / 2) + a
            rank_one = exact_rank(first_moment_matrix(a, m, False))
            rank_two = exact_rank(first_moment_matrix(a, m, True))
            checked_one += 1
            checked_two += 1
            if rank_one != expected:
                failures.append(("one-arm", a, m, rank_one, expected))
            if rank_two != expected:
                failures.append(("two-equal-arm", a, m, rank_two, expected))

    if failures:
        for failure in failures:
            print("FAIL", *failure)
        raise SystemExit(1)
    print(
        f"PASS: exact rational ranks matched expected symmetry ranks for "
        f"{checked_one} one-arm and {checked_two} two-equal-arm cases "
        f"(1<=a<={max_a}, 4<=m<={max_m}, m>a)."
    )


if __name__ == "__main__":
    main()
