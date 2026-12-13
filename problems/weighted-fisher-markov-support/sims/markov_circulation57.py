#!/usr/bin/env python3
"""Exact finite regression for row-label circulation factorization.

Enumerates every pair of positive physical and desired label-size compositions
for k<=5 labels and d<=10 slots. All assertions use exact integers/fractions.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations


def compositions(d, k):
    for cuts in combinations(range(1, d), k-1):
        endpoints = (0,) + cuts + (d,)
        yield tuple(b-a for a, b in zip(endpoints, endpoints[1:]))


def certify(p, n):
    k, d = len(p), sum(p)
    assert len(n) == k and sum(n) == d
    physical = [i for i, size in enumerate(p) for _ in range(size)]
    # Distinct exact positive coefficients in each desired label fiber.
    pool = {i: [Fraction(j, size*(size+1)//2) for j in range(1, size+1)]
            for i, size in enumerate(n)}
    lam = [-1]*d
    coeff = [None]*d
    chosen = [physical.index(i) for i in range(k)]
    for i, z in enumerate(chosen):
        label = (i+1) % k
        lam[z] = label
        coeff[z] = pool[label].pop()
    remaining = [(label, a) for label in range(k) for a in pool[label]]
    for z, (label, a) in zip((z for z in range(d) if lam[z] < 0), remaining):
        lam[z], coeff[z] = label, a
    assert Counter(lam) == Counter({i: n[i] for i in range(k)})
    assert all(sum(coeff[z] for z in range(d) if lam[z] == i) == 1 for i in range(k))
    # For each edge z, take the closed walk z followed by the cycle path.
    m = [0]*d
    for z in range(d):
        m[z] += 1
        current = lam[z]
        while current != physical[z]:
            m[chosen[current]] += 1
            current = (current+1) % k
    m = [2*x for x in m]
    assert all(2 <= x <= 2*d for x in m)
    assert all(sum(m[z] for z in range(d) if physical[z] == i) ==
               sum(m[z] for z in range(d) if lam[z] == i) for i in range(k))
    # In the common refinement, permute equal-count label blocks to physical ones.
    before = defaultdict(list)
    physical_slots = defaultdict(list)
    for z in range(d):
        for s in range(m[z]):
            before[lam[z]].append((z, s, coeff[z]/m[z]))
            physical_slots[physical[z]].append((z, s))
    seen_source, seen_target = set(), set()
    for i in range(k):
        assert len(before[i]) == len(physical_slots[i])
        total = Fraction(0)
        for (z, s, a), target in zip(before[i], physical_slots[i]):
            assert (z,s) not in seen_source and target not in seen_target
            seen_source.add((z,s)); seen_target.add(target)
            assert physical[target[0]] == i and lam[z] == i and a > 0
            total += a
        assert total == 1
    assert len(seen_source) == len(seen_target) == sum(m)
    return max(m)


def main():
    cases = max_mult = 0
    for k in range(1,6):
        for d in range(k,11):
            for p in compositions(d,k):
                for n in compositions(d,k):
                    max_mult = max(max_mult, certify(p,n))
                    cases += 1
    print(f"PASS: {cases} pairs of positive label-size compositions; largest multiplicity={max_mult}")

if __name__ == "__main__":
    main()
