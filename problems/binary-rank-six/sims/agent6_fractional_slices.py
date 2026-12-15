#!/usr/bin/env python3
"""Exact regression for Agent 6's all-slice fractional rank theorem.

No optimizer or floating-point arithmetic is used. Large cases test all
rectangle types; small cases independently enumerate feasible dual vertices.
The analytic proof, not this bounded regression, proves the infinite theorem.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb


def types(d, k):
    q = d - k
    p, z = comb(d - 1, k - 1), comb(d - 1, k)
    return [
        (F(a * comb(d-a-b, k-a), p), F(b * comb(d-a-b, k-a), z), a, b)
        for a in range(k + 1) for b in range(q + 1) if a + b
    ]


def closed_form(d, k):
    q = d - k
    b = (q + k) // (k + 1)
    y = F(comb(d-1, k), b * comb(d-b, k))
    x = min(F(1), (d-1-k*y)/q)
    return x, y, b


def independent_lp(rows):
    # Direct vertex enumeration of the nonnegative 2D feasible polygon.
    # (A,B,C) denotes A*x+B*y<=C. The axes are included explicitly.
    lines = [(a, b, F(1)) for a, b, _, _ in rows]
    lines += [(F(-1), F(0), F(0)), (F(0), F(-1), F(0))]
    best = F(0)
    for (a,b,c),(e,f,g) in combinations(lines,2):
        det = a*f-b*e
        if not det:
            continue
        x,y = (c*f-b*g)/det,(a*g-c*e)/det
        if x+y <= best or x < 0 or y < 0:
            continue
        if all(A*x+B*y <= C for A,B,C in lines):
            best = x+y
    return best


def main():
    profiles = 0
    lp_cases = 0
    for d in range(4,81):
        for k in range(2,d//2+1):
            q = d-k
            x,y,b = closed_form(d,k)
            rows = types(d,k)
            assert 0 < x <= 1 and 0 < y <= 1
            assert y == min(1/B for A,B,_,_ in rows if A == 0)
            for A,B,a,c in rows:
                assert A*x+B*y <= 1, (d,k,a,c,x,y)
                profiles += 1
            # A pure-negative orbit covers each negative entry C(q-1,b-1)
            # times; mixed pairs cover each positive q times and negative k.
            orbit = comb(d,b)
            per_entry = comb(q-1,b-1)
            assert F(orbit,per_entry) == d*y
            if x == 1:
                assert d + F(orbit,per_entry) == d*(x+y)
            else:
                mixed_coeff = F(1,q)
                pure_coeff = (1-k*mixed_coeff)/per_entry
                assert q*mixed_coeff == 1
                assert k*mixed_coeff + per_entry*pure_coeff == 1
                assert pure_coeff >= 0
                assert d*(d-1)*mixed_coeff+orbit*pure_coeff == d*(x+y)
            if d <= 16:
                assert independent_lp(rows) == x+y, (d,k)
                lp_cases += 1
            if k == d//2:
                assert d*(x+y) == d*(2-F(1,q))
    # Independently reproduce A75's four central-slice exceptional tables.
    expected = {7:(F(1),F(11,15)),9:(F(13,14),F(3,4)),
                11:(F(8,9),F(34,45)),13:(F(19,22),F(25,33))}
    for d,(total,positive) in expected.items():
        rows = [(A+B,a,b) for A,B,a,b in types(d,d//2) if a+b >= 3]
        assert max(w for w,_,_ in rows) == total
        assert max(w for w,a,_ in rows if a >= 2) == positive
        if d == 7:
            assert [(a,b) for w,a,b in rows if w == 1] == [(1,2)]
    print(f"PASS: {profiles} exact rectangle types, {lp_cases} independent LP vertex cases, 4 balanced exceptional tables")


if __name__ == "__main__":
    main()
