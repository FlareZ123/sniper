#!/usr/bin/env python3
"""Exact bounded certificates for Desai 10.1's two threshold families.

The accompanying proof reduces all remaining cases to these finite sets.
No extrapolation, optimization solver or external dependency is used.
"""
from fractions import Fraction


def cval(s, t):
    if t == 1:
        return Fraction(3*(s-1), (s+1)*(2*s+1))
    return Fraction(3, 2*s+3)


def choose2(n):
    return n*(n-1)//2


def balanced(m, n):
    q, r = divmod(n, m)
    return (m-r)*q*q+r*(q+1)**2


def check_witness(s, t, n, x):
    m = cval(s, t)*choose2(n)
    assert len(x) <= s and all(i >= 0 for i in x)
    assert sum(x) == n
    assert sum(choose2(i) for i in x) == m


FINITE = {
    (1, 4): {
        5: (0,1,2,2), 6: (0,2,2,2), 10: (1,3,3,3),
        11: (2,2,3,4), 15: (3,4,4,4), 16: (4,4,4,4),
    },
    (1, 5): {
        11: (0,2,3,3,3), 12: (0,3,3,3,3), 22: (2,4,5,5,6),
        23: (2,5,5,5,6), 33: (5,6,6,8,8), 34: (5,6,7,8,8),
        44: (8,9,9,9,9), 45: (9,9,9,9,9),
    },
    (1, 6): {
        14: (0,1,3,3,3,4), 78: (7,12,13,15,15,16),
        91: (9,13,17,17,17,18), 92: (9,14,16,17,17,19),
        105: (10,19,19,19,19,19), 169: (20,28,29,30,30,32),
        182: (22,30,31,33,33,33), 183: (22,31,31,33,33,33),
        196: (24,33,34,35,35,35), 260: (35,43,44,45,46,47),
        273: (37,46,46,48,48,48), 274: (37,47,47,47,48,48),
        287: (40,46,50,50,50,51), 351: (51,60,60,60,60,60),
        364: (54,60,61,63,63,63), 365: (54,61,61,63,63,63),
        378: (57,62,63,65,65,66), 442: (71,73,74,74,75,75),
        455: (75,76,76,76,76,76), 456: (76,76,76,76,76,76),
    },
    (2, 2): {7: (3,4), 8: (4,4)},
}

SMALL = {
    (2,6,5): (1,2,2), (2,6,6): (2,2,2),
    (2,9,7): (1,2,2,2), (2,9,8): (2,2,2,2),
    (2,6,10): (1,3,3,3), (2,6,11): (2,2,3,4),
    (2,5,13): (1,4,4,4), (2,5,14): (1,1,2,5,5),
    (2,6,15): (3,4,4,4), (2,6,16): (4,4,4,4),
    (2,5,26): (1,3,6,7,9), (2,5,27): (5,6,8,8),
    (2,5,39): (9,10,10,10), (2,5,40): (10,10,10,10),
}


def check():
    count_finite = 0
    for t, smax in [(1, 6), (2, 2)]:
        for s in range(1, smax+1):
            c = cval(s, t)
            assert c < Fraction(1, s)
            limit = (1-c)/(Fraction(1,s)-c)
            actual = {n for n in range(t+1, int(limit)+1)
                      if (c*choose2(n)).denominator == 1}
            expected = FINITE.get((t,s), {})
            assert actual == expected.keys(), (t,s,actual,expected)
            for n,x in expected.items():
                check_witness(s,t,n,x)
            count_finite += len(actual)
    assert count_finite == 36

    outside = set()
    count_small = 0
    for n in range(2, 41):
        smax = (3*n*(n-1)-6)//4
        for t, smin in [(1,7),(2,5)]:
            if n < t+1:
                continue
            for s in range(smin, smax+1):
                M = cval(s,t)*choose2(n)
                if M.denominator != 1:
                    continue
                count_small += 1
                S = n+2*int(M)
                assert balanced(s,n) <= S
                if S >= balanced(4,n):
                    outside.add((t,s,n))
    assert count_small == 207
    assert outside == SMALL.keys(), (outside, SMALL.keys())
    for (t,s,n),x in SMALL.items():
        check_witness(s,t,n,x)
    check_witness(3,2,3,(0,1,2))
    check_witness(4,2,11,(0,3,4,4))
    print("PASS:", count_finite, "finite Cauchy cases;", count_small,
          "small divisibility cases;", len(outside), "outside central interval;",
          "2 small norm/three-square boundary witnesses.")


if __name__ == "__main__":
    check()
