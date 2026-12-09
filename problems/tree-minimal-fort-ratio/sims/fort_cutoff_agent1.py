"""Exact rational certificate for the sharp eventual path cutoff.
Run the independently checked frontier DP through 95, pass its CSV here.
No floating point calculations are used.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, prod
import csv
import sys

lo = F(132471795724474, 10**14)
hi = F(132471795724475, 10**14)
assert lo > 1 and lo**3-lo-1 < 0 < hi**3-hi-1
h = 1/lo  # upper bound on p^-1
r = h*h
s = h**3

# Exact path states, one end as root.
path = {1:(1,1,0)}
for j in range(2, 96):
    a,b,c = path[j-1]
    path[j] = b+c,c,a
for j in (25,26,27):
    a,b,c = path[j]
    assert F(545,1000)*hi**j < a < F(546,1000)*lo**j
# The normalized recurrence is a convex combination and propagates this
# interval to every later path count.

# For arm lengths L, bound Gamma/p^m by upper interval endpoints.
def gamma(L):
    k = len(L)
    a,b,c = zip(*(path[j] for j in L))
    S = sum(a)
    P = prod(c)
    Q = sum(b[i]*prod(c[:i]+c[i+1:]) for i in range(k))
    m = 1 + sum(L)
    return max(S+hi*P+h*Q, s*S+hi*(P+Q))*h**m

# Positive multiaffinity and convex domination reduce each arm length to
# the first three lengths of any permitted tail.  k>=9 handled below.
g = F(981,1000)
g15 = F(64,100)
count = count15 = 0
for k in range(2,9):
    for L in combinations_with_replacement((1,2,3),k):
        assert gamma(L) < g
        count += 1
    j = (14+k-1)//k
    for L in combinations_with_replacement((1,2,3),k-1):
        for ell in range(j,j+3):
            assert gamma(L+(ell,)) < g15
            count15 += 1
# All three summands in this crude bound decrease for k>=9.
assert 10*h < 9 and 10*r < 9
assert 9*h**10 + r**9 + 9*h*r**8 < g15

# E/p^m <= C(k,2)*p^(-k-1); max at k=8 by successive ratios.
for k in range(2,9):
    assert comb(k,2)*h**(k+1) < F(9,4)
assert 9*h < 7  # ratio from k=8 to 9, then decreasing

# Base certificates read exact DP output; no reliance on decimals.
rows = {}
with open(sys.argv[1], newline='') as f:
    for row in csv.reader(f):
        n,maximum,pc,nonpath = map(int,row[:4])
        assert n not in rows
        assert pc == path[n][0]
        rows[n] = (maximum,pc,nonpath)
for n in range(48,84):
    assert rows[n][0]*h**n < F(62,100)
for n in range(82,96):
    assert rows[n][0] == rows[n][1] > rows[n][2]
for n in (80,81):
    assert rows[n][0] > rows[n][1]

# N>=82: all relevant sizes smaller than n and at least 82.
assert g*F(546,1000) + F(9,4)*h**82 < F(545,1000)
# 48<=N<=81: m>=15, N+2<=83, finite normalized bound.
assert g15*F(62,100) + F(9,4)*h**48 < F(545,1000)
# Spider: longest arm N>=25, path trunk needs no induction.
assert g*F(546,1000) + F(9,4)*h**25 < F(545,1000)
# Spider with every arm <=24, n>=96 and k>=4.  Both product terms
# decrease with k, and binomial(n-1,2)*h^(n-46) decreases with n.
assert 5*r < 4 and 96*h < 94
assert h*r**4 + 4*h*h*r**3 + comb(95,2)*h**50 < F(545,1000)
print('PASS: sharp cutoff 82; arm cases', count, count15, '; exact base orders 48..95')
