#!/usr/bin/env python3
"""Exact incidence-block regression for the mu=2 SRG local reduction.

This checks the pair-incidence identities independently of any hypothetical
large SRG, and checks all three block equations on the known k=4 rook graph.
It does NOT search for or certify an SRG for k>4.
"""
from itertools import combinations


def pair_data(k):
    assert k % 2 == 0 and k >= 4
    mate = {i: i ^ 1 for i in range(k)}  # fixed perfect matching (0,1),(2,3),...
    pairs = [(i, j) for i, j in combinations(range(k), 2) if mate[i] != j]
    index = {e: p for p, e in enumerate(pairs)}
    rows = [set() for _ in range(k)]
    for p, (i, j) in enumerate(pairs):
        rows[i].add(p)
        rows[j].add(p)
    return mate, pairs, index, rows


def check_incidence(k):
    mate, pairs, _, rows = pair_data(k)
    n = len(pairs)
    assert n == k * (k - 2) // 2
    for i in range(k):
        assert len(rows[i]) == k - 2
        for j in range(k):
            gram = len(rows[i] & rows[j])
            expected = (k - 3 if i == j else 0) - (1 if mate[i] == j else 0) + 1
            assert gram == expected, (k, i, j, gram, expected)
    # The lower-left block target C = 2J - H - M H. Its column e
    # has multiplicities 1 at endpoints and their mates, 2 elsewhere.
    for i in range(k):
        mi = mate[i]
        for e in pairs:
            h_ie = int(i in e)
            mh_ie = int(mi in e)
            target = 2 - h_ie - mh_ie
            expected = 1 if i in e or mi in e else 2
            assert target == expected
    return n


def matmul(a, b):
    return [[sum(a[i][t] * b[t][j] for t in range(len(b)))
             for j in range(len(b[0]))] for i in range(len(a))]


def matadd(a, b):
    return [[x + y for x, y in zip(ra, rb)] for ra, rb in zip(a, b)]


def matsub(a, b):
    return [[x - y for x, y in zip(ra, rb)] for ra, rb in zip(a, b)]


def ones(n, m=None):
    m = n if m is None else m
    return [[1 for _ in range(m)] for _ in range(n)]


def check_k4_witness():
    k = 4
    mate, pairs, index, _ = pair_data(k)
    n = len(pairs)
    H = [[int(i in e) for e in pairs] for i in range(k)]
    M = [[int(mate[i] == j) for j in range(k)] for i in range(k)]
    # The induced graph on W in the 3x3 rook graph is a 4-cycle.
    cycle_pairs = [(0, 2), (1, 2), (1, 3), (0, 3)]
    K = [[0 for _ in range(n)] for _ in range(n)]
    for e, f in zip(cycle_pairs, cycle_pairs[1:] + cycle_pairs[:1]):
        p, q = index[tuple(sorted(e))], index[tuple(sorted(f))]
        K[p][q] = K[q][p] = 1
    HHt = matmul(H, [list(col) for col in zip(*H)])
    rhs1 = matadd(
        matsub([[k - 3 if i == j else 0 for j in range(k)] for i in range(k)], M),
        ones(k))
    assert HHt == rhs1
    HK = matmul(H, K)
    MH = matmul(M, H)
    rhs2 = matadd(matsub(matsub(ones(k, n), H), MH), ones(k, n))
    assert HK == rhs2
    HtH = matmul([list(col) for col in zip(*H)], H)
    K2 = matmul(K, K)
    lhs3 = matadd(K2, K)
    rhs3 = matsub(
        matadd([[k - 2 if i == j else 0 for j in range(n)] for i in range(n)],
               [[2 for _ in range(n)] for _ in range(n)]),
        HtH)
    assert lhs3 == rhs3
    assert all(sum(row) == k - 2 for row in K)
    assert sum(sum(row) for row in K) // 2 == n


def check_spectrum_counts(s):
    a = s * (s - 1)
    k = a + 2
    N = k * (k - 2) // 2
    ker = N - k
    den = 2 * (2 * s - 1)
    num_plus = s * k * (k - 4)
    num_minus = (s - 1) * k * (k - 4)
    assert num_plus % den == 0
    assert num_minus % den == 0
    alpha, beta = num_plus // den, num_minus // den
    assert alpha + beta == ker
    # Full K spectrum: a; s-1 (alpha); -s (beta); -2 (k/2-1); 0 (k/2).
    mults = [1, alpha, beta, k // 2 - 1, k // 2]
    assert sum(mults) == N
    trace = a + alpha * (s - 1) - beta * s - 2 * (k // 2 - 1)
    assert trace == 0
    return (s, k, N, alpha, beta, mults[-2], mults[-1])


def main():
    for k in (4, 14, 22, 112):
        print(f"incidence identities k={k}: PASS (|W|={check_incidence(k)})")
    check_k4_witness()
    print("full block equations for the k=4 rook-graph witness: PASS")
    for s in (2, 4, 5, 11, 32):
        print("spectrum census:", check_spectrum_counts(s))
    # s=3 fails the necessary integral multiplicity condition.
    s, k = 3, 8
    assert (s * k * (k - 4)) % (2 * (2 * s - 1)) != 0
    print("s=3 nonintegral multiplicity obstruction: PASS")


if __name__ == "__main__":
    main()
