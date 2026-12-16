#!/usr/bin/env python3
"""Exact local-slack congruence lift for the Archdeacon seven-point bound."""
from math import comb, gcd

def next_bound(m: int, previous: int):
    lower = (m * previous + (m - 7) - 1) // (m - 7)
    coeff_p = 94 * comb(m - 4, 3)
    coeff_u = 10 * comb(m - 5, 2)  # T(X)=2u by ordered-pair symmetry
    modulus = gcd(coeff_p, coeff_u)
    residue = (2184 * comb(m, 7)) % modulus
    value = lower + (residue - lower) % modulus
    assert value >= lower and value % modulus == residue
    return value, modulus, residue, lower

def main():
    bounds = {9: 4}
    print("m C(m,7) lower g r s_m")
    print(9, comb(9, 7), "-", 20, 4, 4)
    previous = 4
    for m in range(10, 20):
        value, modulus, residue, lower = next_bound(m, previous)
        bounds[m] = value
        print(m, comb(m, 7), lower, modulus, residue, value)
        previous = value
    expected = {9:4,10:20,11:60,12:154,13:336,14:768,15:1440,
                16:2640,17:4488,18:7384,19:12012}
    assert bounds == expected
    assert 12012 * 323 == 77 * comb(19, 7)
    print("PASS: exact recurrence; E_7 L >= 77/323")

if __name__ == "__main__":
    main()
