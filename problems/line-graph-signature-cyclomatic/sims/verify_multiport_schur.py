"""Exact rational tests for the multiport singular Schur inertia formula.

Requires SymPy. Deterministic seed; no floating-point eigenvalue tests.
"""
import random
import sympy as sp


def inertia(matrix):
    """Inertia by exact symmetric 1x1/2x2 congruence pivots."""
    M = sp.Matrix(matrix)
    positive = negative = zero = 0
    while M.rows:
        size = M.rows
        pivot = next((i for i in range(size) if M[i, i] != 0), None)
        if pivot is not None:
            if pivot:
                M.row_swap(0, pivot)
                M.col_swap(0, pivot)
            d = M[0, 0]
            positive += int(bool(d > 0))
            negative += int(bool(d < 0))
            if size == 1:
                break
            v = M[1:, 0]
            M = M[1:, 1:] - v * v.T / d
            continue
        pair = next(((i, j) for i in range(size) for j in range(i + 1, size)
                     if M[i, j] != 0), None)
        if pair is None:
            zero += size
            break
        i, j = pair
        if i:
            M.row_swap(0, i)
            M.col_swap(0, i)
        if j != 1:
            M.row_swap(1, j)
            M.col_swap(1, j)
        P = M[:2, :2]
        X = M[2:, :2]
        M = M[2:, 2:] - X * P.inv() * X.T
        positive += 1
        negative += 1
    return positive, zero, negative


def one_test(rng):
    n = rng.randint(1, 5)
    m = rng.randint(1, 4)
    nominal_rank = rng.randrange(n + 1)
    R = sp.Matrix([[rng.randint(-3, 3) for _ in range(nominal_rank)]
                   for _ in range(n)])
    J = (sp.diag(*[rng.choice((-1, 1)) for _ in range(nominal_rank)])
         if nominal_rank else sp.zeros(0))
    C = R * J * R.T
    A0 = sp.Matrix([[rng.randint(-3, 3) for _ in range(m)]
                    for _ in range(m)])
    A = A0 + A0.T
    D = sp.Matrix([[rng.randint(-3, 3) for _ in range(n)]
                   for _ in range(m)])

    null_basis = C.nullspace()
    N = sp.Matrix.hstack(*null_basis) if null_basis else sp.zeros(n, 0)
    range_basis = C.columnspace()
    V = sp.Matrix.hstack(*range_basis) if range_basis else sp.zeros(n, 0)
    F = D * N
    compatible_basis = F.T.nullspace()
    U = (sp.Matrix.hstack(*compatible_basis)
         if compatible_basis else sp.zeros(m, 0))

    if V.cols:
        C_range = V.T * C * V
        generalized_inverse = V * C_range.inv() * V.T
    else:
        generalized_inverse = sp.zeros(n)
    response = A - D * generalized_inverse * D.T
    reduced = U.T * response * U
    block = C.row_join(D.T).col_join(D.row_join(A))

    actual = inertia(block)
    base = inertia(C)
    residual = inertia(reduced)
    r = F.rank()
    predicted = (base[0] + r + residual[0],
                 base[1] - r + residual[1],
                 base[2] + r + residual[2])
    if actual != predicted:
        raise AssertionError((actual, predicted, C, D, A, F, U, reduced))


if __name__ == "__main__":
    rng = random.Random(314159)
    for _ in range(5000):
        one_test(rng)
    print("PASS: 5000 exact rational singular multiport Schur cases")
