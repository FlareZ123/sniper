#!/usr/bin/env python3
"""Scaled integer assignment checks of the defect-one transport formula.
Requires NumPy and SciPy. All cost matrices and objectives are integral.
These are abstract costs, not a GQ census or a proof of realizability.
"""
import itertools
import random
import numpy as np
from scipy.optimize import linear_sum_assignment

def test_instance(C):
    n = len(C)
    C = np.asarray(C, dtype=int)
    r, c = linear_sum_assignment(C != 1)
    defect = int((C[r, c] != 1).sum())
    if defect > 1:
        return 0
    plusL = ~(C == 1).any(axis=1)
    plusR = ~(C == 1).any(axis=0)
    r, c = linear_sum_assignment(C)
    extra0 = int(C[r, c].sum() - n)
    for den, num in [(1, 0), (2, 1), (3, 1), (3, 2), (1, 1), (1, 2), (2, 3)]:
        A = np.zeros((n * den + num, n * den + num), dtype=int)
        A[:n*den, :n*den] = np.repeat(np.repeat(C, den, axis=0), den, axis=1)
        if num:
            A[:n*den, n*den:] = np.repeat(2+plusL.astype(int), den)[:, None]
            A[n*den:, :n*den] = np.repeat(2+plusR.astype(int), den)[None, :]
            A[n*den:, n*den:] = 2
        r, c = linear_sum_assignment(A)
        got = int(A[r, c].sum())
        base = 2*num+n*den
        if defect == 0:
            expected = base
        elif extra0 == 1:
            expected = base+den
        elif plusL.any() or plusR.any():
            expected = base+2*den
        else:
            expected = base+2*den-min(num, den)
        assert got == expected, (C, den, num, got, expected)
    return 7

def main():
    total = 0
    for n in range(1, 4):
        for vals in itertools.product((1, 2, 3), repeat=n*n):
            total += test_instance(np.array(vals).reshape(n, n))
    assert total == 99729
    rng = random.Random(16)
    for _ in range(3000):
        n = rng.randrange(4, 9)
        C = np.array([rng.choices([1, 2, 3], weights=[2, 2, 3], k=n) for _ in range(n)])
        total += test_instance(C)
    assert total == 113239
    print("PASS", total, "scaled integer assignments")

if __name__ == "__main__":
    main()
