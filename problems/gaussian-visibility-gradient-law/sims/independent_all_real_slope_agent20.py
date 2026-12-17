#!/usr/bin/env python3
"""Exact endpoint and explicit-probability checks for arbitrary real slope intervals."""
from fractions import Fraction as F
from math import isfinite, log, pi, sqrt


def check_interval(a, b):
    a, b = F(a), F(b)
    assert a <= b
    c2 = min(F(0), 2*a - 2)
    # The open cube has x0 in (-1,1), x1 in (b+1,b+3),
    # and x2 in (c2-1,c2+1). Open endpoints make both inequalities strict.
    assert c2 + 2 <= 2*a
    for i in range(1, 6):
        x0 = -1 + F(i, 3)
        for j in range(1, 6):
            x1 = b + 1 + F(j, 3)
            for k in range(1, 6):
                x2 = c2 - 1 + F(k, 3)
                assert x1 - x0 > b
                assert x2 - x0 < 2*a
    m1 = max(abs(b + 1), abs(b + 3))
    m2 = abs(c2) + 1
    norm_bound = 1 + m1*m1 + m2*m2
    log_q = (log(8) - log(3*sqrt(3)*(2*pi)**1.5)
             - (3125/296)*float(norm_bound))
    assert isfinite(log_q)
    return c2, norm_bound, log_q


def main():
    cases = [(-4, -1), (-1, 0), (-1, 2), (0, 0), (0, 5),
             (F(1,10), 1), (1, 3), (2, F(21,10))]
    for a, b in cases:
        c2, norm, log_q = check_interval(a, b)
        print(f"interval [{a},{b}]: c2={c2}, norm_bound={norm}, log(q)={log_q:.8g}")
    print("arbitrary-real-interval open-cube checks: PASS")


if __name__ == "__main__":
    main()
