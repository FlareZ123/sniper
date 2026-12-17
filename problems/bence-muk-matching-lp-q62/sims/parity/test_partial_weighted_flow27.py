#!/usr/bin/env python3
"""Exact DP check for the priced partial-flow residual Hall separator.

The test compares the polymatroid greedy rule against exhaustive feasible
bipartite flows, then checks the unnormalised residual inequality.
"""
import random


def rank(adj, nb, q, p):
    states = {(0,) * nb}
    for neighbors in adj:
        allocations = []

        def rec(k, remaining, loads):
            if k == len(neighbors):
                allocations.append(tuple(loads))
                return
            j = neighbors[k]
            for amount in range(min(p, remaining) + 1):
                loads[j] = amount
                rec(k + 1, remaining - amount, loads)
            loads[j] = 0

        rec(0, q, [0] * nb)
        nxt = set()
        for old in states:
            for allocation in allocations:
                new = tuple(old[j] + allocation[j] for j in range(nb))
                if all(value <= p for value in new):
                    nxt.add(new)
        states = nxt
    return max((sum(loads) for loads in states), default=0)


def exact_partial(adj, caps, nb, q, p, ds):
    states = {(0,) * nb: (0, ())}
    for i, neighbors in enumerate(adj):
        allocations = []

        def rec(k, remaining, loads):
            if k == len(neighbors):
                allocations.append(tuple(loads))
                return
            j = neighbors[k]
            for amount in range(min(p, remaining) + 1):
                loads[j] = amount
                rec(k + 1, remaining - amount, loads)
            loads[j] = 0

        rec(0, q, [0] * nb)
        nxt = {}
        for old, (score, used) in states.items():
            for allocation in allocations:
                new = tuple(old[j] + allocation[j] for j in range(nb))
                if any(value > p for value in new):
                    continue
                load = sum(allocation)
                candidate = (score + load * (caps[i] - ds), used + (load,))
                if new not in nxt or candidate[0] > nxt[new][0]:
                    nxt[new] = candidate
        states = nxt
    return max(states.values(), key=lambda item: item[0])


def greedy_partial(adj, caps, nb, q, p, ds):
    weights = [cap - ds for cap in caps]
    order = sorted(range(len(adj)), key=lambda i: (-weights[i], i))
    prefix = []
    previous_rank = 0
    used = [0] * len(adj)
    for i in order:
        if weights[i] <= 0:
            break
        prefix.append(adj[i])
        current_rank = rank(prefix, nb, q, p)
        used[i] = current_rank - previous_rank
        previous_rank = current_rank
    score = sum(used[i] * weights[i] for i in range(len(adj)))
    return score, tuple(used)


def main():
    rng = random.Random(27095)
    cases = 1200
    positive_flow = 0
    for case in range(cases):
        na = rng.randint(1, 4)
        nb = rng.randint(1, 4)
        q = rng.randint(1, 2)
        p = rng.randint(1, 2)
        adj = [[j for j in range(nb) if rng.randrange(2)] for _ in range(na)]
        caps = [rng.randrange(8) for _ in range(na)]
        ds = rng.randrange(8)
        target_deficits = [rng.randrange(8) for _ in range(nb)]

        exact_score, _ = exact_partial(adj, caps, nb, q, p, ds)
        greedy_score, used = greedy_partial(adj, caps, nb, q, p, ds)
        assert exact_score == greedy_score, (
            case, adj, caps, ds, exact_score, greedy_score, used
        )

        flow_value = sum(used)
        y = []
        for i in range(na):
            if not adj[i]:
                y.append(0)
            else:
                cap = min(caps[i], ds + min(target_deficits[j] for j in adj[i]))
                y.append(rng.randint(0, cap))

        lhs = q * sum(y)
        rhs = (
            flow_value * ds
            + p * sum(target_deficits)
            + sum((q - used[i]) * caps[i] for i in range(na))
        )
        assert lhs <= rhs, (case, adj, caps, ds, target_deficits, y, used, lhs, rhs)
        positive_flow += flow_value > 0

    print(
        f"EXACT PARTIAL-FLOW SEPARATION CHECKS {cases}; "
        f"POSITIVE-FLOW {positive_flow}; SEED 27095"
    )


if __name__ == "__main__":
    main()
