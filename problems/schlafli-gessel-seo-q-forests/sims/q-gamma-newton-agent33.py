#!/usr/bin/env python3
"""Exact checks of the q-gamma kernel and q-Pascal Newton factorization."""
from functools import lru_cache
from math import comb
import sympy as S
q,r,t = S.symbols('q r t')
@lru_cache(None)
def qb(n,k):
    if k<0 or k>n: return S.Integer(0)
    if n==0: return S.Integer(1)
    return S.expand(q**k*qb(n-1,k)+qb(n-1,k-1))
@lru_cache(None)
def H(n,k):
    if k<0 or k>n: return S.Integer(0)
    if n==0: return S.Integer(1)
    return S.expand(((1+r)**k-1)*H(n-1,k)+H(n-1,k-1))
@lru_cache(None)
def F(n):return S.prod(1+t*(q**h-1) for h in range(n))
checks=0
for n in range(13):
    for k in range(n+1):
        assert S.expand(qb(n,k).subs(q,1+r)-sum(comb(n,u)*H(u,k) for u in range(n+1)))==0
        assert all(v>=0 for v in S.Poly(H(n,k),r).coeffs());checks+=1
print('q-Pascal Newton entries:',checks,'PASS')
checks=0
for i in range(7):
    for j in range(7):
        rhs=0
        for k in range(min(i,j)+1):
            rhs+=qb(i,k)*qb(j,k)*t**k*q**(k*(k-1))*S.prod(q**h-1 for h in range(1,k+1))*F(i)*S.prod(1+t*(q**h-1) for h in range(k,j))
        assert S.expand(F(i+j)-rhs)==0,(i,j);checks+=1
print('q-gamma exact kernel identities:',checks,'PASS')
