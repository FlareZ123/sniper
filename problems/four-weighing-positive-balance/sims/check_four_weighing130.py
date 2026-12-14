"""Literal exact verifier for the source-faithful order-four example.

No numerical tolerances or random tests. The final printed linear forms
are symbolic coefficients; the universal obstruction itself is proved by
FourWeighingTranspose130.lean, rather than inferred from finitely many h.
"""

W = (
    (1, 1, 1, 1),
    (1, -1, 1, -1),
    (-1, -1, 1, 1),
    (1, -1, -1, 1),
)
h = (6, 2, 2, 2)
WT = tuple(zip(*W))


def is_four_weighing(A):
    assert len(A) == 4 and all(len(row) == 4 for row in A)
    assert all(v in (-1, 0, 1) for row in A for v in row)
    assert all(sum(v != 0 for v in row) == 4 for row in A)
    assert all(sum(A[i][j] != 0 for i in range(4)) == 4 for j in range(4))
    for i in range(4):
        for j in range(4):
            assert sum(A[t][i] * A[t][j] for t in range(4)) == (4 if i == j else 0)


def balance_coefficients(A):
    # h^T A e - 2 h^T e = sum_i h_i * (row_sum_i - 2).
    return tuple(sum(row) - 2 for row in A)


def main():
    is_four_weighing(W)
    is_four_weighing(WT)
    assert all(isinstance(v, int) and v >= 2 for v in h)
    row_sums = tuple(map(sum, W))
    column_sums = tuple(map(sum, WT))
    assert row_sums == (4, 0, 0, 0)
    assert column_sums == (2, -2, 2, 2)
    assert sum(a * b for a, b in zip(h, row_sums)) == 2 * sum(h) == 24
    assert balance_coefficients(W) == (2, -2, -2, -2)
    assert balance_coefficients(WT) == (0, -4, 0, 0)
    print('PASS: W and its transpose have entries in {0,+1,-1},')
    print('      exactly four nonzeros per row/column, and A^T A = 4 I.')
    print('PASS: h =', h, 'has integer entries >=2 and h^T W e = 2 h^T e = 24.')
    print('Exact row sums:', row_sums)
    print('Exact column sums:', column_sums)
    print('Exact balance coefficients for W:', balance_coefficients(W))
    print('Exact balance coefficients for transpose:', balance_coefficients(WT))
    print('Transpose balance is exactly -4*h[1]=0, incompatible with h[1]>=2.')


if __name__ == '__main__':
    main()
