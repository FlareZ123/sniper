"""Exact, solver-independent check of the signed Monge obstruction and deletion witnesses."""
from itertools import combinations

A = [[0, 1, 0, 0, 1, 0], [0, 1, 0, 1, 1, 1], [1, 1, 1, 0, 1, 1], [0, 0, 0, 0, 1, 0], [0, 1, 1, 0, 0, 0], [0, 1, 1, 0, 1, 1]]
W = [[0, 1, 0, 0, 0, -1], [0, 0, -1, 1, 0, 0], [1, 0, 0, -1, 0, 0], [0, -1, 0, 0, 1, 0], [0, 0, 1, 0, -1, 0], [-1, 0, 0, 0, 0, 1]]
P = [[0, 1, 1, 1, 1, 0], [0, 1, 0, 1, 1, 0], [1, 2, 1, 1, 1, 0], [1, 1, 0, 0, 1, 0], [1, 1, 1, 1, 1, 0], [0, 0, 0, 0, 0, 0]]

assert all(sum(row) == 0 for row in W)
assert all(sum(row[j] for row in W) == 0 for j in range(6))
assert all(A[i][j] == (W[i][j] > 0) for i in range(6) for j in range(6) if W[i][j])
for i in range(6):
    for j in range(6):
        assert P[i][j] == sum(W[r][s] for r in range(i+1) for s in range(j+1))
        assert P[i][j] >= 0
        # Coefficient in the weighted adjacent-Monge sum.
        def p(r, s):
            return P[r][s] if 0 <= r < 5 and 0 <= s < 5 else 0
        assert W[i][j] == p(i,j) + p(i-1,j-1) - p(i-1,j) - p(i,j-1)
for i,k in combinations(range(6),2):
    for j,l in combinations(range(6),2):
        assert (A[i][j], A[i][l], A[k][j], A[k][l]) != (1,0,0,1)

# Each deletion retains the induced orders. Integer certificates only.
DELETIONS = [
    [0, 0, [[-7, 1, -1, 1, 13, 11], [1, 9, 7, -1, 11, 9], [-9, -1, -3, -11, 1, -1], [-5, 3, 1, -7, -1, -3], [-1, 7, 5, -3, 3, 1]]],
    [0, 1, [[-9, 1, -1, -11, 3, -1], [1, 11, 9, -1, 13, 9], [-11, -1, -3, -13, 1, -3], [-7, 3, 1, -15, -1, -5], [-1, 9, 7, -9, 5, 1]]],
    [0, 2, [[-13, 1, -5, -3, 3, -1], [-9, 5, -1, 1, 7, 3], [-15, -1, -7, -5, 1, -3], [-7, 7, 1, -7, -1, -5], [-1, 13, 7, -1, 5, 1]]],
    [0, 3, [[-13, 1, -7, -5, 1, -1], [-7, 7, -1, 1, 7, 5], [1, 15, 7, -1, 5, 3], [-5, 9, 1, -7, -1, -3], [-1, 13, 5, -3, 3, 1]]],
    [0, 4, [[-9, 1, -7, -5, 9, -1], [-3, 7, -1, 1, 15, 5], [1, 11, 3, -1, 13, 3], [-11, -1, -9, -13, 1, -9], [-1, 9, 1, -3, 11, 1]]],
    [0, 5, [[-7, 1, -5, -3, 9, -1], [-3, 5, -1, 1, 13, 3], [1, 9, 3, -1, 11, 1], [-9, -1, -7, -11, 1, -9], [-1, 7, 1, -3, -1, -11]]],
    [1, 0, [[1, -5, -3, 7, -1], [5, -1, 1, 11, 3], [7, 1, -1, 9, 1], [-1, -7, -9, 1, -7], [7, 1, -11, -1, -9], [17, 11, -1, 9, 1]]],
    [1, 1, [[-17, -11, -9, 1, -1], [-7, -1, 1, 11, 9], [1, 7, -1, 9, 7], [-7, -1, -9, 1, -1], [-5, 1, -11, -1, -3], [-1, 5, -7, 3, 1]]],
    [1, 2, [[-11, 1, -9, 3, -1], [-1, 11, 1, 13, 9], [1, 9, -1, 11, 7], [-9, -1, -11, 1, -3], [-7, 1, -13, -1, -5], [-1, 7, -7, 5, 1]]],
    [1, 3, [[-11, 1, -3, 3, -1], [-9, 3, -1, 5, 1], [1, 13, 9, 15, 11], [-13, -1, -5, 1, -3], [-7, 5, 1, -1, -5], [-1, 11, 7, 5, 1]]],
    [1, 4, [[-11, 1, -7, -5, -1], [-5, 7, -1, 1, 5], [1, 13, 5, -1, 3], [-13, -1, -9, -15, -11], [-3, 9, 1, -5, -1], [-1, 11, 3, -3, 1]]],
    [1, 5, [[-7, 1, -3, -1, 11], [-5, 3, -1, 1, 13], [1, 9, 5, -1, 11], [-9, -1, -5, -11, 1], [-3, 5, 1, -5, -1], [-1, 7, 3, -3, 1]]],
]
assert sorted((axis,k) for axis,k,_ in DELETIONS) == [(axis,k) for axis in (0,1) for k in range(6)]
for axis,k,X in DELETIONS:
    B = [row for i,row in enumerate(A) if i != k] if axis == 0 else [[b for j,b in enumerate(row) if j != k] for row in A]
    p,q = len(B),len(B[0])
    assert len(X) == p and all(len(row) == q for row in X)
    assert all(X[i][j] >= 1 if B[i][j] else X[i][j] <= -1 for i in range(p) for j in range(q))
    assert all(X[i][j]+X[i+1][j+1] <= X[i][j+1]+X[i+1][j] for i in range(p-1) for j in range(q-1))
print("PASS: 225 ordered diagonals, exact dual identity, 12 one-shore deletions")
