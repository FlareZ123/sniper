"""Exact independent factor-of-two and disconnected-count diagnostic.

Exhaust all balanced 4-by-4 and 4-by-6 sign matrices, count undirected
spanning trees by an integer Laplacian cofactor, and compare the Gram
determinant identity. No random-matrix asymptotic is tested or assumed.
"""

from itertools import combinations, product
from math import comb
from collections import Counter
import json


def det_int(matrix):
    a = [row[:] for row in matrix]
    n = len(a)
    if not n:
        return 1
    previous, sign = 1, 1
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
                numerator = pivot * a[i][j] - a[i][k] * a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k + 1, n):
            a[i][k] = 0
        previous = pivot
    return sign * a[-1][-1]


def check(r, s):
    cols = []
    for positive in combinations(range(r), r // 2):
        chosen = set(positive)
        cols.append(tuple(1 if i in chosen else -1 for i in range(r)))
    total = disconnected = 0
    tree_spectrum = Counter()
    T_numerator = (s // 2) ** (r - 1) * (r // 2) ** (s - 1)
    for columns in product(cols, repeat=s):
        if any(sum(col[i] for col in columns) for i in range(r)):
            continue
        total += 1
        b = [[columns[j][i] for j in range(s)] for i in range(r)]
        adjacency = [[(b[i][j] + 1) // 2 for j in range(s)] for i in range(r)]
        lap = [[0] * (r + s) for _ in range(r + s)]
        for i in range(r):
            lap[i][i] = s // 2
        for j in range(s):
            lap[r + j][r + j] = r // 2
        for i in range(r):
            for j in range(s):
                lap[i][r + j] = lap[r + j][i] = -adjacency[i][j]
        tau = det_int([row[:-1] for row in lap[:-1]])
        gram_integer = [[(r*s if i == k else 0) - sum(b[i][j]*b[k][j] for j in range(s)) for k in range(r)] for i in range(r)]
        gram_det = det_int(gram_integer)
        assert 2 * tau * (r*s)**r == T_numerator * gram_det
        rank_one = all(row == b[0] or row == [-x for x in b[0]] for row in b)
        assert (tau == 0) == rank_one
        disconnected += tau == 0
        tree_spectrum[tau] += 1
    expected = comb(r, r//2)*comb(s, s//2)//2
    assert disconnected == expected
    return {"r": r, "s": s, "balanced_matrices": total, "disconnected": disconnected,
            "expected_disconnected": expected, "tree_count_spectrum": dict(sorted(tree_spectrum.items())),
            "verdict": "PASS"}


if __name__ == "__main__":
    print(json.dumps({"checks": [check(4,4), check(4,6)]}, indent=2))
