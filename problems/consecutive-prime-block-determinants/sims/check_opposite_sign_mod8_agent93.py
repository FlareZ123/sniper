#!/usr/bin/env python3
"""Exact residue-table regression for the opposite-sign Mersenne prime-pair filter."""
from itertools import product

LEGENDRE_2 = {1: 1, 3: -1, 5: -1, 7: 1}
expected = {
    1: {(3, 0, 1, 7), (3, 3, 3, 1)},
    -1: {(1, 0, 1, 3), (1, 3, 7, 1)},
}
for sign in (1, -1):
    survivors = set()
    for e4, k4 in product((1, 3), range(4)):
        p8 = (1 + 2 * e4 * k4) % 8
        q8 = (1 + 2 * e4 * (k4 + 1)) % 8
        if sign == 1:
            valid = LEGENDRE_2[p8] == (-1) ** k4 and LEGENDRE_2[q8] == 1
        else:
            valid = LEGENDRE_2[p8] == 1 and LEGENDRE_2[q8] == (-1) ** (k4 + 1)
        if valid:
            survivors.add((e4, k4, p8, q8))
    assert survivors == expected[sign], (sign, survivors)
    print(f"sign={sign:+d}: {sorted(survivors)}")
print("PASS: sign forced by e mod 4; k is 0 or 3 mod 4.")
