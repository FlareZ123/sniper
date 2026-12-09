#!/usr/bin/env python3
"""Independent literal check of the first marked multi-gap identity.
Run: python three_constraint_marked_agent16.py
"""
from collections import defaultdict
from fractions import Fraction as Q
import itertools
import math

D = 9  # Total core length cutoff; after d_q the degree cutoff is D-1.


def add(a, b):
    c = defaultdict(Q, a)
    for k, v in b.items():
        c[k] += v
    return {k: v for k, v in c.items() if v}


def scal(a, s):
    return {k: v*s for k, v in a.items() if v*s}


def mul(a, b):
    c = defaultdict(Q)
    for (r, x, v), a0 in a.items():
        for (s, y, w), b0 in b.items():
            k = (r+s, x+y, v+w)
            if sum(k) <= D:
                c[k] += a0*b0
    return {k: v for k, v in c.items() if v}


def Dop(a):
    # q*d_q + v*d_v + v*d_X on q^r X^a v^s
    c = defaultdict(Q)
    for (r, x, v), a0 in a.items():
        c[(r, x, v)] += (r+v)*a0
        if x:
            c[(r, x-1, v+1)] += x*a0
    return {k: v for k, v in c.items() if v}


def Eop(a):
    return add(Dop(a), scal(a, -1))


def dq(a):
    return {(r-1, x, v): r*c for (r, x, v), c in a.items() if r and c}


def literal():
    K0, K21 = defaultdict(Q), defaultdict(Q)
    count = 0
    for l in range(2, D+1):
        for r in range(1, l//2+1):
            for w in itertools.product(range(r), repeat=l):
                if any(w.count(i) < 2 for i in range(r)):
                    continue
                lo = [w.index(i) for i in range(r)]
                hi = [l-1-w[::-1].index(i) for i in range(r)]
                if any(w[lo[i]+1:hi[i]].count(j) >= 2
                       for i in range(r) for j in range(i+1, r)):
                    continue
                masks = [sum(1 << j for j in range(r) if lo[j] < i <= hi[j])
                         for i in range(1, l)]
                if any(not m for m in masks):
                    continue
                c = sum(any(lo[j] < i < hi[j] for j in range(w[i]))
                        for i in range(l))
                a = sum(w[i] == w[i+1] for i in range(l-1))
                s = l-r-a
                weight = Q((-1)**r, math.factorial(r))
                if c == 0:
                    K0[(r, a, s)] += weight
                if c == 1:
                    count += 1
                    for i, j in itertools.combinations(range(l-1), 2):
                        if masks[i] & masks[j] == 0:
                            e = (w[i] == w[i+1]) + (w[j] == w[j+1])
                            K21[(r, a-e, s+e)] += weight
    return dict(K0), dict(K21), count


def main():
    K0, K21, count = literal()
    run = {(0, m-1, 1): Q(1) for m in range(1, D+1)}
    b0 = add({(0, 0, 0): Q(1)}, run)
    C = mul(b0, K0)
    R = run.copy()
    p = run
    for _ in range(D):
        p = mul(p, C)
        R = add(R, p)
    Lmark = scal(add(Eop(Eop(K0)), Eop(K0)), Q(1, 2))
    rhs = scal(mul(Lmark, Dop(R)), -2)
    lhs = dq(K21)
    rhs = {k: v for k, v in rhs.items() if sum(k) <= D-1}
    diff = add(lhs, scal(rhs, -1))
    assert not diff, diff
    print("PASS:", count, "literal connected c=1 cores;",
          len(lhs), "nonzero derivative monomials through length", D)


if __name__ == "__main__":
    main()
