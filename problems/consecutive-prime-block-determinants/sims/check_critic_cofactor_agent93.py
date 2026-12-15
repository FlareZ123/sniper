#!/usr/bin/env python3
"""Check the e=253 nonprimitive-factor counterexample and mod-8 cofactor refinement."""
from fractions import Fraction
from itertools import product

e = 253
assert e == 11 * 23 and e % 2 == 1 and e % 3 != 0
assert pow(2, 11, 23) == 1
assert pow(2, 1, 23) != 1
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

# Exact rational inequalities for the uniform cofactor and product bounds.
assert Fraction(144, 25) * Fraction(1, 3) < 2
assert Fraction(4, 3) * Fraction(60, 59) ** 2 < Fraction(3, 2)
assert Fraction(9, 4) * Fraction(23, 24) ** 2 > 2
assert Fraction(7, 4) * Fraction(23, 24) ** 2 > Fraction(3, 2)
assert Fraction(9 * 7, 28) * Fraction(23, 24) ** 2 > 2
assert Fraction(9 * 11, 40) > 2

# The p-side quotient remains in the appropriate multiplicative subgroup mod 8.
for f, c, p in product((1, 3), repeat=3):
    m = f * pow(c, -1, 8) * pow(p, -1, 8) % 8
    assert m in (1, 3)
for f, c, p in product((1, 7), repeat=3):
    m = f * pow(c, -1, 8) * pow(p, -1, 8) % 8
    assert m in (1, 7)

# CRT: for e=1 or 3 mod 4, the allowed p-side residues force j>=3 in M=1+2ej.
for e_mod4, allowed in ((1, (1, 7)), (3, (1, 3))):
    valid = []
    for j in range(1, 5):
        if (1 + 2 * e_mod4 * j) % 8 in allowed:
            valid.append(j)
    assert min(valid) == 3 and all(j >= 3 for j in valid)

print("e=253: ord_23(2)=11 and v_23(Phi_253(2))=1")
print("squarefree c=1 shortcut is false")
print("mod-8 subgroup and CRT cofactor refinement: PASS")
print("corrected cofactor-bound constants: PASS")
