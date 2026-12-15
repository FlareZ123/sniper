#!/usr/bin/env python3
"""Exhaustive small-instance regression for ceil_gain in ceil_surplus79.lean."""

def ceil_div(n: int, c: int) -> int:
    assert n >= 0 and c > 0
    return (n + c - 1) // c

def check_general_bound() -> int:
    checked = 0
    for c in range(1, 31):
        for a in range(c + 1):
            for d in range(0, 25):
                for n in range(0, 301):
                    remainder = max(0, n - a * d)
                    lhs = ceil_div(n, c)
                    rhs = d + ceil_div(remainder, c)
                    if lhs > rhs:
                        raise AssertionError((a, c, n, d, lhs, rhs))
                    checked += 1
    return checked

def check_regular_specialization() -> int:
    checked = 0
    for degree in range(1, 20):
        a = degree + 1
        c = degree * degree + 1
        assert a <= c
        for order in range(1, 100):
            for surplus in range(1, 40):
                for old_surplus in range(0, 80):
                    n = order * surplus
                    rhs = old_surplus + ceil_div(max(0, n - a * old_surplus), c)
                    if ceil_div(n, c) > rhs:
                        raise AssertionError((degree, order, surplus, old_surplus))
                    checked += 1
    return checked

if __name__ == "__main__":
    g = check_general_bound()
    r = check_regular_specialization()
    print(f"PASS: {g:,} general ceil-surplus cases; {r:,} regular-factor specializations")
