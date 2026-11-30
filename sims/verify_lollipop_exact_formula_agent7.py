#!/usr/bin/env python3
"""Exact-rational checks for the all-parameter lollipop HT-index formula.

The manuscript derives a positive-part correction formula valid for every
k >= 2, b >= 1. This script compares it with direct absorbing-chain systems
for all small lollipops and with resistance-derived pairwise sums for two
large lollipops. It is reproducibility support, not the proof.
"""
from fractions import Fraction
from itertools import combinations


def solve_fraction_system(matrix, rhs):
    a = [list(map(Fraction, row)) + [Fraction(value)]
         for row, value in zip(matrix, rhs)]
    n = len(a)
    for col in range(n):
        pivot = next(row for row in range(col, n) if a[row][col])
        a[col], a[pivot] = a[pivot], a[col]
        scale = a[col][col]
        a[col] = [value / scale for value in a[col]]
        for row in range(n):
            if row == col:
                continue
            scale = a[row][col]
            if scale:
                a[row] = [
                    a[row][j] - scale * a[col][j]
                    for j in range(n + 1)
                ]
    return [a[row][-1] for row in range(n)]


def lollipop_adjacency(k, b):
    n = k + b
    adjacency = [set() for _ in range(n)]
    for u, v in combinations(range(k), 2):
        adjacency[u].add(v)
        adjacency[v].add(u)
    adjacency[0].add(k)
    adjacency[k].add(0)
    for j in range(b - 1):
        u, v = k + j, k + j + 1
        adjacency[u].add(v)
        adjacency[v].add(u)
    return adjacency


def exact_ht_index_by_markov_chain(k, b):
    adjacency = lollipop_adjacency(k, b)
    n = k + b
    hitting = [[Fraction(0) for _ in range(n)] for _ in range(n)]
    for target in range(n):
        states = [v for v in range(n) if v != target]
        position = {v: i for i, v in enumerate(states)}
        matrix = [
            [Fraction(int(i == j)) for j in range(n - 1)]
            for i in range(n - 1)
        ]
        for v in states:
            row = position[v]
            degree = len(adjacency[v])
            for w in adjacency[v]:
                if w != target:
                    matrix[row][position[w]] -= Fraction(1, degree)
        solution = solve_fraction_system(matrix, [1] * (n - 1))
        for v in states:
            hitting[v][target] = solution[position[v]]
    return sum(
        (max(hitting[u][v], hitting[v][u])
         for u in range(n) for v in range(u + 1, n)),
        Fraction(0),
    )


def forward_sum(k, b):
    path_pairs = Fraction(b * (b*b - 1) * (b + k*k - k + 1), 6)
    clique_path_pairs = (
        b * (k - 1)**2
        + Fraction(k*k*(k - 1) * b * (b + 1), 2)
        + Fraction(k * b * (b + 1) * (2*b + 1), 6)
    )
    clique_pairs = (
        Fraction(k * (k - 1)**2, 2)
        + Fraction(b * (k - 1) * (k + 2), k)
    )
    return path_pairs + clique_path_pairs + clique_pairs


def lollipop_formula(k, b):
    if k < 2 or b < 1:
        raise ValueError("Require k >= 2 and b >= 1.")
    t = 2*b - k*(k - 1)
    total = forward_sum(k, b)

    # Path-path correction, grouped by u = r+s.
    upper = min(2*b - 1, (t - 1)//2)
    for u in range(3, upper + 1):
        pair_separation_sum = (u - 1)**2//4 - b*max(0, u - b - 1)
        total += (t - 2*u) * pair_separation_sum

    # Anchor-to-path correction.
    a = min(b, max(0, (t - 1)//2))
    total += Fraction(t*a*(a + 1), 2)
    total -= Fraction(a*(a + 1)*(2*a + 1), 3)

    # Non-anchor-clique-to-path correction.
    correction = Fraction(0)
    for s in range(1, b + 1):
        correction += max(Fraction(0), Fraction(4*b, k) + s*(t - 2*s))
    total += (k - 1) * correction
    return total


def pairwise_resistance_identity_sum(k, b):
    """Sum max hitting times from the pairwise identities in the note."""
    total = Fraction(0)
    for r in range(1, b + 1):
        for s in range(r + 1, b + 1):
            forward = Fraction((s-r) * (k*(k-1) + r+s))
            reverse = Fraction((s-r) * (2*b-r-s))
            total += max(forward, reverse)
    for s in range(1, b + 1):
        anchor_forward = Fraction(s * (k*(k-1) + s))
        anchor_reverse = Fraction(s * (2*b-s))
        non_forward = Fraction(k-1 + s * (k*(k-1) + s))
        non_reverse = Fraction(s * (2*b-s) + k-1) + Fraction(4*b, k)
        total += max(anchor_forward, anchor_reverse)
        total += (k-1) * max(non_forward, non_reverse)
    total += (k-1) * max(Fraction(k-1) + Fraction(4*b, k),
                         Fraction(k-1))
    total += Fraction((k-1)*(k-2), 2) * (
        Fraction(k-1) + Fraction(2*b, k)
    )
    return total


def self_test(max_n=12):
    checked = 0
    for n in range(3, max_n + 1):
        for k in range(2, n):
            b = n - k
            direct = exact_ht_index_by_markov_chain(k, b)
            closed = lollipop_formula(k, b)
            assert direct == closed, (n, k, b, direct, closed)
            checked += 1
    print(f"PASS: {checked} exact-rational Markov-chain cases through n={max_n}")

    for k, b in ((279, 221), (558, 442)):
        pairwise = pairwise_resistance_identity_sum(k, b)
        closed = lollipop_formula(k, b)
        assert pairwise == closed, (k, b, pairwise, closed)
        print(f"PASS: k={k}, b={b}, HT={pairwise}")


if __name__ == "__main__":
    self_test()
