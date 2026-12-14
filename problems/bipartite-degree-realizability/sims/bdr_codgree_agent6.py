#!/usr/bin/env python3
"""Independent count-based implementation of the BDR co-degree FPT algorithm.

For an input degree multiset D of length n, put r = n - 1 - max(D).
The algorithm enumerates only the at-most-r low-degree entries that may join
the distinguished maximum-degree vertex and the forced high-degree entries.
The large side is represented by multiplicities, never materialized per
candidate histogram.
"""
from itertools import combinations_with_replacement


def bounded_histograms(capacities, total_cap):
    """Yield every x with 0 <= x[d] <= capacities[d] and sum(x) <= total_cap."""
    x = [0] * len(capacities)

    def visit(d, remaining):
        if d == len(capacities):
            yield tuple(x)
            return
        for count in range(min(capacities[d], remaining) + 1):
            x[d] = count
            yield from visit(d + 1, remaining - count)
        x[d] = 0

    yield from visit(0, total_cap)


def bdr_codgree(degrees):
    """Decide if degrees are the vertex-degree multiset of a simple bipartite graph.

    No ordinary-graphicality promise is assumed. The input is an explicit list.
    """
    n = len(degrees)
    if n == 0:
        return True
    if any(d < 0 or d >= n for d in degrees):
        return False

    freq = [0] * n
    total = 0
    delta = 0
    for d in degrees:
        freq[d] += 1
        total += d
        delta = max(delta, d)

    r = n - 1 - delta
    # Reserve one occurrence of delta for the maximum-degree vertex.
    freq[delta] -= 1

    high_count = sum(freq[d] for d in range(r + 2, n))
    if high_count > r:
        return False
    high = [d for d in range(r + 2, n) for _ in range(freq[d])]
    high_sum = sum(high)

    # Degrees above n-1 cannot occur; pad impossible low categories by zero
    # when r+1 >= n-1.
    low_cap = [freq[d] if d < n else 0 for d in range(r + 2)]

    for x in bounded_histograms(low_cap, r - high_count):
        a_size = 1 + high_count + sum(x)
        b_size = n - a_size
        a_sum = delta + high_sum + sum(d * count for d, count in enumerate(x))
        if 2 * a_sum != total:
            continue

        # Since a_size <= r+1, b_size >= delta, so all A-degrees fit in B.
        if delta > b_size:
            continue

        # B contains only degrees 0,...,r+1. Gale-Ryser's final inequality
        # would also reject a B-degree > a_size; check it explicitly.
        b_counts = [low_cap[d] - x[d] for d in range(r + 2)]
        if any(count and d > a_size for d, count in enumerate(b_counts)):
            continue

        left = [delta] + high
        for d, count in enumerate(x):
            left.extend([d] * count)
        left.sort(reverse=True)

        # Gale-Ryser inequalities, with the right side evaluated from counts.
        prefix = 0
        for k, degree in enumerate(left, 1):
            prefix += degree
            rhs = sum(count * min(k, d) for d, count in enumerate(b_counts))
            if prefix > rhs:
                break
        else:
            return True

    return False


def _bigraphic(left, right):
    """Reference Gale-Ryser checker for explicitly supplied side sequences."""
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
