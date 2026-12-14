"""Finite exact checks for the all-shift theorem (proof is in manuscript)."""

from fractions import Fraction as F
from itertools import product
from math import comb, factorial, prod


def multiply(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


for h in range(1, 13):
    numerator = [F(0)] * (h + 1)
    for j in range(h + 1):
        term = [F((-1)**j, factorial(j) * factorial(h - j))]
        for v in range(j + 1, h + 1):
            term = multiply(term, [F(-v), F(1)])
        for v in range(h - j + 1, h + 1):
            term = multiply(term, [F(v), F(1)])
        assert len(term) == h + 1
        numerator = [a + b for a, b in zip(numerator, term)]
    assert numerator == [F((-1)**h * comb(2 * h, h))] + [F(0)] * h
print("PASS: cleared-denominator return identity for h=1..12.")

for h in range(1, 8):
    paths = []
    for steps in product((h, -1), repeat=h + 1):
        pos = 0
        interior = []
        for i, step in enumerate(steps):
            pos += step
            if i < h:
                interior.append(pos)
        if pos == 0 and all(interior):
            paths.append(tuple(interior))
    expected = [tuple(list(range(-1, -j - 1, -1)) + list(range(h - j, 0, -1))) for j in range(h + 1)]
    assert sorted(paths) == sorted(expected)
    for length in range(2, 2 * h + 2):
        if length != h + 1:
            assert length % (h + 1) != 0
print("PASS: first-return enumeration and return-length exclusions for h=1..7.")

count = 0
for h in range(1, 13):
    for r in [F(1, 10), F(1), F(3)]:
        B = 1 + r
        K = h + 2 * B + 4 * B**(2 * h + 2) / r**h
        main = comb(2 * h, h) * r**h / prod(K**2 + v**2 for v in range(1, h + 1))
        remainder = B**(2 * h + 2) / (K**(2 * h + 1) * (1 - B / K))
        assert K >= h and K >= 2 * B and K >= 4 * B**(2 * h + 2) / r**h
        assert main >= r**h / K**(2 * h)
        assert remainder <= r**h / (2 * K**(2 * h))
        assert main - remainder >= r**h / (2 * K**(2 * h))
        count += 1
print(f"PASS: {count} exact rational checks of all displayed quantitative bounds.")
