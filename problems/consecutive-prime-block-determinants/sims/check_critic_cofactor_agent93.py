#!/usr/bin/env python3
"""Check the squarefree-e=253 nonprimitive-factor counterexample and constants."""
from fractions import Fraction

e = 253
assert e == 11 * 23 and e % 2 == 1 and e % 3 != 0
assert pow(2, 11, 23) == 1
assert all(pow(2, d, 23) != 1 for d in (1,))
num = (1 << 253) - 1
den = ((1 << 11) - 1) * ((1 << 23) - 1)
phi253, rem = divmod(num, den)
assert rem == 0
v23 = 0
n = phi253
while n % 23 == 0:
    n //= 23
    v23 += 1
assert v23 == 1
assert ((1 << 23) - 1) % 23 != 0

assert Fraction(144, 25) * Fraction(1, 3) < 2
assert Fraction(4, 3) * Fraction(60, 59) ** 2 < Fraction(3, 2)
assert Fraction(9, 4) * Fraction(23, 24) ** 2 > 2
assert Fraction(7, 4) * Fraction(23, 24) ** 2 > Fraction(3, 2)
assert Fraction(9 * 7, 28) * Fraction(23, 24) ** 2 > 2
assert Fraction(9 * 11, 40) > 2

print("e=253: ord_23(2)=11 and v_23(Phi_253(2))=1")
print("squarefree c=1 shortcut is false")
print("corrected cofactor-bound constants: PASS")
