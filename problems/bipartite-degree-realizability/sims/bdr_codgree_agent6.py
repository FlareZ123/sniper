#!/usr/bin/env python3
"""Independent count-based BDR co-degree FPT implementation.

Uses bounded histograms for the small side and checks Gale--Ryser only at
its piecewise-linear breakpoints (cumulative left counts and degree values).
"""
from collections import Counter
from itertools import combinations_with_replacement


def bounded_histograms(capacities, total_cap):
    """Yield every x with 0 <= x[i] <= capacities[i], sum(x) <= total_cap."""
    x = [0] * len(capacities)

    def visit(i, remaining):
        if i == len(capacities):
            yield tuple(x)
            return
        for count in range(min(capacities[i], remaining) + 1):
            x[i] = count
            yield from visit(i + 1, remaining - count)
        x[i] = 0

    yield from visit(0, total_cap)


def _breakpoint_bigraphic(degrees, a_counts, b_counts):
    """Gale--Ryser using cumulative-count and degree breakpoints."""
    a_size = sum(a_counts)
    b_size = sum(b_counts)
    if degrees[0] > b_size:
        return False

    cumulative = []
    running = 0
    for count in a_counts:
        running += count
        cumulative.append(running)

    points = {0, a_size, *cumulative, *degrees}
    for t in points:
        left = 0
        previous = 0
        for degree, current in zip(degrees, cumulative):
            left += degree * (min(t, current) - min(t, previous))
            previous = current
        right = sum(count * min(t, degree)
                    for degree, count in zip(degrees, b_counts))
        if left > right:
            return False
    return True


def bdr_codgree(degrees):
    """Decide bipartite realizability of an explicit degree multiset.

    No ordinary-graphicality promise is assumed.
    """
    n = len(degrees)
    if n == 0:
        return True
    if any(d < 0 or d >= n for d in degrees):
        return False

    multiplicity = Counter(degrees)
    values = sorted(multiplicity, reverse=True)
    delta = values[0]
    total = sum(degrees)
    r = n - 1 - delta

    # Put one maximum-degree occurrence on A. Every remaining occurrence
    # with degree > r+1 is forced to A as well.
    remaining = multiplicity.copy()
    remaining[delta] -= 1
    high = [d for d in values if d > r + 1]
    high_count = sum(remaining[d] for d in high)
    if high_count > r:
        return False

    low = [d for d in values if d <= r + 1]
    capacities = [remaining[d] for d in low]
    high_sum = sum(d * remaining[d] for d in high)

    for x in bounded_histograms(capacities, r - high_count):
        a_counts = []
        b_counts = []
        for d in values:
            a = 1 if d == delta else 0
            if d > r + 1:
                a += remaining[d]
                b = 0
            else:
                q = low.index(d)
                a += x[q]
                b = remaining[d] - x[q]
            a_counts.append(a)
            b_counts.append(b)

        a_size = sum(a_counts)
        b_size = n - a_size
        a_sum = delta + high_sum + sum(d * c for d, c in zip(low, x))
        if 2 * a_sum != total or delta > b_size:
            continue
        if _breakpoint_bigraphic(values, a_counts, b_counts):
            return True
    return False


def _bigraphic(left, right):
    """Reference Gale--Ryser checker for explicitly supplied side sequences."""
    if sum(left) != sum(right):
        return False
    left = sorted(left, reverse=True)
    right = sorted(right, reverse=True)
    if any(d > len(right) for d in left):
        return False
    if any(d > len(left) for d in right):
        return False
    prefix = 0
    for k, degree in enumerate(left, 1):
        prefix += degree
        if prefix > sum(min(k, d) for d in right):
            return False
    return True


def brute_bdr(degrees):
    """Independent reference: enumerate every indexed bipartition."""
    n = len(degrees)
    if n == 0:
        return True
    for mask in range(1 << n):
        left = [degrees[i] for i in range(n) if mask >> i & 1]
        right = [degrees[i] for i in range(n) if not (mask >> i & 1)]
        if _bigraphic(left, right):
            return True
    return False


def exhaustive_check(max_n=9):
    checked = 0
    for n in range(1, max_n + 1):
        for degrees in combinations_with_replacement(range(n), n):
            expected = brute_bdr(degrees)
            actual = bdr_codgree(degrees)
            if actual != expected:
                raise AssertionError((n, degrees, expected, actual))
            checked += 1
    return checked


if __name__ == "__main__":
    print(f"PASS: {exhaustive_check()} multisets, all n <= 9")
