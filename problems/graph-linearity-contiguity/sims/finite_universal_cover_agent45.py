#!/usr/bin/env python3
"""Independent exact finite diagnostics for the interval-cover companion.

This does not enumerate all global order families or assert global
optimality. The all-n result is proved in the accompanying manuscript.
Only Python's standard library is needed.
"""

from fractions import Fraction
from itertools import permutations
from math import comb, factorial


def check_local_probabilities():
    total_orders = 0
    total_subsets = 0
    for b in range(1, 9):
        counts = [0] * (1 << b)
        for perm in permutations(range(b)):
            total_orders += 1
            counts[0] += 1
            for start in range(b):
                mask = 0
                for end in range(start, b):
                    mask |= 1 << perm[end]
                    counts[mask] += 1
        for mask, count in enumerate(counts):
            s = mask.bit_count()
            expected = factorial(b) if s == 0 else factorial(s) * factorial(b-s+1)
            assert count == expected, (b, mask, count, expected)
            total_subsets += 1
        minimum = min(Fraction(count, factorial(b)) for count in counts)
        assert minimum == Fraction(b+1, comb(b+1, (b+1)//2))
    print(f"PASS local exact counts: {total_orders} orders, {total_subsets} subsets, b=1..8")


def is_interval(mask, order):
    locations = [i for i, v in enumerate(order) if mask & (1 << v)]
    return not locations or locations[-1] - locations[0] + 1 == len(locations)


def deterministic_orders(n):
    blocks = [tuple(range(a, min(a+4, n))) for a in range(0, n, 4)]
    baseline = tuple(range(n))
    orders = [baseline]
    for i, block in enumerate(blocks):
        alternate = tuple(block[t] for t in (2, 0, 3, 1) if t < len(block))
        orders.append(sum((alternate if j == i else part for j, part in enumerate(blocks)), ()))
    return blocks, orders


def check_four_block_construction():
    cases = 0
    for n in range(1, 17):
        blocks, orders = deterministic_orders(n)
        block_masks = [sum(1 << v for v in part) for part in blocks]
        for target in range(1 << n):
            pieces = [target & mask for mask in block_masks]
            hard = [i for i, piece in enumerate(pieces) if not is_interval(piece, orders[0])]
            easy = [i for i in range(len(blocks)) if i not in hard]
            assignment = {i: i+1 for i in hard}
            for i, j in zip(easy, easy[1:]):
                assignment[i] = j+1
            if easy:
                assignment[easy[-1]] = 0
            assert len(assignment) == len(blocks)
            assert len(set(assignment.values())) == len(blocks)
            union = 0
            for i, j in assignment.items():
                assert is_interval(pieces[i], orders[j]), (n, target, i, j)
                assert not union & pieces[i]
                union |= pieces[i]
            assert union == target
            cases += 1
    print(f"PASS deterministic four-block construction: all {cases} targets for n=1..16")


def missing_subset_expectation(t, h):
    assert h >= 1
    return sum((Fraction(comb(t, s)) *
                (1-Fraction(t-s+1, comb(t, s)))**h
                for s in range(1, t)), Fraction())


def choose(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def finite_hall_bound(n, b, k):
    """Exact rational upper bound (3), equal blocks and a final remainder."""
    m = (n+b-1)//b
    assert k >= m
    t = n-b*(m-1)
    total = Fraction()
    for r in range(1, m+1):
        h = k-r+1
        regular = min(Fraction(1), missing_subset_expectation(b, h))
        final = min(Fraction(1), missing_subset_expectation(t, h))
        er = (choose(m-1, r) * regular**r +
              choose(m-1, r-1) * regular**(r-1) * final)
        total += comb(k, r-1) * er
    return total


def check_exact_finite_criterion():
    n, b = 64, 4
    m = (n+b-1)//b
    for k in range(m, n+1):
        bound = finite_hall_bound(n, b, k)
        if bound < 1:
            assert bound.numerator < bound.denominator
            print(f"PASS exact rational Hall criterion: n={n}, b={b}, k={k}, bound={float(bound):.9g}")
            print("  This illustrates the criterion; the deterministic bound is stronger for this small n.")
            break
    else:
        raise AssertionError("Expected a finite Hall certificate")


if __name__ == "__main__":
    check_local_probabilities()
    check_four_block_construction()
    check_exact_finite_criterion()

