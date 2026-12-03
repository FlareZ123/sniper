#!/usr/bin/env python3
"""Finite diagnostics for the dissociated sparse-pattern strengthening.
All tests are integer or rational; the theorem itself is analytic.
"""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import comb, factorial
from random import Random


def dissociated(a):
    seen = {0}
    for w in a:
        new = {x + w for x in seen}
        if seen & new:
            return False
        seen |= new
    return True


def floor_log2(q):
    assert q >= 1
    return (q.numerator // q.denominator).bit_length() - 1


def check(a, modulus):
    assert dissociated(a)
    d = len(a)
    X = max(Fraction(1), Fraction(sum(a), modulus))
    R = 2 * floor_log2(2*X+1) + 1
    buckets = defaultdict(list)
    for v in product((-1, 0, 1), repeat=d):
        mask = sum((x != 0) << j for j, x in enumerate(v))
        value = sum(x*y for x,y in zip(a,v))
        buckets[value % modulus].append((mask, value))
    checked = 0
    max_match = 0
    for records in buckets.values():
        for s in range(1,d+1):
            eligible = [(mask,value) for mask,value in records if mask.bit_count() <= s]
            assert len(eligible) <= (3*R)**s * factorial(s)
            # Exact matching number, using each nonempty support at most once.
            dp = {0:0}
            supports = sorted({mask for mask,value in eligible if mask})
            for mask in supports:
                for used,r in list(dp.items()):
                    if used & mask == 0:
                        nxt = used | mask
                        dp[nxt] = max(dp.get(nxt,0),r+1)
            r = max(dp.values())
            assert comb(r,r//2) <= 2*X+1
            assert r <= R
            max_match = max(max_match,r)
            checked += 1
    return checked, max_match


def main():
    rng = Random(471247)
    cases = 0
    checked = 0
    max_match = 0
    for d in range(2,10):
        for i in range(12):
            a = tuple(2**j + (i*3)*4**j for j in range(d))
            for modulus in (2,3,7,17,31):
                c,r = check(a,modulus)
                checked += c
                max_match = max(max_match,r)
                cases += 1
    for _ in range(500):
        d = rng.randrange(2,10)
        a = tuple(sorted(rng.sample(range(1,1000),d)))
        if not dissociated(a):
            continue
        c,r = check(a,rng.randrange(1,80))
        checked += c
        max_match = max(max_match,r)
        cases += 1
    print(f'PASS dissociated-cases={cases} residue-support-tests={checked} max-disjoint-matching={max_match}')


if __name__ == '__main__':
    main()
