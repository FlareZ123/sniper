"""Deterministic checks for the five-coordinate exposure extension.

The analytic proof of the rectangular lattice-vertex and level-count
estimates is in the companion manuscript.  These checks do not prove
those asymptotic estimates.
"""
from itertools import combinations
from random import Random
from awan_exposed23 import active, generic, det, wt, test


def crosses(A, i, j):
    return (i in A) != (j in A)


def cut_cases():
    cases = 0
    indices = set(range(5))
    for a in (3, 4):
        for A0 in combinations(indices, a):
            A = set(A0)
            for b in (3, 4):
                for B0 in combinations(indices, b):
                    B = set(B0)
                    for L0 in combinations(A, a - 2):
                        L = set(L0)
                        for M0 in combinations(B, b - 2):
                            M = set(M0)
                            # For a singleton cut the ratio at its singleton has
                            # opposite sign to the other ratios in any sign group.
                            if a == 4 and M & (indices - A):
                                # Only needed if M has cardinality one.
                                if b == 3:
                                    continue
                            if b == 4 and L & (indices - B):
                                if a == 3:
                                    continue
                            assert any(crosses(A, i, j) and crosses(B, i, j)
                                       and L - {i, j} and M - {i, j}
                                       for i, j in combinations(indices, 2))
                            cases += 1
    return cases


def main():
    print('finite compatible five-cut configurations', cut_cases(), flush=True)
    rng = Random(231212)
    count = 0
    for _ in range(16000):
        rows = [(rng.randrange(-25, 26), rng.randrange(-25, 26)) for _ in range(4)]
        rows.append(tuple(-sum(x[j] for x in rows) for j in range(2)))
        h = max(wt(tuple(x[0] for x in rows)), wt(tuple(x[1] for x in rows))) + rng.randrange(0, 40)
        P = active(rows, h)
        if not P or not any(det(p, q) for p, q in combinations(P, 2)) or not generic(rows, P):
            continue
        test(rows, h, P)
        count += 1
    print('PASS', count, 'generic five-coordinate profiles;', 2 * count, 'explicit top-slice exposure witnesses', flush=True)


if __name__ == '__main__':
    main()
