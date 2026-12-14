#!/usr/bin/env python3
"""Finite falsification tests for the divisibility-scale reserve theorem."""
from itertools import combinations, product
from random import Random

SCALES = (
    (1, 3, 6, 18), (2, 4, 12, 24), (1, 2, 6, 18),
    (1, 4, 8, 40), (1, 3, 12, 24, 120),
    (1, 1, 2, 2, 6), (2, 2, 2, 4),
)


def ranks_of(counts):
    return [r for r, count in enumerate(counts) for _ in range(count)]


def refines(x, y, weights):
    return all(
        sum(weights[r] for r in x if r <= s)
        >= sum(weights[r] for r in y if r <= s)
        for s in range(len(weights))
    )


def greedy(weights, counts, budget, constraints):
    ranks = ranks_of(counts)
    if not constraints:
        return None
    caps = [sum(counts[a:]) - quota for a, quota in constraints]
    if any(cap < 0 for cap in caps):
        return None
    low = constraints[0][0]
    chosen, remaining = set(), budget
    for rank in range(len(counts) - 1, low - 1, -1):
        active = [j for j, (a, _) in enumerate(constraints) if a <= rank]
        cap = min((caps[j] for j in active), default=counts[rank])
        ids = [i for i, r in enumerate(ranks) if r == rank]
        take = min(len(ids), cap, remaining // weights[rank])
        chosen.update(ids[:take])
        remaining -= take * weights[rank]
        for j in active:
            caps[j] -= take
    for rank in range(low - 1, -1, -1):
        ids = [i for i, r in enumerate(ranks) if r == rank]
        take = min(len(ids), remaining // weights[rank])
        chosen.update(ids[:take])
        remaining -= take * weights[rank]
    return chosen if remaining == 0 else None


def exhaustive(weights, counts, budget, constraints):
    ranks = ranks_of(counts)
    out = []
    for mask in range(1 << len(ranks)):
        removed = {i for i in range(len(ranks)) if (mask >> i) & 1}
        if sum(weights[ranks[i]] for i in removed) != budget:
            continue
        residual = [ranks[i] for i in range(len(ranks)) if i not in removed]
        if all(sum(r >= a for r in residual) >= q for a, q in constraints):
            out.append(residual)
    return out


def check(weights, counts, budget, constraints):
    feasible = exhaustive(weights, counts, budget, constraints)
    chosen = greedy(weights, counts, budget, constraints)
    if bool(feasible) != (chosen is not None):
        return ("feasibility", weights, counts, budget, constraints, feasible, chosen)
    if chosen is not None:
        ranks = ranks_of(counts)
        residual = [ranks[i] for i in range(len(ranks)) if i not in chosen]
        if not all(refines(residual, other, weights) for other in feasible):
            return ("dominance", weights, counts, budget, constraints, feasible, residual)
    return None


def main():
    tested = 0
    for scale in SCALES:
        for length in range(1, len(scale) + 1):
            weights = scale[:length]
            for counts in product(range(2), repeat=length):
                if sum(counts) > 5:
                    continue
                for q in range(1, min(2, length) + 1):
                    for thresholds in combinations(range(length), q):
                        quotas = [range(sum(counts[a:]) + 1) for a in thresholds]
                        for reserves in product(*quotas):
                            constraints = tuple(zip(thresholds, reserves))
                            total = sum(c * weights[r] for r, c in enumerate(counts))
                            for budget in range(total + 1):
                                bad = check(weights, counts, budget, constraints)
                                if bad:
                                    raise AssertionError(bad)
                                tested += 1
    exhaustive_count = tested
    rng = Random(314159265)
    for sample in range(12000):
        scale = rng.choice(SCALES)
        length = rng.randrange(1, len(scale) + 1)
        weights = scale[:length]
        counts = [rng.randrange(3) for _ in range(length)]
        if sum(counts) > 10:
            counts = [min(c, 1) for c in counts]
        q = rng.randrange(1, min(4, length) + 1)
        thresholds = sorted(rng.sample(range(length), q))
        constraints = tuple((a, rng.randrange(sum(counts[a:]) + 1)) for a in thresholds)
        total = sum(c * weights[r] for r, c in enumerate(counts))
        budget = rng.randrange(total + 1)
        bad = check(weights, counts, budget, constraints)
        if bad:
            raise AssertionError((sample, bad))
        tested += 1
    # Divisibility is essential even when each adjacent weight doubles:
    # with weights 1,3,8, greedy takes 8 and strands 1; three 3s make 9.
    boundary = check((1, 3, 8), (0, 3, 1), 9, ((0, 0),))
    assert boundary is not None and boundary[0] == "feasibility"
    assert boundary[-1] is None
    assert len(boundary[-2]) == 1 and boundary[-2][0] == [2]
    print(f"PASS: {exhaustive_count} exhaustive and 12000 seeded random cases")
    print("PASS: nondivisibility boundary counterexample (weights 1,3,8; stock 3,3,3,8; budget 9)")
    print("Scales:", "; ".join(map(str, SCALES)))
    print("Random seed: 314159265")


if __name__ == "__main__":
    main()
