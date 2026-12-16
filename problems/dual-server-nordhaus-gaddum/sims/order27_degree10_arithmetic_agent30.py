"""Exact arithmetic for the self-contained order-27 degree-ten theorem."""
from fractions import Fraction
from math import comb


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def transition(M, closed_degree, old_cap, new_cap):
    values = [x - (closed_degree * x + M - 1) // M
              for x in range(old_cap + 1)]
    assert max(values) <= new_cap
    return max(values)


assert max((x + 1) // 2 + y for x in range(8) for y in range(x + 1)
           if x + y <= 7) == 5
assert transition(23, 8, 16, 10) == 10
assert transition(22, 8, 10, 6) == 6
assert 24 - 11 == 13
assert transition(22, 8, 13, 8) == 8
assert transition(21, 8, 8, 4) == 4

expected = {8: Fraction(0), 9: Fraction(0), 10: Fraction(2, 15),
            11: Fraction(73, 165), 12: Fraction(181, 198)}
for d in range(8, 13):
    outside = Fraction(C(d - 3, 7) + C(d - 4, 7), C(d, 7))
    inside = Fraction(C(d - 4, 7) + C(d - 5, 7), C(d - 1, 7))
    value = (26 - d) * outside + (d - 7) * inside
    assert value == expected[d] and value < 1
    print(f'H minimum degree {d}: expected deficiencies <= {value}')

assert transition(23, 11, 10, 5) == 5
assert transition(22, 11, 5, 2) == 2
assert transition(21, 11, 2, 0) == 0
print('PASS: all arithmetic in the analytic order-27 degree-ten closure')
