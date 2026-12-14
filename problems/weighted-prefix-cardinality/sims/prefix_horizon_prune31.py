#!/usr/bin/env python3
"""Reproducible frontier-preservation tests for horizon-aware prefix pruning."""
from collections import defaultdict
from itertools import product
import random


def trim(h):
    h = list(h)
    while h and h[-1] == 0:
        h.pop()
    return tuple(h)


def expand_hist(f):
    out = [0] * (len(f) + 1)
    for r, n in enumerate(f):
        out[r] += n
        out[r + 1] += n
    return trim(out)


def remove_choices(e, demand):
    out = set()
    chosen = [0] * len(e)

    def rec(r, remaining):
        if r == len(e):
            if remaining == 0:
                out.add(trim(e[i] - chosen[i] for i in range(len(e))))
            return
        weight = 1 << r
        for n in range(min(e[r], remaining // weight) + 1):
            chosen[r] = n
            rec(r + 1, remaining - n * weight)
        chosen[r] = 0

    rec(0, demand)
    return out


def step(states, demand):
    return {g for f in states for g in remove_choices(expand_hist(f), demand)}


def full_dp(profile):
    states = {(1,)}
    for demand in profile:
        states = step(states, demand)
    return states


def cumulative(h, s):
    return sum((1 << r) * (h[r] if r < len(h) else 0) for r in range(s + 1))


def refines(x, y):
    return all(cumulative(x, s) >= cumulative(y, s)
               for s in range(max(len(x), len(y))))


def high_signature(h, cutoff):
    return tuple(h[cutoff:]) if cutoff < len(h) else ()


def low_refines(x, y, cutoff):
    low_total_x = 0 if cutoff == 0 else cumulative(x, cutoff - 1)
    low_total_y = 0 if cutoff == 0 else cumulative(y, cutoff - 1)
    return (low_total_x == low_total_y
            and all(cumulative(x, s) >= cumulative(y, s)
                    for s in range(cutoff)))


def horizon_dominates(x, y, cutoff):
    return (high_signature(x, cutoff) == high_signature(y, cutoff)
            and low_refines(x, y, cutoff))


def safe_prune(states, cutoff):
    return {y for y in states
            if not any(x != y and horizon_dominates(x, y, cutoff)
                       for x in states)}


def safe_dp(profile, final_threshold):
    states = {(1,)}
    depth = len(profile)
    for j, demand in enumerate(profile, start=1):
        states = step(states, demand)
        remaining = depth - j
        cutoff = max(0, final_threshold - remaining)
        states = safe_prune(states, cutoff)
    return states


def high_count(h, threshold):
    return sum(h[threshold:])


def frontier(states, threshold, quota):
    feasible = [h for h in states if high_count(h, threshold) >= quota]
    return {x for x in feasible
            if not any(x != y and refines(y, x) for y in feasible)}


def random_subset_profile(rng, depth):
    free = {""}
    profile = []
    for _ in range(depth):
        children = {w + c for w in free for c in "ab"}
        p = rng.uniform(0.1, 0.9)
        deleted = {w for w in children if rng.random() < p}
        profile.append(sum(1 << w.count("a") for w in deleted))
        free = children - deleted
    return tuple(profile)


def main():
    y = (1, 2, 4, 4)
    z = (1, 4, 1, 3, 1)
    full16 = full_dp((0, 0, 4, 16))
    safe16 = safe_dp((0, 0, 4, 16), 3)
    assert len(full16) == 11 and len(safe16) == 6
    assert frontier(full16, 3, 4) == {y, z}
    assert frontier(safe16, 3, 4) == {y, z}

    full32 = full_dp((0, 0, 4, 32))
    safe32 = safe_dp((0, 0, 4, 32), 3)
    assert len(full32) == 17 and len(safe32) == 7
    for quota in range(9):
        assert frontier(full32, 3, quota) == frontier(safe32, 3, quota)

    depth3_profiles = 0
    for w1, w2, w3 in product(range(4), range(10), range(28)):
        profile = (w1, w2, w3)
        full = full_dp(profile)
        pruned = safe_dp(profile, 1)
        for threshold in range(1, 5):
            for quota in range(1, 4):
                assert frontier(full, threshold, quota) == frontier(
                    pruned, threshold, quota), (profile, threshold, quota)
        depth3_profiles += 1

    rng = random.Random(31014)
    for _ in range(1000):
        profile = []
        total = 1
        for _depth in range(4):
            total *= 3
            profile.append(rng.randrange(total + 1))
        profile = tuple(profile)
        full = full_dp(profile)
        for threshold in range(1, 6):
            pruned = safe_dp(profile, threshold)
            for quota in range(1, 5):
                assert frontier(full, threshold, quota) == frontier(
                    pruned, threshold, quota), (profile, threshold, quota)

    rng = random.Random(301214)
    subset_profiles = 0
    for depth in range(2, 6):
        for _ in range(90):
            profile = random_subset_profile(rng, depth)
            full = full_dp(profile)
            for threshold in range(1, depth + 2):
                pruned = safe_dp(profile, threshold)
                for quota in range(1, 5):
                    assert frontier(full, threshold, quota) == frontier(
                        pruned, threshold, quota), (profile, threshold, quota)
            subset_profiles += 1

    print(f"W=(0,0,4,16): {len(full16)} -> {len(safe16)} states; frontier {sorted(frontier(safe16, 3, 4))}")
    print(f"W=(0,0,4,32): {len(full32)} -> {len(safe32)} states; quota frontiers m=0..8 agree")
    print(f"exhaustive depth-3 profiles: {depth3_profiles}; thresholds 1..4; quotas 1..3")
    print("uniform depth-4 profiles: 1000; thresholds 1..5; quotas 1..4; seed=31014")
    print(f"subset-generated profiles: {subset_profiles}; depths 2..5; seed=301214")
    print("ALL FRONTIER CHECKS PASSED")


if __name__ == "__main__":
    main()
