#!/usr/bin/env python3
"""Exact finite audit of common-center translated singleton fibers."""
from itertools import combinations


def add(a, b):
    return {x + y for x in a for y in b}


def neg(a):
    return {-x for x in a}


def add_vec(a, b):
    return {tuple(x[i] + y[i] for i in range(len(x))) for x in a for y in b}


def neg_vec(a):
    return {tuple(-v for v in x) for x in a}


def check(A, c, r, offsets):
    m = len(A)
    Q = A & {c - x for x in A}
    C = A - Q
    p = len(C)
    dA = len(add(A, A)) - len(add(A, neg(A)))
    assert dA <= p * (p + 1) // 2, (A, c, p, dA)
    X = {(a,) + (0,) * r for a in A}
    for i, u in enumerate(offsets):
        axis = tuple(1 if j == i else 0 for j in range(r))
        X.add((u,) + axis)
        X.add((c - u,) + tuple(-v for v in axis))
    dX = len(add_vec(X, X)) - len(add_vec(X, neg_vec(X)))
    expected = dA - 2 * r * p + (1 if c not in add(A, A) else 0)
    assert dX == expected, (A, c, r, offsets, dX, expected)
    if dX > 0:
        assert m >= 4 * r, (A, c, r, m, p, dA, dX)
    return dX


def a144_core(s):
    L = s * s
    B = ({-L + j * s for j in range(2 * s + 1)}
         | set(range(-L, -L + s))
         | set(range(L - s + 1, L + 1)))
    C = {4 * b for b in B} | {4 * L - 2, -4 * L + 2}
    Q = {4 * i + 1 for i in range(-L, L + 1)}
    return C | Q


def main():
    universe = list(range(-3, 4))
    subsets = [set(c) for n in range(1, 8) for c in combinations(universe, n)]
    core_cases = 0
    construction_cases = 0
    for A in subsets:
        for c in range(-5, 6):
            Q = A & {c - x for x in A}
            p = len(A - Q)
            dA = len(add(A, A)) - len(add(A, neg(A)))
            assert dA <= p * (p + 1) // 2, (A, c, p, dA)
            core_cases += 1
            for r in (1, 2, 3):
                check(A, c, r, list(range(r)))
                construction_cases += 1

    a0 = {0, 2, 3, 4, 7, 11, 12, 14}
    p0 = len(a0 - {14 - x for x in a0})
    d0 = len(add(a0, a0)) - len(add(a0, neg(a0)))
    assert (p0, d0) == (1, 1)
    assert check(a0, 14, 1, [0]) == -1

    controls = []
    for s in (4, 6, 8):
        A = a144_core(s)
        c = 2
        for r in (1, 2, 3):
            d = check(A, c, r, list(range(r)))
            controls.append((s, r, len(A), d))
    assert any(d > 0 for _, _, _, d in controls)
    print(f"PASS: {core_cases} core/center cap cases; {construction_cases} construction cases")
    print("A144 controls (s, r, |A|, surplus):", controls)


if __name__ == "__main__":
    main()
