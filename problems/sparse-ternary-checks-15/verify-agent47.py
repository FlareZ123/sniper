#!/usr/bin/env python3
"""Independent exact check of the P3610 sparse ternary-check witness."""
from itertools import combinations, product

H = [
    [1, 0, 0, 0, 0, 0, 0, 0, 2, 2, 0, 0, 1, 2, 0],
    [0, 1, 0, 0, 0, 0, 0, 2, 1, 0, 2, 0, 1, 0, 1],
    [0, 0, 1, 0, 0, 0, 0, 2, 0, 1, 0, 2, 1, 0, 0],
    [0, 0, 0, 1, 0, 0, 0, 0, 1, 2, 0, 1, 0, 2, 2],
    [0, 0, 0, 0, 1, 0, 0, 2, 0, 1, 2, 0, 0, 2, 0],
    [0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 2, 1, 1, 0, 2],
    [0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 1, 1, 0, 1, 1],
]
ROWS, COLS = 7, 15
assert len(H) == ROWS and all(len(row) == COLS for row in H)
row_weights = [sum(x != 0 for x in row) for row in H]
assert max(row_weights) <= 6


def rank_mod3(matrix):
    a = [row[:] for row in matrix]
    rank = 0
    for col in range(len(a[0])):
        pivot = next((i for i in range(rank, len(a)) if a[i][col] % 3), None)
        if pivot is None:
            continue
        a[rank], a[pivot] = a[pivot], a[rank]
        scale = 1 if a[rank][col] % 3 == 1 else 2
        a[rank] = [(scale * x) % 3 for x in a[rank]]
        for i in range(len(a)):
            if i != rank and a[i][col] % 3:
                factor = a[i][col] % 3
                a[i] = [(a[i][j] - factor * a[rank][j]) % 3
                        for j in range(len(a[0]))]
        rank += 1
        if rank == len(a):
            break
    return rank


assert rank_mod3(H) == 7

# Enumerate every error vector of weight at most two and check its syndrome.
syndromes = set()
for weight in range(3):
    for support in combinations(range(COLS), weight):
        for coefficients in product((1, 2), repeat=weight):
            syndrome = tuple(
                sum(coeff * H[row][column]
                    for column, coeff in zip(support, coefficients)) % 3
                for row in range(ROWS)
            )
            assert syndrome not in syndromes, (support, coefficients, syndrome)
            syndromes.add(syndrome)

assert len(syndromes) == 1 + 2 * COLS + 4 * (COLS * (COLS - 1) // 2) == 451
print("row weights:", row_weights)
print("rank over F3:", rank_mod3(H))
print("weight<=2 errors:", len(syndromes))
print("distinct syndromes:", len(syndromes))
