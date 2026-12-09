from fractions import Fraction as F
from math import factorial

# Exact rational checks for the cutoff in effective-finiteness-agent28.md.
l, u = F(6931, 10000), F(6932, 10000)
s = sum(F(2, (2*j+1)*3**(2*j+1)) for j in range(5))
tail = F(2, 11*3**11)*F(9,8)
assert l < s < s+tail < u
e_upper = sum(F(1, factorial(j)) for j in range(7)) + F(8,7*factorial(7))
assert e_upper < F(68,25)
L, U = 19*l, 19*u
assert F(213)/(3*l)**4 < F(23,2)
assert 3 < L**4/2
assert (12*L**4)**2 > F(68,25)**25
assert 39*U*(U+1)**2 + F(24,25)*U**5 + 2 < 2**19
print("PASS: exact rational checks for a < 524288")
