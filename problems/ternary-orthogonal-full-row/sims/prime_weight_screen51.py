#!/usr/bin/env python3
"""Exact arithmetic and literal minor checks for the Agent51 prime-weight theorem.

This tests the scalar screen and small matrix witnesses, not existence of either
extremal design. The unrestricted determinant and eigenspace arguments are in
../im-results/prime-weight-screen-agent51.md.
"""
from fractions import Fraction as F
from itertools import combinations
from math import isqrt, lcm, prod


def prime(q):
    return q >= 2 and all(q % d for d in range(2, isqrt(q) + 1))


def valuation(w, q):
    v = 0
    while w % q == 0:
        w //= q
        v += 1
    return v, w


def det(A):
    """Integer Bareiss determinant, including zero pivots."""
    A = [list(row) for row in A]
    n = len(A)
    if n == 0:
        return 1
    sign, old = 1, 1
    for k in range(n - 1):
        if A[k][k] == 0:
            j = next((j for j in range(k + 1, n) if A[j][k]), None)
            if j is None:
                return 0
            A[k], A[j] = A[j], A[k]
            sign = -sign
        pivot = A[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                x = pivot * A[i][j] - A[i][k] * A[k][j]
                assert x % old == 0
                A[i][j] = x // old
            A[i][k] = 0
        old = pivot
    return sign * A[-1][-1]


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def verify_matrix(A, q):
    n = len(A)
    assert all(len(x) == n and set(x) <= {-1, 0, 1} for x in A)
    weights = [dot(x, x) for x in A]
    assert all(weights)
    assert all(dot(x, y) == 0 for i, x in enumerate(A) for y in A[:i])
    inds = [i for i, w in enumerate(weights) if w % q == 0]
    R = [A[i] for i in inds]
    w = [weights[i] for i in inds]
    r = len(R)
    assert r >= q + 1
    e = sum(valuation(x, q)[0] for x in w)
    assert e % 2 == 0 and q ** e <= r ** r
    Q = [[sum((F(x[j] * x[k], v) for x, v in zip(R, w)), F(0))
          for k in range(n)] for j in range(n)]
    assert all(x.denominator % q for row in Q for x in row)
    z = [sum(x[j] == 0 for x in R) for j in range(n)]
    E = sum(z[j] * Q[j][j] for j in range(n))
    assert E <= r * (r - q)
    # All basis minors, marginal Cauchy--Binet identity, and zero budget.
    mass = 0
    marginal = [0] * n
    count = 0
    for J in combinations(range(n), r):
        d = det([[x[j] for j in J] for x in R])
        assert d % q ** (e // 2) == 0
        if d:
            count += 1
            assert sum(z[j] for j in J) <= r * (r - q)
        mass += d * d
        for j in J:
            marginal[j] += d * d
    assert mass == prod(w)
    assert all(F(x, mass) == Q[j][j] for j, x in enumerate(marginal))
    print(f"matrix n={n}, q={q}, r={r}, valuation={e}, nonzero minors={count}, E={E}")


def screen(p):
    n, k, lam, minimum = (259, 43, 7, 12) if p == 37 else (329, 41, 5, 14)
    assert n == 7 * p and k - lam == 36 and k * (k - 1) == lam * (n - 1)
    s = (n - lam + 35) // 36
    # Equality forces all block intersections 1 or s. At p=47, five
    # blocks would contain all nine zeros, exceeding pair intersection 5.
    if p == 47:
        assert s == 9 and (k * s - n) // (s - 1) == 5 > 1 and s > lam
        s += 2
    assert s % 2
    W = set(range(minimum, n - s + 1, 2))
    while True:
        old = W.copy()
        for q in range(5, n + 1):
            if not prime(q) or q in (7, p):
                continue
            ws = [w for w in W if w % q == 0]
            if not ws:
                continue
            L = lcm(*(valuation(w, q)[1] for w in ws))
            if L < 12 or L == 12 and p == 47:
                W.difference_update(ws)
            elif L == 12:
                W.difference_update(w for w in ws if w % 12)
        if W == old:
            break
    return W


def capacity(p, W):
    n = 7 * p
    Hs = list(range(19, 260, 24)) if p == 37 else [36, 84, 132, 180, 228, 276]
    Qs = [11, 13, 17, 19, 23, 29, 31] if p == 37 else [13, 17, 19, 23, 29, 31, 37]
    improved = {29, 31} if p == 37 else {37}
    for q in improved:
        assert sorted(w // q for w in W if w % q == 0) == [2, 4, 6, 8]
    assert all(2 * q * q2 > n for q, q2 in combinations(Qs, 2))
    needs = [q + (3 if q in improved else 1) for q in Qs]
    for H in Hs:
        numerator = (1517 if p == 37 else 1692) + H
        assert numerator % 12 == 0
        r = numerator // 12
        cap = n - r
        largest = max(i for i in range(len(needs) + 1) if sum(sorted(needs)[:i]) <= cap)
        assert largest == (6 if H <= 139 else 5) if p == 37 else largest == (7 if H <= 84 else 6)
        print(f"p={p}, H={H}, r_p={r}, complement={cap}, max selected auxiliary primes={largest}")
    assert sum(needs) == (154 if p == 37 else 178)


def main():
    W4 = [[0, 1, 1, 1], [1, 0, 1, -1], [1, -1, 0, 1], [1, 1, -1, 0]]
    verify_matrix(W4, 3)
    # Embed the weight-three rows as pair differences; the other rows are
    # pair sums of weight two. Here 16 nonzero minors and E=r saturate the bound.
    A = [[y for x in row for y in (x, -x)] for row in W4]
    A += [[int(j // 2 == i) for j in range(8)] for i in range(4)]
    verify_matrix(A, 3)
    W16 = [[x * y for x in u for y in v] for u in W4 for v in W4]
    verify_matrix(W16, 3)
    for q in (29, 31, 37):
        assert q * (16 * q - 24) > 288 * (q + 1)
        assert 7 * q * (q - 3) > 162 * (q + 1)
        for ell in (1, 2, 3):
            assert (9 * ell - 6) * (4 - ell) >= 7 * ell
    for p, expected in ((37, 96), (47, 117)):
        W = screen(p)
        assert len(W) == expected and {2*p, 4*p, 6*p} <= W
        print(f"p={p}, {len(W)} permitted balanced weights; excluded:",
              sorted(set(range(2, 7*p, 2)) - W))
        capacity(p, W)
    print("PASS prime-weight scalar screen and exact minor identities")


if __name__ == '__main__':
    main()
