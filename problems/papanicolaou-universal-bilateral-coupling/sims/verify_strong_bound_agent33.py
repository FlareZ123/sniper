#!/usr/bin/env python3
"""Exact finite path audit and rational cutoff certificate for the shift-two recurrence."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod

EXPECTED = {
    2: (6, Q(14, 3)),
    3: (21, Q(1657, 720)),
    4: (90, Q(1129, 1260)),
    5: (429, Q(26896321, 87091200)),
    6: (2184, Q(35475299, 359251200)),
}

def primitive_returns(ell):
    length = 3 * ell
    for plus_positions in combinations(range(length), ell):
        plus = set(plus_positions)
        position = 0
        internal = []
        for j in range(length):
            position += 2 if j in plus else -1
            if j + 1 < length:
                internal.append(position)
        if position == 0 and all(internal):
            yield tuple(internal)

ratios = {}
for ell, (expected_count, expected_ratio) in EXPECTED.items():
    paths = list(primitive_returns(ell))
    assert len(paths) == expected_count
    signed_sum = sum((Q(1, prod(path)) for path in paths), Q(0))
    ratio_sum = sum((Q(sum(map(abs, path)), prod(map(abs, path))) for path in paths), Q(0))
    assert signed_sum == 0
    assert ratio_sum == expected_ratio
    ratios[ell] = ratio_sum
    print(f"ell={ell}: paths={len(paths)}, signed reciprocal sum=0, S_ell={ratio_sum}")

c = Q(17, 10)
z = Q(32, 81) / c**3
leading = 6*c**4 / ((c**2 + 1) * (c**2 + 4))
finite_errors = sum((ratios[ell] / c**(3*ell - 4) for ell in ratios), Q(0))
tail = Q(8192, 729) / (c**16 * (1-z))
assert z < Q(1, 2)
assert leading > finite_errors + tail
assert c < Q(9, 5)
print(f"c={c}; z_max={z}")
print(f"leading lower coefficient={leading}")
print(f"finite-return error={finite_errors}")
print(f"tail error={tail}")
print(f"strict margin={leading-finite_errors-tail}")
print("PASS: nonvanishing for K >= (17/10)(1+|b|).")
