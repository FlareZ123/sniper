"""Exact positive-definite completion of the five-level covariance tower.

Together with independent_check.py's six-level negative certificate, this
proves that six complete levels are the smallest obstruction in this tower.
Only Python's standard library is used; no eigensolver or SDP is trusted.
"""

from fractions import Fraction as F


def build_scaled_completion():
    matrix = [[0 for _ in range(10)] for _ in range(10)]
    for i in range(10):
        matrix[i][i] = 8
    for level, value in enumerate([2, 3, 4, 3, 2]):
        i = 2*level
        matrix[i][i+1] = matrix[i+1][i] = value
    for level in range(4):
        for i, j in [(0, 0), (1, 0), (1, 1)]:
            a, b = 2*level+i, 2*level+2+j
            matrix[a][b] = matrix[b][a] = 4
    return matrix


def bareiss(matrix):
    """Integer determinant with exact-division assertions and no pivoting."""
    a = [row[:] for row in matrix]
    previous = 1
    for k in range(len(a)-1):
        pivot = a[k][k]
        assert pivot != 0
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                numerator = pivot*a[i][j]-a[i][k]*a[k][j]
                assert numerator % previous == 0
                a[i][j] = numerator // previous
        for i in range(k+1, len(a)):
            a[i][k] = 0
        previous = pivot
    return a[-1][-1]


matrix = build_scaled_completion()
indices = [n for t in range(5) for n in (2*6**t, 3*6**t)]
unknown = []
for i, m in enumerate(indices):
    for j in range(i, len(indices)):
        n = indices[j]
        lo, hi = sorted((m, n))
        if hi % lo == 0:
            ratio = hi//lo
            expected = 8 if ratio == 1 else 4 if ratio in (4, 6) else 0
            assert matrix[i][j] == expected
        else:
            unknown.append((i, j, matrix[i][j]))
assert unknown == [(0, 1, 2), (2, 3, 3), (4, 5, 4), (6, 7, 3), (8, 9, 2)]

minors = [bareiss([row[:k] for row in matrix[:k]]) for k in range(1, 11)]
assert minors == [8, 60, 288, 1572, 5024, 19648, 46080, 143168, 41472, 115456]
assert all(value > 0 for value in minors)

# An independently reconstructed rational LDL factorization gives a direct
# positive sum-of-squares certificate, without relying solely on Sylvester.
L = [[F(int(i == j)) for j in range(10)] for i in range(10)]
pivots = []
for j in range(10):
    pivot = F(matrix[j][j])-sum(L[j][k]*L[j][k]*pivots[k] for k in range(j))
    assert pivot > 0
    pivots.append(pivot)
    for i in range(j+1, 10):
        L[i][j] = (F(matrix[i][j])-sum(L[i][k]*L[j][k]*pivots[k] for k in range(j))) / pivot
for i in range(10):
    for j in range(10):
        assert sum(L[i][k]*pivots[k]*L[j][k] for k in range(10)) == matrix[i][j]
assert pivots == [F(8), F(15, 2), F(24, 5), F(131, 24), F(1256, 393),
                  F(614, 157), F(720, 307), F(2237, 720), F(648, 2237), F(451, 162)]

print('Literal five-level completion: PASS')
print('Unknown within-level covariances:', [str(F(value, 8)) for _, _, value in unknown])
print('Scaled matrix D=8C:')
for row in matrix:
    print(row)
print('Leading principal minors:', minors)
print('Positive LDL pivots:', [str(x) for x in pivots])
print('Unit lower-triangular L:')
for row in L:
    print([str(x) for x in row])
print('Exact reconstruction D=L diag(pivots) L^T: PASS')
