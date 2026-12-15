#!/usr/bin/env python3
"""Reproduce the K=3, m=20 odd-coset counterexample.

The exact Fourier calculation is explained in odd-coset-counterexample-agent48.md.
This script checks the integer fooling identity, the closed-form spectral support
count, and a modular-rank lower certificate.
"""

K, M, V = 3, 20, 10
PRIME = 1009


def selector(x: int) -> int:
    return int(x % K == 1)


def f(x: int, y: int) -> int:
    x %= K
    y %= M
    if y % 2 == 0:
        return int(y == 0) - selector(x)
    return int(y == 5)


def verify_fooling_identity() -> None:
    for x in range(K):
        for y in range(M):
            product = f(x, y) * f(-x, -y)
            expected = int(x == 0 and y == 0)
            assert product == expected, (x, y, product, expected)


def spectral_nonzero(a: int, b: int) -> bool:
    if a % K:
        return b % M in (0, 10)
    if b % M in (0, 10):
        return True
    return b % 4 != 2


def verify_spectral_count() -> None:
    support = [
        (a, b)
        for a in range(K)
        for b in range(M)
        if spectral_nonzero(a, b)
    ]
    assert len(support) == 20
    assert sum(a == 0 for a, _ in support) == 16
    assert sum(a != 0 for a, _ in support) == 4


def modular_rank(matrix: list[list[int]], prime: int) -> int:
    a = [[value % prime for value in row] for row in matrix]
    rows, cols = len(a), len(a[0])
    rank = 0
    for col in range(cols):
        pivot = next((i for i in range(rank, rows) if a[i][col]), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        inverse = pow(a[rank][col], -1, prime)
        for j in range(col, cols):
            a[rank][j] = a[rank][j] * inverse % prime
        for i in range(rank + 1, rows):
            factor = a[i][col]
            if factor:
                for j in range(col, cols):
                    a[i][j] = (a[i][j] - factor * a[rank][j]) % prime
        rank += 1
        if rank == rows:
            break
    return rank


def verify_modular_rank() -> None:
    group = [(x, y) for x in range(K) for y in range(M)]
    matrix = [
        [f(x2 - x1, y2 - y1) for x2, y2 in group]
        for x1, y1 in group
    ]
    rank = modular_rank(matrix, PRIME)
    assert rank == 20, rank


if __name__ == "__main__":
    verify_fooling_identity()
    verify_spectral_count()
    verify_modular_rank()
    print("PASS: fooling identity, 20 Fourier modes, and modular rank 20")
