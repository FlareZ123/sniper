#!/usr/bin/env python3
"""Exact constructive large-box conductor for the two-boundary semigroup."""
from itertools import product


def boundary_word(A, factors):
    u = v = 1
    for a in factors:
        u *= a
        v *= A - a
    return u, v


def boundary_bound(A, D):
    assert A >= 2 and D >= 2
    return (A - 1) ** (D // 2 + 1)


def construct_boundary_pair(A, D, U, V):
    assert A >= 2 and D >= 2
    B = boundary_bound(A, D)
    assert U >= B and V >= B
    assert (V - ((-1) ** D) * U) % A == 0
    rho = U % A
    if rho == 0:
        base = []
        u0 = v0 = 0
    else:
        k = (D - 1) // 2
        r = rho if k % 2 == 0 else A - rho
        base = [r] + [A - 1] * k + [1] * (D - 1 - k)
        u0, v0 = boundary_word(A, base)
    assert len(base) in (0, D)
    assert u0 <= B and v0 <= B
    assert (U - u0) % A == 0 and (V - v0) % A == 0
    assert U >= u0 and V >= v0
    x_axis = [A] + [1] * (D - 1)
    y_axis = [0] + [A - 1] * (D - 1)
    nx, ny = (U - u0) // A, (V - v0) // A
    total_u = u0 + nx * boundary_word(A, x_axis)[0] + ny * boundary_word(A, y_axis)[0]
    total_v = v0 + nx * boundary_word(A, x_axis)[1] + ny * boundary_word(A, y_axis)[1]
    assert (total_u, total_v) == (U, V)
    return base, nx, ny


def test_small_exhaustive():
    checked = 0
    for A in range(2, 9):
        for D in range(2, 9):
            B = boundary_bound(A, D)
            for U in range(B, B + 3*A + 1):
                for V in range(B, B + 3*A + 1):
                    if (V - ((-1) ** D) * U) % A == 0:
                        construct_boundary_pair(A, D, U, V)
                        checked += 1
    print(f"PASS: {checked} large-box boundary pairs have explicit word decompositions.")


def test_small_hole():
    A, D, U, V = 3, 2, 1, 1
    generators = {boundary_word(A, factors)
                  for factors in product(range(A + 1), repeat=D)}
    assert (U, V) not in generators
    mixed = [(u, v) for u, v in generators if u > 0 and v > 0]
    axis = [max(u, v) for u, v in generators if (u == 0) != (v == 0)]
    assert min(max(u, v) for u, v in mixed) >= 2
    assert min(axis) >= 3
    print("PASS: (A,D,U,V)=(3,2,1,1) satisfies the congruence but is not in the semigroup.")


if __name__ == "__main__":
    test_small_exhaustive()
    test_small_hole()
