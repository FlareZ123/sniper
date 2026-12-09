#!/usr/bin/env python3
"""Exact certificate of KL increase under empirical finite de Finetti approximation.

Only Python standard-library integer/rational operations are needed. No logarithm
or floating-point evaluation is used in the proof.
"""
from fractions import Fraction as F
from math import comb

N = 121
k = n = N-1
w = [
 505307,33,52,41,46,65,36,22,122,4,5,148,8,6,116,44,
 6,95,4,147,5,3,5,229,6,8,4,5,250,8,9,16,13,92,187,
 2,2,1,2,257,16,7,36,15,14,241,12,6,8,10,178,51,42,
 6,87,57,8,22,214,13,4,8,13,197,61,13,10,21,145,34,
 47,43,56,80,52,6,25,180,36,6,7,11,246,4,4,2,5,246,
 10,10,16,22,123,114,6,5,33,115,70,20,17,122,8,11,
 153,7,9,101,7,118,9,4,137,7,24,103,1,76,31,53,33,488406
]
s = sum(w)
assert len(w) == N+1 and min(w) > 0 and s == 999997

# Integer numerators of count probabilities P_k, Q_n, Q_N respectively.
# The factors depending on j include the binomial count coefficient.
p = [w[j]*(N-j)+w[j+1]*(j+1) for j in range(k+1)]
q = [comb(k,j)*sum(
    (w[a]*a*(a-1)**j*(N-a)**(k-j) if a else 0)
    + (w[a]*(N-a)*a**j*(n-a)**(k-j) if a<N else 0)
    for a in range(N+1)) for j in range(k+1)]
r = [comb(k,j)*sum(w[a]*a**j*(N-a)**(k-j)
    for a in range(N+1)) for j in range(k+1)]
assert sum(p) == s*N and sum(q) == s*N*n**k and sum(r) == s*N**k
assert min(p)>0 and min(q)>0 and min(r)>0

# For every x>-1, log(1+x) <= x-x^2/2+x^3/3:
# derivative of RHS minus log is x^3/(1+x), and equality at 0.
# Therefore D(P||Q_n)-D(P||Q_N) = E_P log(Q_N/Q_n)
# is bounded ABOVE by the rational cubic expression, rounded upward.
S = 10**20
total = 0
for j in range(k+1):
    x = F(r[j]*N*n**k, q[j]*N**k)-1
    assert x > -1
    upper = x-x*x/2+x*x*x/3
    ceil_scaled = -((-S*upper.numerator)//upper.denominator)
    assert F(ceil_scaled,S) >= upper
    total += p[j]*ceil_scaled
assert total == -7325638022267944152
assert total < 0
print("Exact upper bound on D(P||Q_n)-D(P||Q_N):", F(total,S*s*N))
print("STRICT KL INCREASE CERTIFIED")
