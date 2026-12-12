#!/usr/bin/env python3
"""Build a square p^m-1 margin matrix attaining every row/column maximum."""
def digit_layer(p, r, total):
    quotient, remainder = divmod(total, r)
    return [
        [quotient + (1 if (j - i) % r < remainder else 0) for j in range(r)]
        for i in range(r)
    ]


def maximal_uniform_matrix(p, m, r):
    carries = [0] * (m + 1)
    for ell in range(m):
        carries[ell + 1] = min(
            p ** (m - ell - 1) - 1,
            ((r - 1) * (p - 1) + carries[ell]) // p,
        )
    layers = [
        p - 1 + p * carries[ell + 1] - carries[ell]
        for ell in range(m)
    ]
    digits = [digit_layer(p, r, total) for total in layers]
    matrix = [
        [sum((p ** ell) * digits[ell][i][j] for ell in range(m)) for j in range(r)]
        for i in range(r)
    ]
    target = p ** m - 1
    assert all(sum(row) == target for row in matrix)
    assert all(sum(matrix[i][j] for i in range(r)) == target for j in range(r))
    row_carries = []
    for row in matrix:
        carries_row = [0] * (m + 1)
        for ell in range(m):
            digit_sum = sum((x // (p ** ell)) % p for x in row)
            assert digit_sum + carries_row[ell] == p - 1 + p * carries_row[ell + 1]
        row_carries.append(carries_row)
    return matrix, carries, layers


def main():
    for p, m, r in ((2, 3, 3), (3, 2, 4), (5, 2, 4), (5, 3, 4), (5, 3, 10)):
        matrix, carries, layers = maximal_uniform_matrix(p, m, r)
        print(f"p={p}, m={m}, r={r}, carries={carries[1:m]}, layers={layers}")
        print(matrix)
    print("uniform simultaneous maximizer checks passed")


if __name__ == "__main__":
    main()
