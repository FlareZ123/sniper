#!/usr/bin/env python3
"""Exact checks for the punctured-hook shift-word formula (stdlib only)."""
from itertools import combinations_with_replacement
from math import comb, factorial

def chain_maps(t, length):
    return sum(1 for _ in combinations_with_replacement(range(1, t + 1), length))

def direct_hook_maps(t, a, b):
    # The two tails are incomparable chains; their weak maps are independent.
    return chain_maps(t, a - 1) * chain_maps(t, b)

def word(t, shifts):
    out = 1
    for s in shifts:
        out *= t + s
    return out

def check():
    cases = 0
    for a in range(1, 13):
        for b in range(0, 13):
            n = a + b - 1
            if n == 0:
                continue
            cap = max(a - 2, b - 1)
            shifts = list(range(a - 1)) + list(range(b))
            assert len(shifts) == n
            assert max(shifts, default=0) <= cap
            coefficient = comb(n, a - 1)
            for t in range(1, 8):
                lhs = factorial(n) * direct_hook_maps(t, a, b)
                rhs = coefficient * word(t, shifts)
                assert lhs == rhs, (a, b, t, lhs, rhs)
            cases += 1
    print(f"PASS {cases} nonempty hooks; t=1..7; exact integer word identities")
    print("PASS every factor shift is in [0, max(a-2,b-1)]")
    print("Sharpness: height=max(a-1,b), so reciprocity forces cap>=height-1")

if __name__ == "__main__":
    check()
