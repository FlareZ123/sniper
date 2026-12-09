#!/usr/bin/env python3
"""Exact finite diagnostics for fixed-distribution Hall holes.
No external libraries. The analytic infinite constructions are in the manuscript.
"""
from collections import deque
from fractions import Fraction
from itertools import product
from math import comb

A2 = {1, 3, 4, 5, 8, 10, 11, 12, 13, 14, 15, 24, 25, 26, 27, 30}


def longest_survivor(m, allowed):
    mask = (1 << m) - 1
    edges = {x: [y for b in (0, 1) if (y := ((x << 1) | b) & mask) in allowed]
             for x in allowed}
    indeg = {x: 0 for x in allowed}
    for targets in edges.values():
        for y in targets:
            indeg[y] += 1
    q = deque(x for x in allowed if indeg[x] == 0)
    d = {x: 1 for x in allowed}
    count = 0
    while q:
        x = q.popleft()
        count += 1
        for y in edges[x]:
            d[y] = max(d[y], d[x] + 1)
            indeg[y] -= 1
            if not indeg[y]:
                q.append(y)
    assert count == len(allowed), "unexpected surviving cycle"
    return max(d.values())


def marker_avoid_counts(ell, s, L):
    """For a cross-bifix-free family of s words of length ell."""
    a = [1]
    for n in range(1, L + 1):
        a.append(2 * a[-1] - (s * a[n - ell] if n >= ell else 0))
        assert 0 <= a[-1] <= (1 << n)
    return a


def marker_set(ell, r):
    # Prefix 0^r 1, suffix 1, middle contains no 0^r.
    return ['0' * r + '1' + ''.join(v) + '1'
            for v in product('01', repeat=ell - r - 2)
            if '0' * r not in ''.join(v)]


def check_marker_families():
    checks = 0
    for ell, r in [(4, 1), (5, 2), (6, 2), (7, 3), (8, 3)]:
        C = marker_set(ell, r)
        assert C and len(set(C)) == len(C)
        assert all(u[-k:] != v[:k] for u in C for v in C for k in range(1, ell))
        for s in sorted({1, max(1, len(C) // 2), len(C)}):
            words = C[:s]
            L = min(ell + 6, 14)
            a = marker_avoid_counts(ell, s, L)
            for n in range(L + 1):
                direct = sum(not any(w in ''.join(bits) for w in words)
                             for bits in product('01', repeat=n))
                assert direct == a[n], (ell, r, s, n, direct, a[n])
                # Exact finite inclusion-exclusion for the no-occurrence event.
                M = max(0, n - ell + 1)
                ie = 1 << n
                for j in range(1, M + 1):
                    top = M - (ell - 1) * (j - 1)
                    if top < j:
                        break
                    ie += (-1)**j * comb(top, j) * s**j * (1 << (n - ell * j))
                assert ie == a[n]
                checks += 1
    return checks


def tower_residues(H):
    """Use a single unbordered word of length ell. Compute all first-hit
    masses over a common dyadic denominator without enumerating cylinders."""
    assert H & (H - 1) == 0
    ell = (32 * H - 1).bit_length()
    a = [1]
    while True:
        n = len(a)
        a.append(2 * a[-1] - (a[n - ell] if n >= ell else 0))
        if n >= ell + H and 32 * a[n] <= (1 << n):
            break
    M = n - ell
    totals = [0] * H
    for t in range(H, M + 1):
        v = (2 * a[t + ell - 1] - a[t + ell]) << (M - t)
        assert v >= 0
        totals[t % H] += v
    denom = 1 << n
    assert 16 * sum(totals) >= 15 * denom
    # An exact dyadic subset of base mass 7/(8H) is possible.
    assert max(totals) * 8 * H >= 7 * denom
    return ell, M, Fraction(H * max(totals), denom)


def main():
    assert len(A2) == 16 and longest_survivor(5, A2) == 2
    for w in range(128):
        assert not all(v in A2 for v in (w >> 2, (w >> 1) & 31, w & 31))
    states = len(A2)
    for k in range(3, 17):
        allowed = set(range(1 << (k - 1), (1 << k) - 1)) | {(1 << (k - 2)) - 1}
        assert len(allowed) == 1 << (k - 1)
        assert longest_survivor(k, allowed) == k
        states += len(allowed)
    print('PASS exact saturation language heights 2..16;', states, 'allowed states')
    print('PASS cross-bifix-free recurrence vs exhaustive words and exact inclusion-exclusion:',
          check_marker_families(), 'cases')
    for H in (4, 8, 16, 32, 64, 128):
        ell, M, coverage = tower_residues(H)
        print(f'PASS dyadic tower H={H}, marker length={ell}, lookahead={M}, '
              f'available coverage >= 7/8 (actual {float(coverage):.6f})')


if __name__ == '__main__':
    main()
