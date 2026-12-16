#!/usr/bin/env python3
"""Exact diagnostics for the separated-double expansion and half-grid theorem."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, prod


def parts(gaps):
    out = []
    for i, g in enumerate(gaps):
        if i:
            out.append(2)
        out.extend([1] * g)
    return out


def lengths(gaps, selected):
    # Split the literal unit positions at the selected double blocks.
    starts = []
    x = gaps[0]
    for g in gaps[1:]:
        starts.append(x)
        x += 2 + g
    prev = 0
    out = []
    for i in selected:
        out.append(starts[i] - prev)
        prev = starts[i] + 2
    out.append(x - prev)
    return tuple(out)


def expansion(gaps, u):
    k = len(gaps) - 1
    a, b = u.numerator, u.denominator

    @lru_cache(None)
    def F(g):
        return Q(prod((g + 1) * a - i * b for i in range(g)),
                 (g + 1) * b**g * factorial(g))

    @lru_cache(None)
    def C(g):
        return Q(a * (a-b) * prod((g + 1) * a - i * b for i in range(1, g+1)),
                 (g + 2) * b**(g+2) * factorial(g))

    base = F(sum(gaps) + 2*k)
    correction = Q(0)
    for j in range(1, k+1):
        for J in combinations(range(k), j):
            gs = lengths(gaps, J)
            correction += F(gs[0]) * prod(C(g) for g in gs[1:])
    return base, base + correction


def literal_count(gaps, t):
    # Forward slack DP, independent of the coarsening identity.
    f = [1]
    for r in parts(gaps):
        h = [0] * (len(f) + r*t)
        for s, w in enumerate(f):
            for d in range(s+r*t+1):
                h[d] += w * comb(s+r*t-d+r-1, r-1)
        f = h
    return sum(f)


def all_gaps(n, pre=()):
    # All words of 1 and 2, encoded as runs between doubles.
    yield pre + (n,)
    for g in range(n-1):
        yield from all_gaps(n-g-2, pre+(g,))


def run():
    counts = signs = 0
    for n in range(1, 13):
        for gs in all_gaps(n):
            for t in range(4):
                assert expansion(gs, Q(t+1))[1] == literal_count(gs, t), (gs, t)
                counts += 1
    # Rational guards for the infinite-parameter estimate.
    assert Q(9,25)**2 > Q(1,8) and Q(1,5)**2 > Q(1,27)
    assert 2 + Q(9,25) + Q(1,5) + Q(1,8) < Q(27,10)
    assert Q(17,6)**2 > 8
    assert 7 * Q(732,731) * Q(31,30)**2 < Q(15,2)
    assert 30**3 > 164**2
    assert Q(15,2) * Q(459,4100-459) < Q(19,20)
    cases = [(29,)*j for j in range(2,7)] + [(29,57,31,89),(80,29,70)]
    worst = Q(0)
    for gs in cases:
        n = sum(gs) + 2*(len(gs)-1)
        for j in range(n):
            u = Q(2*j+1, 2*(n+1))
            F, E = expansion(gs, u)
            assert F != 0 and E*F > 0, (gs,u)
            ratio = abs((E-F)/F)
            assert ratio < Q(19,20), (gs,u)
            worst = max(worst, ratio)
            signs += 1
    print(f"PASS {counts} literal integer counts, {signs} exact half-grid signs; "
          f"largest tested relative correction {float(worst):.8f}")


if __name__ == '__main__':
    run()
