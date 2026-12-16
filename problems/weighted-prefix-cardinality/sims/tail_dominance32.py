#!/usr/bin/env python3
"""Exact histogram diagnostics for dyadic upper-tail packing."""
from itertools import product
from math import comb, isqrt
from random import Random
from fractions import Fraction


def tails(xs):
    out = [0] * (len(xs) + 1)
    for i in range(len(xs)-1, -1, -1):
        out[i] = out[i+1] + (xs[i] << i)
    return out


def greedy(stock, target):
    out = [0] * len(stock)
    for i in range(len(stock)-1, -1, -1):
        out[i] = min(stock[i], target >> i)
        target -= out[i] << i
    assert target == 0
    return out


def check(stock, source):
    t, s = tails(stock), tails(source)
    if any(x < y for x, y in zip(t, s)):
        return False
    out = greedy(stock, s[0])
    assert sum(out) <= sum(source)
    assert tails(out)[0] == s[0]
    assert all(x <= y for x,y in zip(out, stock))
    # Highest surviving coin is exactly the cut in the Lean theorem.
    remaining = [i for i in range(len(out)) if stock[i] > out[i]]
    cut = max(remaining, default=0)
    assert all(x <= 1 for x in out[:cut])
    assert all(x >= y for x,y in zip(tails(out)[cut+1:], s[cut+1:]))
    return True


def main():
    passed = 0
    for d in range(1,6):
        for stock in product(range(1,4), repeat=d):
            for source in product(range(5), repeat=d):
                passed += check(stock, source)
    rng = Random(32)
    random_passed = 0
    for _ in range(20000):
        d = rng.randrange(1,31)
        stock = [rng.randrange(1,200) for _ in range(d)]
        # Random sources and exact downward splits preserve tail dominance.
        source = [rng.randrange(x+1) for x in stock]
        for i in range(d-1,0,-1):
            j = rng.randrange(source[i]+1)
            source[i] -= j
            source[i-1] += 2*j
        random_passed += check(stock,source)
    assert random_passed == 20000
    # Compare exact-type and upper-tail densities for a growing-deviation family.
    rows = []
    for k in (64,128,256,512,1024,2048):
        r = (2*k)//3 + isqrt(isqrt(k**3))//4
        if r >= 5*k//6:
            continue
        h = (5*k)//6
        m = comb(k,r)//k
        dt = Fraction(m,comb(k,r))
        dr = Fraction(m << r, sum(comb(k,i)<<i for i in range(r,h+1)))
        assert 0 < dr <= dt
        rows.append((k, f'{float(dt):.8g}', f'{float(dr):.8g}'))
    print('EXHAUSTIVE_DOMINATED_CASES', passed)
    print('RANDOM_DOWNWARD_SPLIT_CASES', random_passed)
    print('GROWING_DEVIATION_ROWS (k, exact_density, upper_tail_ratio)', rows)


if __name__ == '__main__':
    main()
