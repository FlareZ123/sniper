#!/usr/bin/env python3
"""Independent exact check of the degree-slot greedy lower-bound lemma.

A job i has release degree lo[i], upper core-degree bound hi[i], and costs
max(0, d-hi[i]) when assigned to a degree slot d >= max(3, lo[i]). Each
integer degree d has capacity M. The reference solver is exact bitmask DP;
the candidate is the earliest-slot/minimum-hi greedy rule in the Agent32
terminal-core proof.
"""
from functools import lru_cache
from itertools import product
import random

INF = 10**9


def greedy(lo, hi, capacity, max_degree):
    n = len(lo)
    used = set()
    total = 0
    assignment = []
    for degree in range(3, max_degree + 1):
        for _ in range(capacity):
            available = [i for i in range(n)
                         if i not in used and max(3, lo[i]) <= degree]
            if not available:
                break
            i = min(available, key=lambda j: (hi[j], j))
            used.add(i)
            cost = max(0, degree - hi[i])
            total += cost
            assignment.append((degree, i, cost))
    return (total if len(used) == n else INF), assignment


def exact_dp(lo, hi, capacity, max_degree):
    n = len(lo)
    slots = [d for d in range(3, max_degree + 1)
             for _ in range(capacity)]

    @lru_cache(maxsize=None)
    def solve(j, remaining):
        if remaining == 0:
            return 0
        if j == len(slots):
            return INF
        d = slots[j]
        best = solve(j + 1, remaining)  # leave this slot unused
        bits = remaining
        while bits:
            bit = bits & -bits
            i = bit.bit_length() - 1
            bits ^= bit
            if max(3, lo[i]) <= d:
                best = min(best, max(0, d - hi[i]) +
                           solve(j + 1, remaining ^ bit))
        return best

    return solve(0, (1 << n) - 1)


def check_case(lo, hi, capacity, max_degree):
    g, assignment = greedy(lo, hi, capacity, max_degree)
    optimum = exact_dp(lo, hi, capacity, max_degree)
    if g != optimum:
        raise AssertionError((lo, hi, capacity, max_degree,
                              g, optimum, assignment))


def main():
    cases = 0
    # Exhaust all release/upper-bound intervals for up to three jobs.
    for max_degree in range(3, 7):
        intervals = [(lo, hi) for lo in range(max_degree + 1)
                     for hi in range(lo, max_degree + 1)]
        for n in range(1, 4):
            for capacity in (1, 2):
                for data in product(intervals, repeat=n):
                    lo = tuple(x[0] for x in data)
                    hi = tuple(x[1] for x in data)
                    check_case(lo, hi, capacity, max_degree)
                    cases += 1

    # Broader deterministic randomized cross-check, including infeasible
    # systems and more jobs than the exhaustive small family.
    rng = random.Random(0x395A114)
    for _ in range(50_000):
        max_degree = rng.randint(3, 9)
        n = rng.randint(1, 8)
        capacity = rng.randint(1, 3)
        intervals = []
        for _ in range(n):
            lo = rng.randint(0, max_degree + 2)
            hi = rng.randint(lo, max_degree + 2)
            intervals.append((lo, hi))
        lo = tuple(x[0] for x in intervals)
        hi = tuple(x[1] for x in intervals)
        check_case(lo, hi, capacity, max_degree)
        cases += 1

    print(f"PASS: {cases} exact greedy-vs-DP comparisons")


if __name__ == "__main__":
    main()
