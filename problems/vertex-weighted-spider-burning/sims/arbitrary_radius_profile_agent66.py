#!/usr/bin/env python3
"""Exact short-profile spider cover tests and analytic threshold certificates.
No external dependencies.  A radius multiset and arm lengths are sorted down.
Run --finite for the more expensive exhaustive arbitrary-profile diagnostic.
"""
import argparse
from functools import lru_cache
from itertools import combinations_with_replacement


@lru_cache(maxsize=100000)
def partitions(n, upper, k):
    if n == 0:
        return ((),)
    if k == 0:
        return ()
    return tuple((p,) + t
                 for p in range(max(1, (n + k - 1) // k), min(n, upper) + 1)
                 for t in partitions(n - p, p, k - 1))


@lru_cache(maxsize=200000)
def pack(caps, demands):
    """Allocate whole interval capacities to demands (unused permitted)."""
    if not demands:
        return True
    if not caps or sum(caps) < sum(demands) or len(caps) < len(demands):
        return False
    if len(demands) == 1:
        return True
    c = caps[0]
    for i, d in enumerate(demands):
        if i and d == demands[i - 1]:
            continue
        ds = tuple(sorted(demands[:i] + demands[i + 1:] +
                          ((d - c,) if d > c else ()), reverse=True))
        if pack(caps[1:], ds):
            return True
    return False


def cover(radii, arms):
    """Exact distinguished head-ball normal form (see proof)."""
    for ri, r in enumerate(radii):
        if ri and r == radii[ri - 1]:
            continue
        caps = tuple(2*s + 1 for i, s in enumerate(radii) if i != ri)
        ds = tuple(L - r for L in arms if L > r)
        if pack(caps, ds):
            return True
        for i, L in enumerate(arms):
            if i and L == arms[i - 1]:
                continue
            for shift in range(1, min(r, L) + 1):
                k = r - shift
                ds = tuple(sorted((d for j, X in enumerate(arms)
                                   if (d := X - k - (2*shift if j == i else 0)) > 0),
                                  reverse=True))
                if pack(caps, ds):
                    return True
    return False


def universal_witness(radii):
    C = sum(2*r + 1 for r in radii)
    for arms in partitions(C - 1, C - 1, len(radii) + 1):
        if not cover(radii, arms):
            return arms
    return None


def prefix_tests(radii):
    C = Q = sum(2*r + 1 for r in radii)
    R = radii[0]
    for p, r in enumerate(radii, 1):
        Q -= 2*r + 1
        if p >= 2 and C >= (p + 1)*(R + Q//2 + 1) + Q % 2:
            return False
    return True


def singleton_threshold(R, a):
    assert R >= 1 and a >= 2
    return max(d*((((a + 1)*R + a - 2) - (a - 1)*d)//R)
               for d in range(1, R + 1))


def radius2_threshold(a, b):
    if a == 1:
        return 0
    if b == 0:
        return singleton_threshold(2, a)
    return a + (a % 2 if b == 1 else 0)


def test_thresholds():
    # Balanced singleton obstruction: all shifts analytically forbidden,
    # verify exact interval-packing algorithm in a bounded window.
    checked = 0
    for R in range(1, 13):
        for a in range(2, 13):
            H = singleton_threshold(R, a)
            d = next(d for d in range(1, R + 1)
                     if d*((((a + 1)*R + a - 2) - (a - 1)*d)//R) == H)
            K = H//d
            arms = (R + d,)*(a - 1 + K)
            rs = (R,)*a + (0,)*(H - 1)
            assert 1 + sum(arms) <= sum(2*r + 1 for r in rs)
            assert not cover(rs, arms), (R, a, H, arms)
            assert H >= (singleton_threshold(R, a - 1) if a > 2 else 0)
            checked += 1
    print('balanced singleton obstructions:', checked, flush=True)
    checked = 0
    for a in range(2, 13):
        for b in range(7):
            c = radius2_threshold(a, b)
            # Hub cover sufficiency for every short arm composition.
            A = a + b - 1
            C = 5*a + 3*b + c
            for x in range((C - 1)//4 + 1):
                for y in range((C - 1 - 4*x)//3 + 1):
                    assert max(0, x - A) + max(0, x + y - A) <= c
            rs = (2,)*a + (1,)*b + (0,)*(c - 1)
            if b == 0:
                d = next(d for d in (1, 2) if d*((3*a - (a - 1)*d)//2) == c)
                arms = (2 + d,)*(a - 1 + c//d)
            elif c == a:
                arms = (3,)*(2*a + b - 1) + (1,)
            else:
                assert b == 1 and a % 2
                arms = (4,)*((3*a + 1)//2)
            assert 1 + sum(arms) <= sum(2*r + 1 for r in rs)
            assert not cover(rs, arms), (a, b, c, arms)
            checked += 1
    print('radius <=2 threshold boundary profiles:', checked, flush=True)
    rs = (2,)*4 + (0,)*4
    arms = (4,)*5 + (3,)
    assert prefix_tests(rs) and 1 + sum(arms) == sum(2*r + 1 for r in rs)
    assert not cover(rs, arms)
    print('24-vertex prefix-test counterexample: PASS', flush=True)


def finite():
    for B, M in [(3, 12), (4, 9), (5, 7), (6, 5), (7, 4)]:
        n = yes = mismatches = 0
        for rr in combinations_with_replacement(range(M + 1), B):
            rs = rr[::-1]
            witness = universal_witness(rs)
            predicted = prefix_tests(rs)
            n += 1
            yes += witness is None
            if predicted != (witness is None):
                mismatches += 1
                print('mismatch:', rs, witness, flush=True)
            pack.cache_clear()
        print('B, maxR, profiles, universal, prefix mismatches:',
              B, M, n, yes, mismatches, flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--finite', action='store_true')
    args = parser.parse_args()
    test_thresholds()
    if args.finite:
        finite()
