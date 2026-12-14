#!/usr/bin/env python3
"""Independent exact histogram audit of fixed-stock nested reserve greedy.

Unlike the author replay this enumerates count vectors, not labeled subsets.
It includes impossible quotas, overlarge budgets, zero quotas, empty stock,
repeated thresholds and threshold order permutations. The universal proof is
in the accompanying Lean files; these finite checks are falsification tests.
"""
from itertools import product, combinations_with_replacement
from collections import defaultdict
from random import Random


def tails(counts):
    out = [0] * (len(counts) + 1)
    for r in range(len(counts) - 1, -1, -1):
        out[r] = out[r + 1] + counts[r]
    return out


def low_mass(counts):
    out, s = [], 0
    for r, c in enumerate(counts):
        s += c << r
        out.append(s)
    return tuple(out)


def solve(counts, W, reserves):
    """Histogram-batched greedy, independent of the token-list Lean code."""
    h = tails(counts)
    caps = [[a, (h[a] if a < len(h) else 0) - m] for a, m in reserves]
    if any(c < 0 for _, c in caps):
        return None
    remaining = list(counts)
    for r in range(len(counts) - 1, -1, -1):
        k = min([counts[r], W >> r] + [c for a, c in caps if a <= r])
        W -= k << r
        remaining[r] -= k
        for pair in caps:
            if pair[0] <= r:
                pair[1] -= k
    return tuple(remaining) if W == 0 else None


def solve_fast(counts, W, reserves):
    """O(R+q) arithmetic operations for R+1 ranks and q quota constraints.

    At descending rank r, every earlier selected token lies in every active
    tail a<=r. Thus one selected-count accumulator suffices; prefix minima
    of the original caps give the strongest active constraint.
    """
    h = tails(counts)
    cap_at = [sum(counts)] * len(counts)
    for a, m in reserves:
        cap = (h[a] if a < len(h) else 0) - m
        if cap < 0:
            return None
        if a < len(counts):
            cap_at[a] = min(cap_at[a], cap)
    for r in range(1, len(counts)):
        cap_at[r] = min(cap_at[r], cap_at[r - 1])
    selected = 0
    remaining = list(counts)
    for r in range(len(counts) - 1, -1, -1):
        assert selected <= cap_at[r]
        k = min(counts[r], W >> r, cap_at[r] - selected)
        W -= k << r
        selected += k
        remaining[r] -= k
    return tuple(remaining) if W == 0 else None


def exact_by_mass(counts):
    """Every integer count vector 0<=x_r<=counts[r] is one histogram of
    removed tokens; all such vectors are realized by choosing occurrences."""
    out = defaultdict(list)
    for removed in product(*(range(c + 1) for c in counts)):
        W = sum(x << r for r, x in enumerate(removed))
        surv = tuple(c - x for c, x in zip(counts, removed))
        out[W].append((surv, tails(surv), low_mass(surv)))
    return out


def check(counts, W, reserves, by_mass):
    feasible = [item for item in by_mass.get(W, ())
                if all((item[1][a] if a < len(item[1]) else 0) >= m
                       for a, m in reserves)]
    g = solve(counts, W, reserves)
    assert solve_fast(counts, W, reserves) == g
    assert (g is not None) == bool(feasible), (counts, W, reserves, g, feasible)
    if g is not None:
        assert any(g == item[0] for item in feasible)
        cm = low_mass(g)
        assert all(all(x >= y for x, y in zip(cm, item[2])) for item in feasible)


def exhaustive():
    n = 0
    # Includes empty list and all stocks of 0..2 tokens in each of four ranks.
    for counts in product(range(3), repeat=4):
        by_mass = exact_by_mass(counts)
        h = tails(counts)
        total = sum(c << r for r, c in enumerate(counts))
        choices = [(a, m) for a in range(5) for m in range(h[a] + 2)]
        reserve_families = [()] + [(p,) for p in choices]
        reserve_families += list(combinations_with_replacement(choices, 2))
        for W in range(total + 2):
            for reserves in reserve_families:
                check(counts, W, reserves, by_mass)
                n += 1
    return n


def random_replay(n=20000, seed=1065197):
    rng = Random(seed)
    for _ in range(n):
        R = rng.randrange(1, 10)
        counts = [0] * R
        for _ in range(rng.randrange(0, 13)):
            counts[rng.randrange(R)] += 1
        counts = tuple(counts)
        h = tails(counts)
        W = rng.randrange(sum(c << r for r, c in enumerate(counts)) + 2)
        reserves = []
        for _ in range(rng.randrange(0, 9)):
            a = rng.randrange(R + 2)
            m = rng.randrange((h[a] if a < len(h) else 0) + 2)
            reserves.append((a, m))
        by_mass = exact_by_mass(counts)
        check(counts, W, reserves, by_mass)
        # Also stress feasible cases: derive requirements from a real witness.
        W = rng.choice(list(by_mass))
        witness = rng.choice(by_mass[W])
        reserves = []
        for _ in range(rng.randrange(0, 9)):
            a = rng.randrange(R + 2)
            m = rng.randrange((witness[1][a] if a < len(witness[1]) else 0) + 1)
            reserves.append((a, m))
        check(counts, W, reserves, by_mass)
    return 2 * n


if __name__ == '__main__':
    print('exhaustive PASS', exhaustive(), flush=True)
    print('random PASS', random_replay(), 'seed=1065197', flush=True)
