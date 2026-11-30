#!/usr/bin/env python3
"""Independent exact order check for the P3614 witness modulo 16."""
A = [
    [0, 1, 0, 0, 1, 1],
    [1, 0, 0, 1, 1, 0],
    [0, 1, 1, 0, 0, 1],
    [1, 1, 1, 0, 0, 0],
    [0, 1, 0, 1, 0, 1],
    [1, 0, 0, 0, 1, 1],
]
N = 6
MOD = 16
I = [[int(i == j) for j in range(N)] for i in range(N)]


def multiply(X, Y):
    return [
        [sum(X[i][k] * Y[k][j] for k in range(N)) % MOD
         for j in range(N)]
        for i in range(N)
    ]


assert all(len(row) == N and set(row) <= {0, 1} and sum(row) == 3
           for row in A)

power = I
first_return = None
for exponent in range(1, 249):
    power = multiply(power, A)
    if power == I:
        first_return = exponent
        break

assert first_return == 248
print("Rows: six binary rows, each of weight three")
print("First positive exponent with A^k = I (mod 16):", first_return)
print("Exact multiplicative order: 248")
