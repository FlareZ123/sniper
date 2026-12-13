"""Exact integer lift from the Critic's nine-point seed 284."""
from fractions import Fraction
from math import comb, gcd

s = 284
head = []
for m in range(10, 1001):
    g = gcd(94 * comb(m-4, 3), 10 * comb(m-5, 2))
    r = (2184 * comb(m, 7)) % g
    low = (m*s + m-8) // (m-7)
    s = low + (r-low) % g
    assert (s-r) % g == 0 and low <= s < low+g
    if m <= 15:
        head.append(s)
assert head == [960, 2640, 6342, 13776, 27648, 51840]
assert s == 1569770929046615610
assert comb(1000,7) == 194280608456793000
q = Fraction(s, comb(1000,7))
assert q == Fraction(3703425411203, 458349513900)
coefficient = Fraction(8,3) * (Fraction(79,235) + q/3290)
assert coefficient == Fraction(72948283969229, 80784101824875)
assert coefficient > Fraction(72435077480588, 80784101824875)
print("s_1000 =", s, "mean slack =", q, "coefficient =", coefficient)
