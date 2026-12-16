"""Exact checks for the five-cycle and Rademacher identities in Zhao-Li §4.

Uses only Python's standard library and exact integer/Fraction arithmetic.
This verifies finite algebraic identities, not the paper's geometric reduction.
"""
from fractions import Fraction
from itertools import combinations, product
from math import prod

N = 6
# Axes: infinity, 0,1,2,3,4. Positive pairs are incident to infinity
# and cycle edges; negative pairs are cycle diagonals.
Sigma = [[0] * N for _ in range(N)]
for i in range(1, N):
    Sigma[0][i] = Sigma[i][0] = 1
for i in range(5):
    for j in range(i + 1, 5):
        val = 1 if (j - i) % 5 in (1, 4) else -1
        Sigma[i + 1][j + 1] = Sigma[j + 1][i + 1] = val

def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B)))
             for j in range(len(B[0]))] for i in range(len(A))]

I = [[int(i == j) for j in range(N)] for i in range(N)]
assert matmul(Sigma, Sigma) == [[5 * I[i][j] for j in range(N)] for i in range(N)]
H = [[I[i][j] + Sigma[i][j] for j in range(N)] for i in range(N)]
K0 = [[Sigma[i][j] - I[i][j] for j in range(N)] for i in range(N)]
assert matmul(H, K0) == [[4 * I[i][j] for j in range(N)] for i in range(N)]

# Ten supports from Proposition 3.1: five polar and five belt triangles.
supports = []
for i in range(5):
    supports.append((0, i + 1, (i + 1) % 5 + 1))
for i in range(5):
    supports.append(tuple(j + 1 for j in range(5) if j not in (i, (i + 2) % 5)))

f_vectors = []
for T in supports:
    f = [0] * N
    f[T[0]] = 1
    for j in T[1:]:
        f[j] = Sigma[T[0]][j]
    assert all(f[a] * f[b] == Sigma[a][b] for a, b in combinations(T, 2))
    f_vectors.append(f)

# The sixteen vectors K0 e_j and K0 f_T are sign vectors. Up to global
# negation they are precisely the sixteen odd-parity sign vectors.
inputs = []
for j in range(N):
    inputs.append([int(k == j) for k in range(N)])
inputs.extend(f_vectors)
representatives = set()
for a in inputs:
    v = [sum(K0[i][k] * a[k] for k in range(N)) for i in range(N)]
    assert all(abs(x) == 1 for x in v)
    assert sum(x * x for x in v) == N
    if v[0] < 0:
        v = [-x for x in v]
    representatives.add(tuple(v))
expected = {(1,) + tail for tail in product((-1, 1), repeat=5)
            if sum(x == -1 for x in tail) % 2 == 1}
assert len(representatives) == 16
assert representatives == expected

# Every even-degree monomial of degree 2 or 4 has the same mean over
# these representatives as over six independent fair signs.
for degree in (2, 4):
    for indices in product(range(N), repeat=degree):
        observed = Fraction(sum(prod(v[i] for i in indices)
                                for v in representatives), len(representatives))
        multiplicities = [indices.count(i) for i in range(N)]
        expected_moment = Fraction(1 if all(m % 2 == 0 for m in multiplicities) else 0)
        assert observed == expected_moment, (degree, indices, observed, expected_moment)

# Verify the Rademacher identity (4) by exact enumeration for deterministic
# symmetric integer matrices of dimensions 1,...,6 and integer t.
for m in range(1, 7):
    G = [[(i + 1) * (j + 2) + (j + 1) * (i + 2) + (3 if i == j else 0)
          for j in range(m)] for i in range(m)]
    t = 2 * m - 3
    lhs = [[Fraction(0) for _ in range(m)] for _ in range(m)]
    signs = list(product((-1, 1), repeat=m))
    for eps in signs:
        q = sum(eps[i] * G[i][j] * eps[j] for i in range(m) for j in range(m))
        for i in range(m):
            for j in range(m):
                lhs[i][j] += Fraction((q - t) * eps[i] * eps[j], len(signs))
    tr = sum(G[i][i] for i in range(m))
    rhs = [[Fraction(2 * G[i][j] if i != j else 0) +
            Fraction(tr - t if i == j else 0) for j in range(m)] for i in range(m)]
    assert lhs == rhs, (m, lhs, rhs)

print("PASS: Sigma^2=5I and HK0=4I")
print("PASS: ten support sign patterns and all 16 odd-parity classes up to global sign")
print("PASS: degree-2 and degree-4 moments match independent Rademacher signs")
print("PASS: Rademacher matrix identity (4), dimensions 1 through 6")

# Verify the dependent-rounding covariance used in Lemma 1.2. Start with
# all signs +1 and flip at most one coordinate i with probability t_i/4.
# For t_i in [0,1] and sum t_i <= 4, h_i = epsilon_i - x_i has
# E[h_i h_j] = t_i when i=j and 0 otherwise (x_i=1-t_i).
test_t = [
    [Fraction(1, 3)],
    [Fraction(1, 4), Fraction(2, 3)],
    [Fraction(1, 5), Fraction(2, 5), Fraction(4, 5)],
    [Fraction(1, 2)] * 4,
    [Fraction(1)] * 4 + [Fraction(0)],
]
for ts in test_t:
    assert all(0 <= t <= 1 for t in ts) and sum(ts) <= 4
    outcomes = [(Fraction(1) - sum(ts) / 4, None)]
    outcomes.extend((t / 4, i) for i, t in enumerate(ts) if t)
    moments = [[Fraction(0) for _ in ts] for _ in ts]
    for probability, flipped in outcomes:
        h = [t if flipped != i else -(2 - t) for i, t in enumerate(ts)]
        for i in range(len(ts)):
            for j in range(len(ts)):
                moments[i][j] += probability * h[i] * h[j]
    assert moments == [[ts[i] if i == j else Fraction(0)
                        for j in range(len(ts))] for i in range(len(ts))]

print("PASS: dependent-rounding covariance E[h h^T]=diag(t_i) on test cases")
