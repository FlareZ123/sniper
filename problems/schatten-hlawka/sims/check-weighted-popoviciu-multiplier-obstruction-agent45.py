#!/usr/bin/env python3
"""Exact identities proving the all-polynomial weight-multiplier obstruction.

Standard library only. Variables are (a,b,c,x). The symbolic leading-degree
identities establish the proof for every multiplier, rather than sampling r.
"""
from collections import defaultdict
from fractions import Fraction


def require(condition, message):
    if not condition:
        raise ArithmeticError(message)


ONE = {(0, 0, 0, 0): 1}
A, B, C, X = [{tuple(int(i == j) for i in range(4)): 1} for j in range(4)]


def add(p, q, scale=1):
    out = dict(p)
    for e, v in q.items():
        out[e] = out.get(e, 0) + scale * v
    return {e: v for e, v in out.items() if v}


def mul(p, q):
    out = defaultdict(int)
    for a, v in p.items():
        for b, w in q.items():
            out[tuple(x + y for x, y in zip(a, b))] += v * w
    return {e: v for e, v in out.items() if v}


def power(p, n):
    out = ONE
    for _ in range(n):
        out = mul(out, p)
    return out


def coefficient(p, variable, exponent):
    return {tuple(0 if i == variable else e[i] for i in range(4)): v
            for e, v in p.items() if e[variable] == exponent}


def degree(p, variable):
    return max(e[variable] for e in p) if p else -1


def main():
    s = add(B, C)
    w = add(A, s)
    ab5, ac5, s5 = power(add(A, B), 5), power(add(A, C), 5), power(s, 5)
    w5 = power(w, 5)
    r = mul(mul(ab5, ac5), s5)
    ax = mul(A, X)
    pair_ab = mul(mul(ac5, s5), power(add(ax, B), 6))
    pair_ac = mul(mul(ab5, s5), power(add(ax, C), 6))
    pair_bc = mul(mul(ab5, ac5), power(s, 6))
    q = mul(mul(w5, r), add(mul(A, power(X, 6)), s))
    q = add(q, mul(r, power(add(ax, s), 6)))
    q = add(q, mul(w5, add(add(pair_ab, pair_ac), pair_bc)), -1)
    require(all(sum(e[:3]) == 21 and e[3] <= 6 for e in q), "homogeneity")

    collapsed = mul(r, add(power(add(ax, s), 6), mul(w5, mul(A, power(X, 6)))))
    collapsed = add(collapsed, mul(mul(w5, s5), add(
        mul(ac5, power(add(ax, B), 6)),
        mul(ab5, power(add(ax, C), 6)))), -1)
    require(q == collapsed, "collapsed scalar identity")

    q0 = coefficient(q, 3, 0)
    q1 = coefficient(q, 3, 1)
    require(degree(q0, 0) <= 10, "constant term a-degree")
    require(degree(q1, 0) == 11, "linear term a-degree")
    leading = add({}, mul(s5, add(add(power(s, 5), power(B, 5), -1), power(C, 5), -1)), 6)
    require(coefficient(q1, 0, 11) == leading, "linear leading coefficient")
    require(leading and leading.get((0, 5, 5, 0)) == 1500, "universal coefficient 1500")

    explicit = [q.get((11, 5, 5, j), 0) for j in range(7)]
    require(explicit == [0, 1500, 17250, 30000, -43500, -79500, 74250], "explicit f0")
    x = Fraction(-1, 100)
    value = sum(Fraction(v) * x**j for j, v in enumerate(explicit))
    require(value < 0, "explicit negative scalar coefficient")

    print("PASS: exact degree identities for every nonzero weight-polynomial multiplier")
    print("deg_a q0 <= 10; deg_a q1 = 11; leading term = 6(b+c)^5((b+c)^5-b^5-c^5)")
    print("For every r >= 0: [a^(r+11)b^5c^5] W^r q has f_r(0)=0 and f_r'(0)=1500")
    print("Explicit f_0(-1/100) =", value)
    print("Obstruction to coefficientwise positivity; not a counterexample to the full inequality")


if __name__ == "__main__":
    main()
