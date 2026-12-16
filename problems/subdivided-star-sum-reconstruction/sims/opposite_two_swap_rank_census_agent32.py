#!/usr/bin/env python3
"""Exact rational nullspaces for opposite two-entry equal-arm profiles.

For p_i=1, p_j=-1 and q_i=q_j=0, compute the kernel of
Delta(t)=sum_{r<s}(p_r*q_s+q_r*p_s) W_rs(t), where
W_ab=t^(b-a+1) S_a S_(M-b) (1+t^a+t^(a+1)).
No floating point or third-party packages are used.
"""
from __future__ import annotations

import argparse
from fractions import Fraction


def conv(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def subtract(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) -
            (b[i] if i < len(b) else 0) for i in range(n)]


def weight(M, a, b):
    """Coefficient vector of W_ab."""
    base = conv([1] * a, [1] * (M - b))
    factor = [0] * (a + 2)
    factor[0] = factor[a] = factor[a + 1] = 1
    return [0] * (b - a + 1) + conv(base, factor)


def column(M, i, j, k):
    if k < i:
        return subtract(weight(M, k, i), weight(M, k, j))
    if i < k < j:
        return subtract(weight(M, i, k), weight(M, k, j))
    return subtract(weight(M, i, k), weight(M, j, k))


def nullspace(columns):
    """Exact nullspace of a matrix supplied as coefficient-vector columns."""
    if not columns:
        return []
    n = len(columns)
    m = max(map(len, columns))
    a = [[Fraction(columns[c][r] if r < len(columns[c]) else 0)
          for c in range(n)] for r in range(m)]
    pivots = []
    row = 0
    for col in range(n):
        pivot = next((r for r in range(row, m) if a[r][col]), None)
        if pivot is None:
            continue
        a[row], a[pivot] = a[pivot], a[row]
        scale = a[row][col]
        a[row] = [x / scale for x in a[row]]
        for r in range(m):
            if r != row and a[r][col]:
                scale = a[r][col]
                a[r] = [a[r][c] - scale * a[row][c]
                        for c in range(n)]
        pivots.append(col)
        row += 1
        if row == m:
            break
    free = [c for c in range(n) if c not in pivots]
    basis = []
    for f in free:
        v = [Fraction(0) for _ in range(n)]
        v[f] = Fraction(1)
        for r, c in enumerate(pivots):
            v[c] = -a[r][f]
        basis.append(v)
    return basis


def cumulative(q):
    b = [Fraction(0)] * len(q)
    for k in range(1, len(q)):
        b[k] = b[k - 1] + q[k]
    return b


def right_covariance(M, i, j, q):
    d, h = j - i, M - j
    b = cumulative(q)
    g, tail = b[i:j], b[j:M]
    return subtract(conv([1] * h, g), conv([1] * d, tail))


def is_exceptional(M, i, j):
    h = M - j
    return (h == i + 2 and M % 6 == 4 and
            i % 6 == 4 and j % 6 == 4)


def is_prime(n):
    if n < 2:
        return False
    d = 2
    while d * d <= n:
        if n % d == 0:
            return False
        d += 1
    return True


def run(max_m):
    prime_data = []
    for M in range(3, max_m + 1):
        pairs = nonzero = nullity_sum = 0
        qr_bad = nonreciprocal_bad = 0
        exceptional_pairs = 0
        for i in range(1, M - 1):
            for j in range(i + 1, M):
                ks = [k for k in range(1, M) if k not in (i, j)]
                basis = nullspace([column(M, i, j, k) for k in ks])
                pairs += 1
                nullity_sum += len(basis)
                if basis:
                    nonzero += 1
                exc = is_exceptional(M, i, j)
                if exc and basis:
                    exceptional_pairs += 1
                h = M - j
                for vector in basis:
                    q = [Fraction(0)] * M
                    for k, value in zip(ks, vector):
                        q[k] = value
                    if any(right_covariance(M, i, j, q)):
                        qr_bad += 1
                    b = cumulative(q)
                    if i != h and not exc and b != b[::-1]:
                        nonreciprocal_bad += 1
        if is_prime(M):
            prime_data.append((M, nonzero))
        print(f"M={M:2d} pairs={pairs:4d} nonzero-kernels={nonzero:3d} "
              f"nullity-sum={nullity_sum:3d} Q_R-nonzero-bases={qr_bad} "
              f"nonreciprocal-nonexception-bases={nonreciprocal_bad} "
              f"exceptional-pairs={exceptional_pairs}")
    print("prime M / nonzero-kernel-pairs:", prime_data)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-M", type=int, default=30)
    run(parser.parse_args().max_M)
