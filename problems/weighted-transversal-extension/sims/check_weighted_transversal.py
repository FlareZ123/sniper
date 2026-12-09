#!/usr/bin/env python3
"""Exact small examples for weighted minimal transversal extension."""
from fractions import Fraction
from itertools import combinations


def mts(edges, n):
    return [t for t in range(1 << n) if all(t & e for e in edges)
            and all(any(t & e == 1 << u for e in edges)
                    for u in range(n) if t >> u & 1)]


def weight(t, s):
    return Fraction(1, s ** t.bit_count())


def W(edges, n, s):
    return sum(weight(t, s) for t in mts(edges, n))


def eligible(t, v, edges, n):
    return not (t >> v & 1) and all(
        any((t & e) == 1 << u and not (e >> v & 1) for e in edges)
        for u in range(n) if t >> u & 1)


def check_extension(edges, n, s, D):
    old = mts(edges, n)
    a = sum(weight(t, s) for t in old if not t & D)
    b = sum(weight(t, s) for t in old if (t & D).bit_count() == 1)
    g = sum(weight(t, s) * sum(eligible(t, v, edges, n)
                              for v in range(n) if D >> v & 1)
            for t in old if not t & D)
    d = D.bit_count()
    w = W(edges, n, s)
    wp = W(edges + [D], n, s)
    assert wp == w - a + g / s
    assert d * a - g <= (s - 1) * b
    assert wp * (s + d - 1) >= d * w
    return w, wp


# Path P4: endpoints are 2 and 3.
E = [9, 3, 6]
s = 2
n = 4
D = 12
w, wp = check_extension(E, n, s, D)
assert (w, wp) == (Fraction(3, 4), Fraction(1, 2))
assert W(E + [4], n, s) == Fraction(3, 8)
assert wp < Fraction(3, 8) + (w - Fraction(3, 8)) / 2
print('P4 extension ratio:', wp / w)

# Differential-inequality counterexample (not a counterexample to the conjecture).
E = [26, 44, 49, 73, 84, 98, 133, 134, 138, 140, 161, 164]
n = 8
s = 3
D = 7
w, wp = check_extension(E, n, s, D)
F = G = 0
for t in mts(E, n):
    j = (t & D).bit_count()
    e = sum(eligible(t, v, E, n) for v in range(n) if D >> v & 1)
    wt = weight(t, s)
    if j == 0:
        F += wt * (1 - Fraction(e, s))
        G += wt * Fraction(e, s)
    elif j == 1:
        G += wt * (1 - Fraction(e, s))
assert F == w - wp and 0 < G < F
assert (w, wp, F, G) == (Fraction(53, 243), Fraction(41, 243), Fraction(4, 81), Fraction(10, 243))
print('Differential example: W, Wprime, F(1), -Fprime(1), derivative ratio:', w, wp, F, G, G/F)

# Exhaust all graphs on 5 labeled vertices and every set of 1 or 2 marks.
n = 5
s = 2
possible = [sum(1 << i for i in v) for v in combinations(range(n), 2)]
checks = 0
for mask in range(1 << len(possible)):
    E = [e for i, e in enumerate(possible) if mask >> i & 1]
    for D in range(1, 1 << n):
        if D.bit_count() <= s:
            check_extension(E, n, s, D)
            checks += 1
print('Exhaustive labeled graph/mark checks:', checks, 'PASS')
