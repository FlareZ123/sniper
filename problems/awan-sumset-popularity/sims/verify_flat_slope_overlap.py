#!/usr/bin/env python3
"""Exhaustively check the positive-slack adjacent-orthant estimate."""
from itertools import combinations
from math import comb, gcd
from fractions import Fraction


def positive_compositions(total, parts):
    if parts == 1:
        if total >= 1:
            yield (total,)
        return
    for first in range(1, total - parts + 2):
        for rest in positive_compositions(total - first, parts - 1):
            yield (first,) + rest


def weak_compositions(total, parts=5):
    if parts == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for rest in weak_compositions(total - first, parts - 1):
            yield (first,) + rest


def gcd_all(values):
    out = 0
    for value in values:
        out = gcd(out, abs(value))
    return out


def check_height(h):
    degree_h = list(weak_compositions(h))
    checked = 0
    for size in range(2, 5):
        for support_tuple in combinations(range(5), size):
            support = set(support_tuple)
            complement = [i for i in range(5) if i not in support]
            for positive_size in range(1, size):
                for positive_tuple in combinations(sorted(support), positive_size):
                    positive = set(positive_tuple)
                    negative = sorted(support - positive)
                    positive = sorted(positive)
                    for s in range(1, h // 2 + 1):
                        for up in positive_compositions(s, len(positive)):
                            for un in positive_compositions(s, len(negative)):
                                u = [0] * 5
                                for i, x in zip(positive, up):
                                    u[i] = x
                                for i, x in zip(negative, un):
                                    u[i] = -x
                                if gcd_all(u) != 1:
                                    continue
                                for t in range(h // 2 + 1, h + 1):
                                    slack = h - t
                                    for vp in positive_compositions(t, size):
                                        for vn in positive_compositions(t, 5 - size):
                                            v = [0] * 5
                                            for i, x in zip(sorted(support), vp):
                                                v[i] = x
                                            for i, x in zip(complement, vn):
                                                v[i] = -x
                                            active = []
                                            for m in range(-2 * h, 2 * h + 1):
                                                q = [v[i] + m * u[i] for i in range(5)]
                                                if all(q[i] >= 0 for i in support):
                                                    active.append((
                                                        m,
                                                        tuple(q[i] if i in support else 0
                                                              for i in range(5))
                                                    ))
                                            ms = [m for m, _ in active]
                                            assert ms == list(range(ms[0], ms[-1] + 1))
                                            assert len(ms) <= t // s + 1
                                            orthants = [
                                                {x for x in degree_h
                                                 if all(x[i] >= c[i] for i in range(5))}
                                                for _, c in active
                                            ]
                                            union = set().union(*orthants)
                                            b5 = comb(slack + 4, 4)
                                            b4 = comb(slack + 3, 3)
                                            bound = Fraction(b5) + min(
                                                Fraction(t, s) * b5, t * b4
                                            )
                                            assert len(union) <= bound, (
                                                h, s, t, u, v, len(union), bound
                                            )
                                            for i in range(len(orthants) - 1):
                                                assert len(orthants[i + 1] - orthants[i]) <= s * b4, (
                                                    h, s, t, u, v, ms[i],
                                                    len(orthants[i + 1] - orthants[i]),
                                                    s * b4
                                                )
                                            checked += 1
    return checked


if __name__ == "__main__":
    for height in range(3, 7):
        print(f"h={height}: checked {check_height(height)} positive-slack cases")
