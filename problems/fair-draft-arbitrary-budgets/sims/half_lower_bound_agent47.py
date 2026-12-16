#!/usr/bin/env python3
"""Exact diagnostics for half-lower-bound-agent47.md; no proof by sampling.

Uses Python's integer/Fraction arithmetic only. The first test compares an
independent forward defect computation with the new reverse inequality, with
unbalanced words and nonzero terminal envelope initializations included.
"""

from fractions import Fraction as F
from itertools import product

A, B, C = 0, 1, 2
ARCS = ((B, A), (A, B), (B, C), (C, B))


def retained_prefix_defects(word, initial):
    """Four prefix defects with actual future maxima initialized by `initial`."""
    out = []
    for (observer, target), tail_max in zip(ARCS, initial):
        walk = []
        h = 0
        for owner in word:
            h += (owner == target) - (owner == observer)
            walk.append(h)
        suffix = h + tail_max
        total = 0
        for owner, value in zip(reversed(word), reversed(walk)):
            suffix = max(suffix, value)
            total += value if owner in (observer, target) else suffix
        out.append(total)
    return out


def reverse_certificate(word, initial):
    a = b = c = 0
    u, v, r, s = initial
    w = 0
    for owner in reversed(word):
        x, y = b - a, b - c
        if owner == A:
            w += x + 2 * (r + s)
            a += 1
        elif owner == B:
            w += x
            b += 1
        else:
            w += u + 2 * (u + v)
            c += 1
        x, y = b - a, b - c
        u, v, r, s = max(u, x), max(v, -x), max(r, y), max(s, -y)
    x, y = b - a, b - c
    rhs2 = 5 * a + b + 6 * c - x * x - 4 * v * y
    assert 2 * w >= rhs2, (word, initial, w, rhs2)
    p, q, z, t = retained_prefix_defects(word, initial)
    x0 = a - b
    assert w == p - len(word) * x0 + 2 * (p + q + z + t)
    return w, rhs2


def tail_defects(word, budget):
    counts = [word.count(i) for i in range(3)]
    out = []
    positive = 0
    for observer, target in ARCS:
        retained = max(0, counts[target] - budget)
        seen = 0
        value = 0
        walk = []
        for owner in word:
            if owner == observer:
                value -= 1
            elif owner == target:
                seen += 1
                value += seen <= retained
            walk.append(value)
        positive = max(positive, *walk)
        suffix = walk[-1]
        total = 0
        for owner, value in zip(reversed(word), reversed(walk)):
            suffix = max(suffix, value)
            total += value if owner in (observer, target) else suffix
        out.append(total)
    return out, positive


def multiset_words(counts, word=()):
    if not any(counts):
        yield word
        return
    for owner, count in enumerate(counts):
        if count:
            nxt = list(counts)
            nxt[owner] -= 1
            yield from multiset_words(nxt, word + (owner,))


def main():
    prefix_cases = 0
    initials = ((0, 0, 0, 0), (1, 0, 0, 1), (0, 2, 1, 0),
                (2, 3, 1, 2), (3, 1, 4, 2))
    for length in range(1, 10):
        for before in product(range(3), repeat=length - 1):
            word = before + (B,)
            for initial in initials:
                reverse_certificate(word, initial)
                prefix_cases += 1

    tail_cases = 0
    for h in (1, 2):
        for u in range(h + 1):
            for v in range(u + h + 1):
                rb = h + u
                length = 3 * h + u + v
                for word in multiset_words((h, rb, h + v)):
                    defects, k = tail_defects(word, h)
                    score_b = sum(length - t for t, owner in enumerate(word)
                                  if owner == B)
                    assert -defects[0] == score_b
                    bound2 = (2 * rb * (length + 1) - rb * (rb + 1)
                              - 2 * u * (u + 1) - 4 * u * h
                              + 4 * k * rb)
                    assert 2 * score_b <= bound2
                    tail_cases += 1

    family_cases = 0
    for h in range(1, 36):
        for u in range(h + 1):
            for v in range(u, u + h + 1):
                d = v - u
                word = ((A, B, C) * u + (B,) * h
                        + (C,) * (h + d) + (A,) * (h - u))
                defects, k = tail_defects(word, h)
                assert k <= 1
                length = len(word)
                ca2 = (2 * u * (length + 2) - 3 * u * (u + 1)
                       + 2 * h * (length - 3 * u + 1) - h * (h + 1))
                la2 = 2 * u + (h - u) * (h - u + 1)
                cc2 = (2 * u + 3 * h * h + h - d * d - d
                       + 2 * (h - u) * (h - d))
                lc2 = ((h + d) * (h + d + 1)
                       + 2 * (h - u) * (h + d) - 4 * u)
                assert [-2 * value for value in defects] == [ca2, la2, cc2, lc2]
                family_cases += 1

    rational_cases = 0
    for ia in range(65):
        a = F(ia, 64)
        for ib in range(65):
            b = F(ib, 64)
            mixed = F(33, 2) + 5*a + 3*b - 3*a*b - b*b/2
            assert F(43, 2) - mixed == (1-a)*(5-3*b) + b*b/2
            assert mixed <= F(43, 2)
            leaf_weight = 18 + 5*(a+b) + (a-b)**2/2
            center_weight = 19 + 4*(a+b) - (a*a+b*b)/2 - 4*a*b
            assert leaf_weight <= 28 and center_weight <= F(45, 2)
            rational_cases += 1
    for ix in range(65):
        x = F(ix, 128)
        gap = -F(5, 2) + 5*x - x*x/2
        assert gap + F(1, 8) == -(F(1, 2)-x)*(F(19, 2)-x)/2
        assert gap <= -F(1, 8)
        for id_ in range(65):
            d = F(id_, 64)
            ca = F(5, 2) + 2*x + d + x*d + x*x/2
            cc = F(5, 2) - x - d + x*d - d*d/2
            assert ca - cc == 3*x + 2*d + (x*x+d*d)/2
            assert ca >= cc
            assert ca <= F(41, 8) and cc <= F(5, 2)
            assert 9 + 2*x - x*x/2 < 10
            rational_cases += 1
    print({"status": "PASS", "reverse_prefix_cases": prefix_cases,
           "earliest_center_score_cases": tail_cases,
           "interleaved_tail_formula_cases": family_cases,
           "rational_polynomial_cases": rational_cases})


if __name__ == "__main__":
    main()
