#!/usr/bin/env python3
"""Exact mod-16 obstruction for symmetric four-block distance quotients.

For 0^a 1^b 0^a 1^b, the quotient characteristic polynomial has
coefficients recorded below. An integer-rooted quartic must split into
linear factors modulo 16. Enumerating all root tuples verifies the finite
residue implication proved analytically in the companion manuscript.
"""
from itertools import product

MOD = 16


def elementary(roots):
    r1, r2, r3, r4 = roots
    return (
        sum(roots) % MOD,
        (r1*r2 + r1*r3 + r1*r4 + r2*r3 + r2*r4 + r3*r4) % MOD,
        (r1*r2*r3 + r1*r2*r4 + r1*r3*r4 + r2*r3*r4) % MOD,
        (r1*r2*r3*r4) % MOD,
    )


def quotient_coefficients(a, b):
    # P(x) = x^4 - E1*x^3 + E2*x^2 - E3*x + E4.
    return (
        (4*a + 2*b - 2) % MOD,
        (a*b - 4*a - 4*b + 1) % MOD,
        (-(2*a*a*b + a*b*b + a*b - 2*b)) % MOD,
        (-a*(a-1)*b*b) % MOD,
    )


def main():
    split_tuples = {elementary(rs) for rs in product(range(MOD), repeat=4)}
    split_pairs = []
    rejected_odd_pairs = []
    for a, b in product(range(MOD), repeat=2):
        if quotient_coefficients(a, b) in split_tuples:
            split_pairs.append((a, b))
            if b % 2:
                assert a % 8 == 0 or (a == 1 and b == 15), (a, b)
        elif b % 2:
            rejected_odd_pairs.append((a, b))
    assert len(split_tuples) == 700
    assert len(split_pairs) == 113
    assert len(rejected_odd_pairs) == 111
    print(f"split coefficient tuples modulo 16: {len(split_tuples)}")
    print(f"parameter residue pairs admitting a split: {len(split_pairs)} / 256")
    print(f"odd-b pairs excluded by the exact residue test: {len(rejected_odd_pairs)}")
    print("PASS: every split pair with odd b has 8|a or (a,b)=(1,15) mod 16")


if __name__ == "__main__":
    main()
