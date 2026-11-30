#!/usr/bin/env python3
"""Exact rational certificate of failure of empirical-mixture TV monotonicity."""
from fractions import Fraction as F
from math import comb

N, k = 14, 13
w = [0,21,0,32,71,44,0,243,325,0,168,55,0,42,0]
assert len(w) == N+1 and sum(w) == 1001 and min(w) >= 0
w = [F(x, sum(w)) for x in w]

def C(n, j):
    return comb(n, j) if 0 <= j <= n else 0

def binom(n, j, p):
    return C(n,j)*p**j*(1-p)**(n-j)

P = [sum(w[a]*F(C(a,j)*C(N-a,k-j),C(N,k))
         for a in range(N+1)) for j in range(k+1)]
Q14 = [sum(w[a]*binom(k,j,F(a,N)) for a in range(N+1))
       for j in range(k+1)]
Q13 = [sum(w[a]*(F(a,N)*binom(k,j,F(a-1,k)) if a else 0)
          + w[a]*(F(N-a,N)*binom(k,j,F(a,k)) if a<N else 0)
          for a in range(N+1)) for j in range(k+1)]
assert all(sum(v)==1 and min(v)>=0 for v in (P,Q13,Q14))
tv = lambda p,q: sum(abs(x-y) for x,y in zip(p,q))/2
d13,d14 = tv(P,Q13),tv(P,Q14)
assert d13 == F(602012181868135,3587905108862074)
assert d14 == F(19070070298259241,113501212575342592)
assert d14-d13 == F(46198812348766365232952957,203412377852703279228988923904)
assert d14>d13
print("TV_13 =",d13,float(d13))
print("TV_14 =",d14,float(d14))
print("Strict increase =",d14-d13,float(d14-d13))
