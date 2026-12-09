"""Exact rational certificate for the bidirectional zone bound."""
from fractions import Fraction
from math import log2

a, b = 290773, 1000000
assert 0 < 2*a < b
assert 4*a**4 + 12*a**3*b + 8*a*a*b*b - b**4 > 0
N, D = 16*(a+b)**5, b**4*(b+2*a)
assert N**12500 < (1 << 64749)*D**12500
t = Fraction(a,b)
R = 2*(1+t)**2/(1+2*t)
S = (1+2*t)/(1+t)
T = 1/(2*t)
assert 1 <= T <= R/S
assert 2 <= R
assert 2*(1+t) == R*S
assert 2*(1+2*t) == R*S*S
assert (1+3*t)/(1+2*t) <= S
print("PASS: integer inequalities; exponent at rational parameter", log2(float(Fraction(N,D)))/8)
