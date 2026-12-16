#!/usr/bin/env python3
"""Exact scalar checks for the Critic's sigma index-three addendum.
No approximation participates in the assertions.
"""
from fractions import Fraction as F
from math import comb, factorial

x = F(44, 25)
k = 16
partial = sum((x**j / factorial(j) for j in range(k + 1)), F(0))
# First omitted term times a geometric upper bound on the positive tail.
tail = x**(k+1) / factorial(k+1) / (1 - x / (k+2))
assert partial + tail < F(5813, 1000)

N = 14_000
m = 7*N
prefactor = 4*m*m*comb(m+5, 5)
# E[P3] <= prefactor*(5813/1000)^N. P4 >= (2187/64)^N.
# Direct integer cross multiplication proves a ratio < 1/16.
left = 16*prefactor**2 * (64*5813**2)**N
right = (2187*1000**2)**N
assert left < right
print(f'PASS: N={N}, vertices={4*N}, ratio < 1/16; exact integer comparisons')
