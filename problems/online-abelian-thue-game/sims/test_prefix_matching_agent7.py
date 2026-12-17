#!/usr/bin/env python3
"""Exhaustive small-cube regression for the first-two-vertices matching bound."""
import random
from functools import lru_cache


def matching(vertices, q):
    mate = {}
    def augment(u, seen):
        for k in range(q):
            v = u ^ (1 << k)
            if v not in vertices or v in seen:
                continue
            seen.add(v)
            if v not in mate or augment(mate[v], seen):
                mate[v] = u
                return True
        return False
    return sum(augment(u, set()) for u in sorted(vertices)
               if u.bit_count() % 2 == 0)


def component(u, allowed, q):
    reached = {u}
    todo = [u]
    while todo:
        x = todo.pop()
        for k in range(q):
            y = x ^ (1 << k)
            if y in allowed and y not in reached:
                reached.add(y)
                todo.append(y)
    return reached


def prefix_bound(reached, u, q):
    nxt = [u ^ (1 << k) for k in range(q)
           if (u ^ (1 << k)) in reached]
    return max((2 * matching(reached - {u, v}, q) + 4 for v in nxt),
               default=2)


def per_start_bounds(forbid, legal, q):
    allowed = set(range(1 << q)) - forbid
    answer = []
    for u in legal:
        if u not in allowed:
            continue
        reached = component(u, allowed, q)
        even = sum(v.bit_count() % 2 == 0 for v in reached)
        odd = len(reached) - even
        b = min(2 * even + 2, 2 * odd + 1,
                2 * matching(reached, q) + 2,
                2 * matching(reached - {u}, q) + 3,
                prefix_bound(reached, u, q))
        answer.append((b, u, reached))
    return answer


def grouped_generator_bound(forbid, legal, q):
    allowed = set(range(1 << q)) - forbid
    remaining = {u.bit_length() - 1 for u in legal}
    best = 1
    while remaining:
        j = min(remaining)
        u = 1 << j
        remaining.remove(j)
        if u not in allowed:
            continue
        reached = component(u, allowed, q)
        starts = [u] + [1 << c for c in remaining if (1 << c) in reached]
        even = sum(v.bit_count() % 2 == 0 for v in reached)
        odd = len(reached) - even
        b = min(2 * even + 2, 2 * odd + 1,
                2 * matching(reached, q) + 2,
                max(2 * matching(reached - {s}, q) + 3 for s in starts),
                max(prefix_bound(reached, s, q) for s in starts))
        best = max(best, b)
        remaining -= {c for c in remaining if (1 << c) in reached}
    return best


def exact_longest(start, reached, q):
    @lru_cache(None)
    def go(u, seen):
        best = 1
        for k in range(q):
            v = u ^ (1 << k)
            if v in reached and not (seen >> v) & 1:
                best = max(best, 1 + go(v, seen | (1 << v)))
        return best
    return go(start, 1 << start)


def main():
    rng = random.Random(741)
    cases = 0
    for q in range(2, 5):
        for _ in range(500):
            forbidden = {x for x in range(1 << q) if rng.random() < 0.25}
            forbidden.add(0)
            legal = [1 << j for j in range(q) if rng.random() < 0.85]
            starts = per_start_bounds(forbidden, legal, q)
            per_start = max((x[0] for x in starts), default=1)
            grouped = grouped_generator_bound(forbidden, legal, q)
            assert grouped == per_start, (q, forbidden, legal, grouped, per_start)
            for bound, u, reached in starts:
                actual = exact_longest(u, reached, q) + 1
                assert bound >= actual, (q, forbidden, legal, bound, actual, u)
            cases += 1
    print(f"PASS: {cases} induced-cube cases; grouped generator bound matches per-start verifier, and every bound dominates exact longest paths")


if __name__ == "__main__":
    main()
