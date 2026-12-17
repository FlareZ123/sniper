#!/usr/bin/env python3
"""Finite diagnostics for the two-primitive-ray boundary theorem; not its proof."""
from itertools import product
from math import gcd
from random import Random


def weight(d):
    assert sum(d) == 0
    return sum(max(x, 0) for x in d)


def minors_gcd(d, e):
    m = 0
    for i in range(5):
        for j in range(i + 1, 5):
            m = gcd(m, d[i] * e[j] - d[j] * e[i])
    return m


def overlap(d, e):
    return sum(min(abs(x), abs(y)) for x, y in zip(d, e))


def joins(d, e):
    return tuple(weight(tuple(x + sign * y for x, y in zip(d, e))) for sign in (1, -1))


def all_rows(s):
    for head in product(range(-s, s + 1), repeat=4):
        d = head + (-sum(head),)
        if abs(d[-1]) <= s and weight(d) == s and next(x for x in d if x) > 0:
            yield d


def finite_boundary():
    rows = {s: list(all_rows(s)) for s in range(2, 5)}
    tested = sat = 0
    for s, t in product(rows, repeat=2):
        h = s + t - 1
        for d in rows[s]:
            for e in rows[t]:
                j = overlap(d, e)
                w1, w2 = joins(d, e)
                assert w1 + w2 == 2 * (s + t) - j
                tested += 1
                if min(w1, w2) > h:
                    assert j == 0
                    assert minors_gcd(d, e) != 1
                if min(w1, w2) > s + t - 2 and minors_gcd(d, e) == 1:
                    sat += 1
    assert sat > 0
    return tested, sat


def robust(s, t, u, r, x):
    X = sum(x)
    d = (s, -s + X, -x[0], -x[1], -x[2])
    e = (r, -r, t - r, -u, -t + r + u)
    return d, e


def full(s, t, u, x, y):
    X = sum(x)
    d = (s, -s + X, -x[0], -x[1], -x[2])
    e = (-y[0], -y[1], t, -u, -t + sum(y) + u)
    return d, e


def constructions():
    fixed = sampled = robust_sat = full_sat = 0
    for s in range(6, 32):
        for t in range(s, 32):
            for u in range(t // 3, t // 2 + 1):
                d, e = robust(s, t, u, 1, (1, 0, 0))
                assert (weight(d), weight(e)) == (s, t)
                assert joins(d, e) == (s + t - 1, s + t - 2)
                assert minors_gcd(d, e) == 1
                fixed += 1
    rng = Random(1256557)
    for _ in range(10000):
        s, t = rng.randrange(1000, 20000), rng.randrange(1000, 20000)
        g = rng.randrange(200, min(s, t) + 1)
        h = s + t - g
        u = rng.randrange(t // 3, t // 2 + 1)
        x = tuple(rng.randint(g // 100, g // 50) for _ in range(3))
        r = rng.randint(g // 100, g // 50)
        y = tuple(rng.randint(g // 100, g // 50) for _ in range(2))
        for d, e in (robust(s, t, u, r, x), full(s, t, u, x, y)):
            assert (weight(d), weight(e)) == (s, t)
            assert overlap(d, e) < g
            assert min(joins(d, e)) > h
            assert d[0] * e[2] - d[2] * e[0] > s * t // 2
        robust_sat += minors_gcd(*robust(s, t, u, r, x)) == 1
        full_sat += minors_gcd(*full(s, t, u, x, y)) == 1
        sampled += 1
    assert robust_sat and full_sat
    return fixed, sampled, robust_sat, full_sat


def pos(x):
    return sum(max(a, 0) for a in x)


def neg(x):
    return pos(tuple(-a for a in x))


def crt_prescription():
    # Normalized pattern: d owns (+,-), e owns (+,-,-).
    # Congruence model need not have the literal signs over F_p.
    checked = 0
    for c in product(range(-3, 4), repeat=3):
        C = sum(c)
        if not C:
            continue
        for b in product(range(-3, 4), repeat=2):
            B = sum(b)
            if not B:
                continue
            for p in (11, 13, 17):
                lam = -C * pow(B, -1, p) % p
                s = (pos(c) + lam * b[0]) % p
                t = (pos(b) + c[0] * pow(lam, -1, p)) % p
                u = -c[1] * pow(lam, -1, p) % p
                d = (s - pos(c), -s + neg(c), *c)
                e = (*b, t - pos(b), -u, -t + neg(b) + u)
                assert sum(d) == sum(e) == 0
                assert all((a - lam * z) % p == 0 for a, z in zip(d, e))
                assert minors_gcd(d, e) % p == 0
                checked += 1
    return checked


if __name__ == '__main__':
    print('finite overlap and boundary', *finite_boundary())
    print('robust/flexible construction', *constructions())
    print('CRT prescriptions', crt_prescription())
