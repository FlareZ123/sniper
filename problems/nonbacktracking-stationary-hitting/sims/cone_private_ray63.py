#!/usr/bin/env python3
"""Exact polynomial certificate for the all-private-neighbor C=0 closure.

This verifies the final universal integer inequality, not the analytic
p-adic Green-function lemma. Standard library only, no bounded graph or
profile search. Variables are t=x-1, u=F-1, v=B-F-1, all nonnegative.
"""

from collections import defaultdict
from math import comb
import json


def const(c):
    return {(0, 0, 0): c} if c else {}


def var(i):
    return {tuple(int(i == j) for j in range(3)): 1}


def add(*polys):
    out = defaultdict(int)
    for poly in polys:
        for monomial, coefficient in poly.items():
            out[monomial] += coefficient
    return {m: c for m, c in out.items() if c}


def scale(poly, factor):
    return {m: c * factor for m, c in poly.items() if c * factor}


def mul(*polys):
    out = const(1)
    for poly in polys:
        nxt = defaultdict(int)
        for a, ca in out.items():
            for b, cb in poly.items():
                nxt[tuple(a[i] + b[i] for i in range(3))] += ca * cb
        out = {m: c for m, c in nxt.items() if c}
    return out


def power(poly, exponent):
    out = const(1)
    for _ in range(exponent):
        out = mul(out, poly)
    return out


def certificate():
    t, u, v = map(var, range(3))
    x = add(const(1), t)
    F = add(const(1), u)
    B = add(F, const(1), v)
    # Q = 2 P_lower/x, where P_lower is the lower bound (g0<=2) for
    # DEN * [AB*h-A-B-4*Delta*f] in the manuscript.
    Q = add(
        mul(power(x, 2), B,
            add(mul(power(B, 2), add(B, F)), scale(power(F, 2), -8))),
        scale(mul(x, add(scale(power(F, 2), 4),
                         scale(power(B, 2), -2), scale(mul(F, B), 7))), 2),
        scale(F, 2),
        scale(mul(B, add(B, F)), -1),
    )
    assert len(Q) == 45
    assert min(Q.values()) == 1
    assert Q[(0, 0, 0)] == 24
    assert all(c > 0 for c in Q.values())
    groups = {i: [] for i in range(3)}
    for (it, iu, iv), coefficient in sorted(Q.items()):
        groups[it].append([iu, iv, coefficient])
    assert [len(groups[i]) for i in range(3)] == [15, 15, 15]
    assert [Q[(i, 0, 0)] for i in range(3)] == [24, 36, 8]
    return {
        "certificate": "Agent63 all-private-neighbor exceptional ray",
        "arithmetic": "exact integer polynomial expansion; standard library only",
        "substitution": "x=1+t, F=1+u, B=F+1+v; t,u,v>=0",
        "nonzero_coefficients": len(Q),
        "minimum_coefficient": min(Q.values()),
        "constant_coefficient": Q[(0, 0, 0)],
        "coefficients_by_t_degree": groups,
    }


def kneser_example():
    """One exact graph construction, not a profile scan."""
    X, f = comb(8, 3), comb(5, 3)
    b = X - f
    blocks = 44
    a, Y, g = blocks * b, blocks * X, 348
    u, v0 = X - 1 - f, Y - 1 - g
    d, e, s = u + a + 1, v0 + b + 1, X + Y
    assert (X, f, b, a, Y, g, d, e, s) == (
        56, 10, 46, 2024, 2464, 348, 2070, 2162, 2520)
    assert X * a == Y * b
    assert u * v0 == (a + 1) * (b + 1)
    assert 0 < b < X and 0 < a < Y
    assert 0 < g < Y and g % 2 == 0 and 2 * (g // 2) < Y
    assert d != e and min(d, e) > 2 and max(d, e) < s
    # Four distinct vertices form an induced 4-cycle in KG(8,3).
    S1, S2 = {0, 1, 2}, {0, 1, 3}
    T1, T2 = {4, 5, 6}, {4, 5, 7}
    assert S1 & S2 and T1 & T2
    assert all(not S & T for S in (S1, S2) for T in (T1, T2))
    return {
        "X": X, "f": f, "b": b, "a": a, "Y": Y, "g": g,
        "d": d, "e": e, "s": s, "cross_circulant_blocks": blocks,
        "opposite_circulant_steps": g // 2,
    }


if __name__ == "__main__":
    result = certificate()
    result["kneser_example"] = kneser_example()
    print(json.dumps(result, indent=2, sort_keys=True))
