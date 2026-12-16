"""Exact finite certificate for the bilateral-recurrence proof.

This checks finite identities only. The operator-norm estimates and the
all-complex-parameter conclusion are proved in the companion manuscript.
"""

from fractions import Fraction as F
from itertools import product


def returning_paths(length):
    paths = []
    for increments in product((2, -1), repeat=length):
        pos = 0
        interior = []
        for i, inc in enumerate(increments):
            pos += inc
            if i + 1 < length:
                interior.append(pos)
        if pos == 0 and all(interior):
            paths.append((tuple(interior), increments.count(-1)))
    return paths


assert returning_paths(2) == []
assert returning_paths(3) == [((2, 1), 2), ((-1, 1), 2), ((-1, -2), 2)]
assert returning_paths(4) == []
assert returning_paths(5) == []
print("PASS: first possible return is length 3, with exactly the three stated walks.")

# Polynomial coefficients are in increasing degree order.
first = [F(1), F(-3, 2), F(1, 2)]      # (k-1)(k-2)/2
second = [F(4), F(0), F(-1)]           # -(k*k-4)
third = [F(1), F(3, 2), F(1, 2)]      # (k+1)(k+2)/2
assert [sum(c) for c in zip(first, second, third)] == [F(6), F(0), F(0)]
print("PASS: the common numerator is the constant polynomial 6.")

# Sample the displayed constants exactly; the manuscript proves them for all b.
for modulus in [F(1, 100), F(1, 2), F(1), F(2), F(100)]:
    B = 1 + modulus
    K = 4 * B**6 / modulus**2
    main = 6 * modulus**2 / ((K**2 + 1) * (K**2 + 4))
    error = B**6 / (K**5 * (1 - B / K))
    assert K >= 4 * B >= 4
    assert main >= 2 * modulus**2 / K**4
    assert error <= modulus**2 / (2 * K**4)
    assert main - error >= 3 * modulus**2 / (2 * K**4)
print("PASS: exact rational checks of all displayed numerical bounds.")
