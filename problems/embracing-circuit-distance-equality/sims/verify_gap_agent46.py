#!/usr/bin/env python3
"""Exact finite replay of the rank-r embracing-circuit construction.

This is corroborating computation only; the all-rank determinant argument is
in review-gap-agent46.md.
"""


def det_bareiss(matrix):
    a = [list(map(int, row)) for row in matrix]
    n = len(a)
    sign = 1
    previous = 1
    for k in range(n - 1):
        if a[k][k] == 0:
            pivot_row = next((i for i in range(k + 1, n) if a[i][k]), None)
            if pivot_row is None:
                return 0
            a[k], a[pivot_row] = a[pivot_row], a[k]
            sign = -sign
        pivot = a[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = a[i][j] * pivot - a[i][k] * a[k][j]
                if numerator % previous:
                    raise ArithmeticError("Bareiss division was not exact")
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[n - 1][n - 1]


def vectors(rank):
    def padded(first, second, third):
        return tuple([first, second, third] + [0] * (rank - 3))

    e = tuple([-1] + [0] * (rank - 1))
    a = padded(1, 1, 0)
    b = padded(1, -1, 0)
    c = padded(1, 0, 1)
    d = padded(1, 0, -1)
    u = padded(1, 1, 1)
    v = padded(1, 2, 1)
    p = []
    q = []
    for i in range(3, rank):
        pi = [0] * rank
        pi[0], pi[i] = 1, 1
        qi = [0] * rank
        qi[0], qi[i] = 1, 2
        p.append(tuple(pi))
        q.append(tuple(qi))
    return e, a, b, c, d, u, v, p, q


def determinant_of_columns(columns):
    rank = len(columns)
    return det_bareiss([[column[row] for column in columns]
                        for row in range(rank)])


def is_parallel(x, y):
    return all(x[j] * y[0] == y[j] * x[0] for j in range(len(x)))


def check_rank(rank):
    e, a, b, c, d, u, v, p, q = vectors(rank)
    b0 = [a, b, u] + p
    b1 = [a, b, c] + p
    b2 = [a, c, d] + p
    b3 = [c, d, v] + p
    assert determinant_of_columns(b0) == -2
    assert determinant_of_columns(b1) == -2
    assert determinant_of_columns(b2) == 2
    assert determinant_of_columns(b3) == 4
    assert determinant_of_columns([c, d, v] + q) == 4 * (2 ** (rank - 3))

    path = [b0, b1, b2, b3]
    for i in range(rank - 3):
        next_basis = path[-1].copy()
        next_basis[3 + i] = q[i]
        path.append(next_basis)

    for basis in path:
        assert len(basis) == rank
        assert determinant_of_columns(basis) != 0
    for left, right in zip(path, path[1:]):
        assert len(set(left) ^ set(right)) == 2

    ground = [e, a, b, c, d, u, v] + p + q
    for i, x in enumerate(ground):
        assert any(x)
        for y in ground[i + 1:]:
            assert x != y and not is_parallel(x, y)


if __name__ == "__main__":
    for rank in range(3, 31):
        check_rank(rank)
    print("PASS: ranks 3..30; exact endpoint and path determinants, one-element exchanges, and simplicity")
