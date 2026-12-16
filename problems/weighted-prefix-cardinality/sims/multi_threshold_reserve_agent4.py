#!/usr/bin/env python3
"""Exhaustive audit of nested high-rank reserve greedy for dyadic stocks."""
from itertools import product, combinations
import random


def mass(ranks):
    return sum(1 << r for r in ranks)


def histogram(ranks, top):
    out = [0] * (top + 1)
    for r in ranks:
        out[r] += 1
    return tuple(out)


def refines(x, y):
    return all(
        sum((1 << r) * x[r] for r in range(s + 1))
        >= sum((1 << r) * y[r] for r in range(s + 1))
        for s in range(len(x))
    )


def normalize(constraints):
    """For duplicate thresholds, retain the strongest lower-bound quota."""
    by_threshold = {}
    for threshold, reserve in constraints:
        by_threshold[threshold] = max(by_threshold.get(threshold, 0), reserve)
    return tuple(sorted(by_threshold.items()))


def ordinary_low_greedy(items, amount):
    chosen = set()
    remaining = amount
    for rank in sorted({rank for rank, _ in items}, reverse=True):
        group = [index for r, index in items if r == rank]
        take = min(len(group), remaining // (1 << rank))
        chosen.update(group[:take])
        remaining -= take * (1 << rank)
    return chosen if remaining == 0 else None


def nested_reserve_greedy(ranks, amount, constraints):
    """Maximal high selection under all nested tail caps, then exact low fill."""
    constraints = normalize(constraints)
    top = max(ranks, default=0)
    low_threshold = min((a for a, _ in constraints), default=top + 1)
    remaining_caps = [sum(r >= a for r in ranks) - m
                      for a, m in constraints]
    if any(cap < 0 for cap in remaining_caps):
        return None

    chosen = set()
    remaining_mass = amount
    for rank in range(top, low_threshold - 1, -1):
        group = [i for i, r in enumerate(ranks) if r == rank]
        active = [j for j, (a, _) in enumerate(constraints) if a <= rank]
        cap = min((remaining_caps[j] for j in active), default=len(group))
        take = min(len(group), cap, remaining_mass // (1 << rank))
        chosen.update(group[:take])
        remaining_mass -= take * (1 << rank)
        for j in active:
            remaining_caps[j] -= take

    low_items = [(r, i) for i, r in enumerate(ranks) if r < low_threshold]
    low_chosen = ordinary_low_greedy(low_items, remaining_mass)
    return None if low_chosen is None else chosen | low_chosen


def all_feasible_residuals(ranks, amount, constraints):
    top = max(ranks, default=0)
    out = []
    for mask in range(1 << len(ranks)):
        removed = {i for i in range(len(ranks)) if (mask >> i) & 1}
        if sum(1 << ranks[i] for i in removed) != amount:
            continue
        residual = [ranks[i] for i in range(len(ranks)) if i not in removed]
        if all(sum(r >= a for r in residual) >= m for a, m in constraints):
            out.append(histogram(residual, top))
    return out


def check_case(ranks, amount, constraints):
    feasible = all_feasible_residuals(ranks, amount, constraints)
    greedy = nested_reserve_greedy(ranks, amount, constraints)
    if bool(feasible) != (greedy is not None):
        return "feasibility", feasible, greedy
    if feasible:
        residual = histogram([ranks[i] for i in range(len(ranks))
                              if i not in greedy], max(ranks, default=0))
        if not all(refines(residual, other) for other in feasible):
            return "dominance", feasible, residual
    return None


def exhaustive_two_thresholds():
    tested = 0
    for top in range(5):
        for counts in product(range(3), repeat=top + 1):
            ranks = [r for r, count in enumerate(counts) for _ in range(count)]
            if len(ranks) > 7:
                continue
            for amount in range(mass(ranks) + 1):
                for a1 in range(top + 1):
                    for a2 in range(a1 + 1, top + 1):
                        h1 = sum(r >= a1 for r in ranks)
                        h2 = sum(r >= a2 for r in ranks)
                        for m1 in range(h1 + 1):
                            for m2 in range(h2 + 1):
                                constraints = ((a1, m1), (a2, m2))
                                result = check_case(ranks, amount, constraints)
                                if result:
                                    return False, tested, (ranks, amount,
                                                           constraints, result)
                                tested += 1
    return True, tested, None


def exhaustive_three_thresholds():
    tested = 0
    for top in range(4):
        for counts in product(range(3), repeat=top + 1):
            ranks = [r for r, count in enumerate(counts) for _ in range(count)]
            if len(ranks) > 6:
                continue
            for amount in range(mass(ranks) + 1):
                for thresholds in combinations(range(top + 1), 3):
                    quotas = [range(sum(r >= a for r in ranks) + 1)
                              for a in thresholds]
                    for reserves in product(*quotas):
                        constraints = tuple(zip(thresholds, reserves))
                        result = check_case(ranks, amount, constraints)
                        if result:
                            return False, tested, (ranks, amount,
                                                   constraints, result)
                        tested += 1
    return True, tested, None


def random_three_thresholds(samples=30000, seed=992031):
    rng = random.Random(seed)
    for tested in range(samples):
        top = rng.randrange(1, 9)
        n = rng.randrange(1, 13)
        ranks = [rng.randrange(top + 1) for _ in range(n)]
        thresholds = sorted(rng.sample(range(top + 1),
                                       k=min(3, top + 1)))
        constraints = tuple(
            (a, rng.randrange(sum(r >= a for r in ranks) + 1))
            for a in thresholds
        )
        amount = rng.randrange(mass(ranks) + 1)
        result = check_case(ranks, amount, constraints)
        if result:
            return False, tested + 1, (ranks, amount, constraints, result)
    return True, samples, None


def random_many_thresholds(samples=12000, seed=992032):
    rng = random.Random(seed)
    for tested in range(samples):
        top = rng.randrange(1, 11)
        n = rng.randrange(1, 12)
        ranks = [rng.randrange(top + 1) for _ in range(n)]
        k = rng.randrange(1, min(5, top + 1) + 1)
        thresholds = sorted(rng.sample(range(top + 1), k=k))
        constraints = tuple(
            (a, rng.randrange(sum(r >= a for r in ranks) + 1))
            for a in thresholds
        )
        amount = rng.randrange(mass(ranks) + 1)
        result = check_case(ranks, amount, constraints)
        if result:
            return False, tested + 1, (ranks, amount, constraints, result)
    return True, samples, None


if __name__ == "__main__":
    checks = [exhaustive_two_thresholds(),
              exhaustive_three_thresholds(),
              random_three_thresholds(),
              random_many_thresholds()]
    assert all(ok for ok, _, _ in checks), checks
    print("two-threshold exhaustive:", checks[0][1], "PASS")
    print("three-threshold exhaustive:", checks[1][1], "PASS")
    print("up-to-three-threshold random:", checks[2][1], "PASS seed=992031")
    print("up-to-five-threshold random:", checks[3][1], "PASS seed=992032")
