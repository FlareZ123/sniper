#!/usr/bin/env python3
"""Exact transfer-DP check of weighted-cover valuation and leading coefficient."""
from collections import defaultdict
from itertools import product


def transfer(L):
    states = {}
    for first in range(4):
        d = {(1 << first, first): 1}
        for _ in range(L[0]):
            nxt = defaultdict(int)
            for (mask, weight), count in d.items():
                for leaf in range(4):
                    if leaf != first:
                        nxt[(mask | (1 << leaf), weight + leaf)] += count
            d = nxt
        for (mask, weight), count in d.items():
            states[(first, mask, weight)] = count
    for leaves in L[1:]:
        nxt_states = defaultdict(int)
        for (last, mask, weight), count in states.items():
            for spine in range(4):
                if spine == last:
                    continue
                d = {(mask | (1 << spine), weight + spine): count}
                for _ in range(leaves):
                    nxt = defaultdict(int)
                    for (m, w), n in d.items():
                        for leaf in range(4):
                            if leaf != spine:
                                nxt[(m | (1 << leaf), w + leaf)] += n
                    d = nxt
                for (m, w), n in d.items():
                    nxt_states[(spine, m, w)] += n
        states = nxt_states
    terms = [(w, n) for (_, mask, w), n in states.items() if mask == 15]
    if not terms:
        return None, 0
    degree = min(w for w, _ in terms)
    return degree, sum(n for w, n in terms if w == degree)


def tau_value(L):
    run = tau = 0
    for leaves in (*L, 1):
        if leaves >= 2:
            run += 1
        else:
            tau += run // 2
            run = 0
    return tau


def predicted(L):
    if len(L) == 1:
        return 6 if L[0] >= 3 else None
    if len(L) <= 3:
        return 6
    return len(L) + max(3, tau_value(L) + 1)


def leading_coefficient(L):
    s = len(L)
    if s == 1:
        leaves = L[0]
        if leaves < 3:
            return None
        return 3 * leaves * (leaves - 1) + (6 if leaves == 3 else 0)
    if s == 2:
        a, b = L
        return 6 * (a + b) + 6 * (
            (b if a == 1 else 1 if a == 2 else 0)
            + (a if b == 1 else 1 if b == 2 else 0)
        )
    B = {i for i, leaves in enumerate(L) if leaves >= 2}
    tau = tau_value(L)
    if tau <= 1:
        total = 0
        for bits in product((0, 1), repeat=s):
            S = {i for i, bit in enumerate(bits) if bit}
            if any(not (bits[i] or bits[i + 1]) for i in range(s - 1)):
                continue
            k = len(S & B)
            independent = lambda A: all(i + 1 not in A for i in A)
            if k == 2:
                if independent(S - B):
                    total += 2
            elif k == 1:
                j = next(iter(S & B))
                for q in S - B:
                    if independent(S - {j, q}):
                        total += 2
                    if independent(S - {j}):
                        total += 2
            elif k == 0 and tau == 0:
                for p in S:
                    for q in S - {p}:
                        for e2 in (0, 1):
                            for e3 in (0, 1):
                                Z = set(S)
                                if e2:
                                    Z.remove(p)
                                if e3:
                                    Z.remove(q)
                                if independent(Z):
                                    total += 1
        return total
    total = 0
    for bits in product((0, 1), repeat=s):
        S = {i for i, bit in enumerate(bits) if bit}
        if any(not (bits[i] or bits[i + 1]) for i in range(s - 1)):
            continue
        if len(S & B) != tau:
            continue
        for p in S & B:
            rest = sorted(S - {p})
            for values in product((0, 2), repeat=len(rest)):
                assignment = dict(zip(rest, values))
                if any(assignment[i] == 2 and L[i] == 1 for i in rest):
                    continue
                if any(assignment[i] == 0 and L[i] >= 3 for i in rest):
                    continue
                if 2 not in values:
                    continue
                if any(i + 1 in assignment and assignment[i] == assignment[i + 1]
                       for i in rest):
                    continue
                total += 1
    return total


def cases():
    yield from ((1,), (2,), (3,), (4,))
    yield from product((1, 2, 3), repeat=2)
    for s in range(3, 7):
        yield from product((1, 2, 3), repeat=s)
    for s in range(7, 10):
        for seed in range(60):
            yield tuple(1 + ((7 * i + 5 * seed + i * seed) % 3)
                        for i in range(s))


def main():
    count = leading_count = 0
    for L in cases():
        degree, coefficient = transfer(L)
        expected = predicted(L)
        assert degree == expected, (L, degree, expected)
        count += 1
        if expected is not None:
            formula = leading_coefficient(L)
            assert coefficient == formula, (L, degree, coefficient, formula)
            leading_count += 1
    print(f"PASS: valuation in {count} cases; leading coefficient in {leading_count} cases")


if __name__ == "__main__":
    main()
