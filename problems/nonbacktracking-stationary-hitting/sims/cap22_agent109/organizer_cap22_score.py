"""Exact independent score certificate for the corrected 9|13 witness.

Uses the grounded electrical J0 definition sum_{v,w~v} (U_vv-U_wv)^2.
The integer matrix certifies the grounded inverse; no profile bound or
floating-point operation is used. Run next to organizer_cap22_witness.py.
"""
from fractions import Fraction as F
from math import lcm
from organizer_cap22_witness import construct, V


def inverse(a):
    n = len(a)
    work = [[F(x) for x in row] + [F(i == j) for j in range(n)]
            for i, row in enumerate(a)]
    for i in range(n):
        p = next(j for j in range(i, n) if work[j][i])
        work[i], work[p] = work[p], work[i]
        d = work[i][i]
        work[i] = [x / d for x in work[i]]
        for j in range(n):
            if i != j:
                q = work[j][i]
                work[j] = [x - q * y for x, y in zip(work[j], work[i])]
    return [row[n:] for row in work]


def compute():
    edges = construct()
    degree = [sum(i in e for e in edges) for i in V]
    # Ground vertex 21; the inverse is extended by a zero row/column.
    lap = [[degree[i] if i == j else -int(tuple(sorted((i, j))) in edges)
            for j in range(21)] for i in range(21)]
    inv = inverse(lap)
    d = lcm(*(x.denominator for row in inv for x in row))
    mat = [[int(x * d) for x in row] for row in inv]
    assert all(sum(lap[i][k] * mat[k][j] for k in range(21)) == d * (i == j)
               for i in range(21) for j in range(21))
    def u(i, j):
        return 0 if i == 21 or j == 21 else mat[i][j]
    score_num = sum((u(i, i) - u(j, i)) ** 2 + (u(j, j) - u(i, j)) ** 2
                    for i, j in edges)
    score = F(score_num, d * d)
    target = 21 * F(1674427, 8769900) - 3 * F(4172173, 26309700)
    assert score < target
    return d, mat, score_num, score, target


if __name__ == '__main__':
    d, mat, numerator, score, target = compute()
    print('DENOMINATOR', d)
    print('SCORE_NUMERATOR', numerator)
    print('J0', score, 'TARGET', target, 'MARGIN', target - score)
    print('PASS: exact scaled inverse and score; not a counterexample')
