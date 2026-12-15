#!/usr/bin/env python3
"""Finite regression for the K^10=0 signature-incidence argument.

The matrix entry K[q,p] is nonzero only when signature(q) is a
proper subset of signature(p). A length-10 path would give 11
strictly nested nonempty signatures; the first ten nodes would then
share two curve indices, forbidden by the pairwise <=9 incidence cap.
"""
from random import Random


def matmul(a, b):
    n = len(a)
    return [[int(any(a[i][k] and b[k][j] for k in range(n)))
             for j in range(n)] for i in range(n)]


def power(a, exponent):
    n = len(a)
    out = [[int(i == j) for j in range(n)] for i in range(n)]
    for _ in range(exponent):
        out = matmul(out, a)
    return out


def incidence_matrix(signatures):
    n = len(signatures)
    return [[int(signatures[q] < signatures[p]) for p in range(n)]
            for q in range(n)]


def check_family(signatures):
    assert all(signatures), "signatures must be nonempty"
    m = len(signatures[0].union(*signatures))
    for c in range(m):
        for d in range(c + 1, m):
            common = sum(c in s and d in s for s in signatures)
            assert common <= 9, (c, d, common)
    k = incidence_matrix(signatures)
    assert not any(any(row) for row in power(k, 10))


def test_boundary_chain():
    # Ten nested nodes attain the sharp Bezout boundary: two curves
    # occur together at exactly nine nodes, so K^9 may be nonzero.
    signatures = [frozenset(range(10 - i)) for i in range(10)]
    assert sum(0 in s and 1 in s for s in signatures) == 9
    k = incidence_matrix(signatures)
    assert any(any(row) for row in power(k, 9))
    assert not any(any(row) for row in power(k, 10))


def test_random_incidence_families():
    rng = Random(231215)
    for _ in range(500):
        curve_count = rng.randint(3, 24)
        point_count = rng.randint(10, 55)
        signatures = []
        pair_counts = {}
        for _point in range(point_count):
            chosen = frozenset(i for i in range(curve_count)
                               if rng.random() < 0.18)
            if not chosen:
                chosen = frozenset({rng.randrange(curve_count)})
            if any(pair_counts.get((min(c, d), max(c, d)), 0) >= 9
                   for c in chosen for d in chosen if c != d):
                chosen = frozenset({min(chosen)})
            signatures.append(chosen)
            for c in chosen:
                for d in chosen:
                    if c < d:
                        pair_counts[(c, d)] = pair_counts.get((c, d), 0) + 1
        check_family(signatures)


if __name__ == "__main__":
    test_boundary_chain()
    test_random_incidence_families()
    print("PASS: sharp 9-point boundary and 500 random signature families")
