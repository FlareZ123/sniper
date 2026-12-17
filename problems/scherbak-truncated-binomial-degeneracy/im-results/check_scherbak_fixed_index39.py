#!/usr/bin/env python3
"""Exact rational diagnostics for the fixed-first-index Scherbak theorem.

This checks algebra and the sufficient scalar bounds, not complex-root
locations or the analytic Enestrom--Kakeya/binomial-series arguments.
"""
from fractions import Fraction as F
from math import ceil, prod


def binoms(n, k):
    out = [F(1)]
    for i in range(1, k + 1):
        out.append(out[-1] * (n - i + 1) / i)
    return out


def q(a, b, h, j):
    if j >= a:
        return F(0)
    return prod(F(a-i, b-i)*(h+1+i)/(b+h-a+1+i)
                for i in range(j+1))


def ratio(a, b, h, j):
    return h/b * (b-j)/(h+j+1) * (1-q(a,b,h,j))/(1-q(a,b,h,j-1))


literal = 0
for a in range(1, 8):
    for b in range(a+1, 14):
        for h in (F(1,3), F(5,2), F(20), F(103,7)):
            B = binoms(b+h, b)
            ps = [B[b-1-j] - (B[b]/B[a]*B[a-1-j] if j<a else 0)
                  for j in range(b)]
            assert all(p > 0 for p in ps)
            assert ps == [B[b-1-j]*(1-q(a,b,h,j)) for j in range(b)]
            for j in range(1,b):
                assert ratio(a,b,h,j) == h/b*ps[j]/ps[j-1]
                literal += 1

prefix = tails = last = 0
for a in range(3, 17):
    for b in (24*a*a, 24*a*a+1, 48*a*a):
        for h in (F(1,3), F(3,2), F(8), F(9), F(b,3*a),
                  F(b,2*a), F(b,a), F(b), F(10*b)):
            n = b+h
            A = a*(h+1)/(n-a+1)
            assert 0 < A < a
            r1 = ratio(a,b,h,1)
            assert 1-1/r1 < A/b
            for j in (2,3,a,a+1,b//2,b-1):
                assert ratio(a,b,h,j) < 1-F(j,2*b)
            if A <= 1:
                assert r1 < 1
            else:
                assert h > F(b,2*a)
                m = 1
                while m*(m+1) <= 8*A:
                    m += 1
                K = 2*m+1
                assert m >= 3 and K < b
                assert F(K*(K+1),2) <= 30*A
                losses = [F(j,b)+F(j+1,1)/h for j in range(2,K)]
                assert sum(losses) < F(1,2)
                u = F(1)
                for j in range(2,K+1):
                    assert u >= F(1,2)
                    u_next = u*ratio(a,b,h,j)
                    assert u-u_next >= F(j,4*b)
                    u = u_next
                assert F(m*(m+1),8) > A
            prefix += 1
            # The exact upper bound used for beta, independent of t.
            for M in sorted({1, min(2,ceil(h)), min(5,ceil(h)), min(40,ceil(h))}):
                assert M-1<h
                aa = [F(1)]
                for j in range(M):
                    aa.append(aa[-1]*(1-F(j,1)/h)/(1+F(j,b+1)))
                s = F(b,b+1)
                P = sum(aa[j]*s**j for j in range(M))
                W = 1-aa[M]
                upper = h/(n*(b+1))*(1+(2*b+1)*W/P)
                lower = (F(2,3)-(a-1)/n)/a
                assert upper < lower, (a,b,h,M,upper,lower)
                tails += 1
    for b in range(a+1,a+60):
        K=F(b*(b-1),b-a)
        c=ceil(5*K)
        assert c>=24
        for eps in (F(1,100),F(1),F(30)):
            n=c-1+eps
            x_bound=K/(n-b+2)
            assert x_bound < F(1,4) and n*x_bound < F(c,4)
            last+=1
assert 36*1600 < 23*37*69
assert 6*11**24 < 12**24
print(f'PASS literal coefficient ratios={literal}; annulus profiles={prefix}; '
      f'tail bounds={tails}; last-index bounds={last}')
