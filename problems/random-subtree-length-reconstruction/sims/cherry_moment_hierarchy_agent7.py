#!/usr/bin/env python3
"""Exact diagnostics for the equal-branch-size cherry moment hierarchy.
No external libraries. The oriented-side profile is computed by enumeration,
not the symmetric-polynomial counting argument in the proof.
"""
from collections import Counter
from itertools import combinations
from math import comb, factorial


def tree_sides(b, ks, t=0):
    n = b * len(ks) + t
    full = (1 << n) - 1
    sides = [1 << i for i in range(n)]
    for i, k in enumerate(ks):
        start = i * b
        sides.append(((1 << b) - 1) << start)
        sides += [3 << (start + 2*j) for j in range(k)]
    return n, sides + [full ^ s for s in sides]


def cumulative_profile(sides, order):
    """Ordered tuples, repetition allowed; record successive union sizes."""
    out = Counter()
    def visit(mask, sizes, depth):
        if depth == order:
            out[tuple(sizes)] += 1
            return
        for side in sides:
            nxt = mask | side
            sizes.append(nxt.bit_count())
            visit(nxt, sizes, depth + 1)
            sizes.pop()
    visit(0, [], 0)
    return out


def exact_marginal_sum(b, ks, r, t=0):
    n, sides = tree_sides(b, ks, t)
    total = 0
    for subset in combinations(range(n), b):
        mask = sum(1 << i for i in subset)
        d = sum((s & mask) == s for s in sides)
        total += d**r
    return total


def alternating_pair(r):
    even, odd = [], []
    for k in range(r + 1):
        (even if k % 2 == 0 else odd).extend([k] * comb(r, k))
    if len(even) < 3:
        extra = 3 - len(even)
        even += [0] * extra
        odd += [0] * extra
    return 2*r, even, odd


def correction_sum(b, ks, degree):
    return sum((b+k+1)**degree - (b+k)**degree for k in ks)


def main():
    # Direct, ordered cumulative-union profiles: stronger than checking some moments.
    checked = 0
    for r in (2, 3):
        b, a, c = alternating_pair(r)
        n, sa = tree_sides(b, a)
        _, sc = tree_sides(b, c)
        for order in range(1, r + 1):
            assert cumulative_profile(sa, order) == cumulative_profile(sc, order)
            checked += 1
        for degree in range(1, r+2):
            diff = exact_marginal_sum(b,a,degree)-exact_marginal_sum(b,c,degree)
            assert diff == (0 if degree <= r else (r+1)*(-1)**r*factorial(r))
        print(f'r={r}, n={n}: all ordered profiles through {r}, direct marginal separation degree {r+1} PASS', flush=True)
    # High-order finite-difference identities with multiplicities aggregated to avoid huge lists.
    for r in range(2, 41):
        b=2*r
        for degree in range(1,r+2):
            diff = sum((-1)**k*comb(r,k)*((b+k+1)**degree-(b+k)**degree) for k in range(r+1))
            assert diff == (0 if degree <= r else (r+1)*(-1)**r*factorial(r))
    print(f'{checked} direct profile comparisons; r=2..40 exact finite-difference checks PASS')


if __name__ == '__main__':
    main()
