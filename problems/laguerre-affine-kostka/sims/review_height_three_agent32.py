#!/usr/bin/env python3
"""Independent exact allocation-DP audit of the four height-three exceptions."""
from collections import defaultdict
from fractions import Fraction
from math import comb, prod


def choose(n: int, k: int) -> int:
    return comb(n, k) if n >= 0 and 0 <= k <= n else 0


def allocation_coefficient(degrees, content):
    """Direct subset-allocation DP for a monomial in e_d1 e_d2 e_d3."""
    dp = {(0, 0, 0): 1}
    choices = {
        3: ((1, 1, 1),),
        2: ((1, 1, 0), (1, 0, 1), (0, 1, 1)),
        1: ((1, 0, 0), (0, 1, 0), (0, 0, 1)),
    }
    for multiplicity, count in zip((3, 2, 1), content):
        for _ in range(count):
            nxt = defaultdict(int)
            for state, ways in dp.items():
                for increment in choices[multiplicity]:
                    new_state = tuple(state[i] + increment[i] for i in range(3))
                    if all(new_state[i] <= degrees[i] for i in range(3)):
                        nxt[new_state] += ways
            dp = nxt
    return dp.get(tuple(degrees), 0)


def smallest_factor_formula(degrees, content):
    triples, doubles, singles = content
    _, middle, smallest = sorted(degrees, reverse=True)
    middle -= triples
    smallest -= triples
    if smallest < 0:
        return 0
    return sum(
        choose(doubles, j)
        * choose(singles, smallest - j)
        * choose(singles - smallest + 2 * j, middle - doubles + j)
        for j in range(max(0, smallest - singles), min(doubles, smallest) + 1)
    )


def quadratic_tail(signed, weights, t):
    return sum(Fraction(c) * max(Fraction(y) - t, Fraction(0)) ** 2
               for c, y in zip(signed, weights))


def audit_shape(a):
    triples = (
        (a, 3, 3), (a + 1, 2, 3), (a, 4, 2),
        (a + 1, 4, 1), (a + 2, 2, 2), (a + 2, 3, 1),
    )
    signs = (1, -1, -1, 1, 1, -1)
    weights = tuple(prod(d) for d in triples)
    total_degree = a + 6
    cases = endpoints = interior = 0
    min_m0 = min_m1 = min_endpoint = None

    for u in range(4):
        for v in range((total_degree - 3 * u) // 2 + 1):
            w = total_degree - 3 * u - 2 * v
            content = (u, v, w)
            direct = tuple(allocation_coefficient(d, content) for d in triples)
            formula = tuple(smallest_factor_formula(d, content) for d in triples)
            assert direct == formula, (a, content, direct, formula)

            signed = tuple(s * c for s, c in zip(signs, direct))
            m0, m1 = sum(signed), sum(c * y for c, y in zip(signed, weights))
            assert m0 >= 0 and m1 >= 0, (a, content, m0, m1)

            breaks = sorted({0, *weights})
            for t in breaks:
                value = quadratic_tail(signed, weights, Fraction(t))
                assert value >= 0, (a, content, "endpoint", t, value)
                endpoints += 1
                min_endpoint = value if min_endpoint is None else min(min_endpoint, value)

            for lo, hi in zip(breaks, breaks[1:]):
                active = [(c, y) for c, y in zip(signed, weights) if y >= hi]
                mass = sum(c for c, _ in active)
                first = sum(c * y for c, y in active)
                if mass > 0:
                    vertex = Fraction(first, mass)
                    if lo < vertex < hi:
                        value = quadratic_tail(signed, weights, vertex)
                        assert value >= 0, (a, content, "interior", vertex, value)
                        interior += 1

            cases += 1
            min_m0 = m0 if min_m0 is None else min(min_m0, m0)
            min_m1 = m1 if min_m1 is None else min(min_m1, m1)

    return {"a": a, "contents": cases, "endpoints": endpoints,
            "interior_vertices": interior, "min_M0": min_m0,
            "min_M1": min_m1, "min_H_endpoint": min_endpoint}


def main():
    rows = [audit_shape(a) for a in range(3, 7)]
    assert sum(x["contents"] for x in rows) == 60
    assert sum(x["endpoints"] for x in rows) == 408
    assert sum(x["interior_vertices"] for x in rows) == 0
    print("independent height-three audit: PASS")
    for row in rows:
        print(row)
    print("total contents=60; endpoint checks=408; interior vertices=0")


if __name__ == "__main__":
    main()
