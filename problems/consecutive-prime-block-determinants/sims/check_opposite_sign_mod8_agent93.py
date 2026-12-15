#!/usr/bin/env python3
"""Exact residue-table and power-map divisibility checks for the Mersenne prime-pair filter."""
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

for e in range(1, 32, 2):
    for K in range(16, 257, 16):
        exponent16 = (2 * e * K) // 16
        assert exponent16 % e == 0
        assert exponent16 % (2 * e) == 0
    for K in range(32, 257, 32):
        exponent32 = (2 * e * K) // 32
        assert exponent32 % e == 0
        assert exponent32 % (2 * e) == 0

print("PASS: sign table and 16th/32nd-power order divisibility.")
