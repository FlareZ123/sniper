#!/usr/bin/env python3
"""Exact mod-16 obstruction for symmetric four-block distance quotients.

For 0^a 1^b 0^a 1^b, the quotient characteristic polynomial has
coefficients recorded below. An integer-rooted quartic must split into
linear factors modulo 16. Enumerating all root tuples verifies the finite
residue implication proved analytically in the companion manuscript.
"""
from itertools import permutations, product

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


def poly_mul(left, right):
    out = [0] * (len(left) + len(right) - 1)
    for i, x in enumerate(left):
        for j, y in enumerate(right):
            out[i + j] += x * y
    return out


def det_charpoly(a, b):
    matrix = [
        [2*a - 1, b, 2*a, b],
        [a, b, 2*a, b],
        [2*a, 2*b, 2*a - 1, b],
        [a, b, a, b],
    ]
    total = [0]
    for perm in permutations(range(4)):
        inversions = sum(perm[i] > perm[j]
                         for i in range(4) for j in range(i + 1, 4))
        term = [-1 if inversions % 2 else 1]
        for i, j in enumerate(perm):
            factor = [-matrix[i][j], 1] if i == j else [-matrix[i][j]]
            term = poly_mul(term, factor)
        if len(total) < len(term):
            total.extend([0] * (len(term) - len(total)))
        for i, value in enumerate(term):
            total[i] += value
    while len(total) > 1 and total[-1] == 0:
        total.pop()
    return total


def formula_charpoly(a, b):
    return [
        -a*(a-1)*b*b,
        2*a*a*b + a*b*b + a*b - 2*b,
        a*b - 4*a - 4*b + 1,
        -(4*a + 2*b - 2),
        1,
    ]


def main():
    for a, b in product(range(2, 13), range(1, 13)):
        assert det_charpoly(a, b) == formula_charpoly(a, b), (a, b)

    split_tuples = {elementary(rs) for rs in product(range(MOD), repeat=4)}
    split_pairs = []
    rejected_odd_pairs = []
    row_masks = []
    for a in range(MOD):
        mask = 0
        for b in range(MOD):
            if quotient_coefficients(a, b) in split_tuples:
                mask |= 1 << b
                split_pairs.append((a, b))
                if b % 2:
                    assert a % 8 == 0 or (a == 1 and b == 15), (a, b)
            elif b % 2:
                rejected_odd_pairs.append((a, b))
        row_masks.append(mask)

    assert len(split_tuples) == 700
    assert len(split_pairs) == 113
    assert len(rejected_odd_pairs) == 111
    assert row_masks == [
        0xffff, 0xc545, 0x1111, 0x4545, 0x5555, 0x4545, 0x1111, 0x4545,
        0xffff, 0x4545, 0x1111, 0x4545, 0x5555, 0x4545, 0x1111, 0x4545,
    ]
    print("PASS: exact 4x4 determinant agrees with the symbolic coefficient formula for 132 parameter pairs")
    print(f"split coefficient tuples modulo 16: {len(split_tuples)}")
    print(f"parameter residue pairs admitting a split: {len(split_pairs)} / 256")
    print(f"parameter pairs excluded by the exact residue test: {256-len(split_pairs)} / 256")
    print(f"odd-b pairs excluded by the exact residue test: {len(rejected_odd_pairs)} / 128")
    print("row masks (bit b set iff the quotient splits modulo 16):", [hex(x) for x in row_masks])
    print("PASS: every split pair with odd b has 8|a or (a,b)=(1,15) mod 16")


if __name__ == "__main__":
    main()
