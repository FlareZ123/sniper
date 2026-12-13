#!/usr/bin/env python3
"""Exhaustive and seeded-random audit of multiple-reserve quota greedy."""
from itertools import product
import random


def mass(ranks):
    return sum(1 << r for r in ranks)


def hist(ranks, top):
    out = [0] * (top + 1)
    for r in ranks:
        out[r] += 1
    return tuple(out)


def refines(x, y):
    """Equal-total dyadic x refines y iff every low cumulative mass is >=."""
    return all(
        sum((1 << r) * x[r] for r in range(s + 1))
        >= sum((1 << r) * y[r] for r in range(s + 1))
        for s in range(len(x))
    )


def greedy_indices(items, amount):
    """Select an exact mass by descending dyadic greedy; items=(rank,token)."""
    chosen = set()
    remaining = amount
    for rank in sorted({r for r, _ in items}, reverse=True):
        group = [(r, t) for r, t in items if r == rank]
        take = min(len(group), remaining // (1 << rank))
        chosen.update(t for _, t in group[:take])
        remaining -= take * (1 << rank)
    return chosen if remaining == 0 else None


def ordinary_greedy(ranks, amount):
    return greedy_indices([(r, i) for i, r in enumerate(ranks)], amount)


def quota_greedy(ranks, amount, threshold, keep):
    """Select at most |H|-keep high coins, then fill from low coins."""
    items = [(r, i) for i, r in enumerate(ranks)]
    high = [(r, i) for r, i in items if r >= threshold]
    low = [(r, i) for r, i in items if r < threshold]
    cap = len(high) - keep
    if cap < 0:
        return None
    chosen = set()
    remaining = amount
    for rank in sorted({r for r, _ in high}, reverse=True):
        group = [(r, i) for r, i in high if r == rank]
        take = min(len(group), cap, remaining // (1 << rank))
        chosen.update(i for _, i in group[:take])
        cap -= take
        remaining -= take * (1 << rank)
    low_chosen = greedy_indices(low, remaining)
    return None if low_chosen is None else chosen | low_chosen


def transformed_greedy(ranks, amount, threshold, keep):
    """Independent implementation: undo small selected high coins, refund low."""
    chosen = ordinary_greedy(ranks, amount)
    if chosen is None:
        return None
    residual = [i for i in range(len(ranks)) if i not in chosen]
    q = sum(ranks[i] >= threshold for i in residual)
    if q >= keep:
        return chosen
    k = keep - q
    selected_high = sorted(
        (i for i in chosen if ranks[i] >= threshold),
        key=lambda i: (ranks[i], i),
    )
    if len(selected_high) < k:
        return None
    refund = selected_high[:k]
    refund_mass = sum(1 << ranks[i] for i in refund)
    low_free = [(ranks[i], i) for i in residual if ranks[i] < threshold]
    refund_low = greedy_indices(low_free, refund_mass)
    if refund_low is None:
        return None
    return (chosen - set(refund)) | refund_low


def all_feasible_residuals(ranks, amount, threshold, keep):
    out = []
    for mask in range(1 << len(ranks)):
        chosen = {i for i in range(len(ranks)) if (mask >> i) & 1}
        if sum(1 << ranks[i] for i in chosen) != amount:
            continue
        residual = [ranks[i] for i in range(len(ranks)) if i not in chosen]
        if sum(r >= threshold for r in residual) >= keep:
            out.append(hist(residual, max(ranks, default=0)))
    return out


def check_case(ranks, amount, threshold, keep):
    feasible = all_feasible_residuals(ranks, amount, threshold, keep)
    qg = quota_greedy(ranks, amount, threshold, keep)
    tg = transformed_greedy(ranks, amount, threshold, keep)
    if bool(feasible) != (qg is not None):
        return "feasibility", feasible, qg, tg
    if qg is not None and tg is not None:
        rq = hist(
            [ranks[i] for i in range(len(ranks)) if i not in qg],
            max(ranks, default=0),
        )
        rt = hist(
            [ranks[i] for i in range(len(ranks)) if i not in tg],
            max(ranks, default=0),
        )
        if rq != rt:
            return "implementation", feasible, rq, rt
    if feasible:
        residual = [ranks[i] for i in range(len(ranks)) if i not in qg]
        candidate = hist(residual, max(ranks, default=0))
        if not all(refines(candidate, y) for y in feasible):
            return "dominance", feasible, qg, tg
    return None


def exhaustive():
    cases = 0
    for top in range(5):
        for counts in product(range(3), repeat=top + 1):
            ranks = [r for r, c in enumerate(counts) for _ in range(c)]
            if len(ranks) > 7:
                continue
            for amount in range(mass(ranks) + 1):
                for threshold in range(top + 1):
                    high_count = sum(r >= threshold for r in ranks)
                    for keep in range(1, high_count + 1):
                        result = check_case(ranks, amount, threshold, keep)
                        if result:
                            print("FAIL", ranks, amount, threshold, keep, result)
                            return False, cases
                        cases += 1
    return True, cases


def random_replay(samples=50000, seed=872331):
    rng = random.Random(seed)
    tested = 0
    for case in range(samples):
        top = rng.randrange(1, 9)
        n = rng.randrange(1, 12)
        ranks = [rng.randrange(top + 1) for _ in range(n)]
        amount = rng.randrange(mass(ranks) + 1)
        threshold = rng.randrange(top + 1)
        high_count = sum(r >= threshold for r in ranks)
        if not high_count:
            continue
        keep = rng.randrange(1, high_count + 1)
        tested += 1
        result = check_case(ranks, amount, threshold, keep)
        if result:
            print("RANDOM FAIL", case, ranks, amount, threshold, keep, result)
            return False, tested
    return True, tested


if __name__ == "__main__":
    ok1, n1 = exhaustive()
    ok2, n2 = random_replay()
    print(f"exhaustive={ok1} cases={n1}")
    print(f"random={ok2} cases={n2} seed=872331")
    raise SystemExit(0 if ok1 and ok2 else 1)
