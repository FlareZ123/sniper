#!/usr/bin/env python3
"""Independent critical-point algebra and small direct/block count comparison.
Run: python3 critic_120_audit.py (requires SymPy). Finite diagnostics only.
"""
import sympy as S
from functools import lru_cache
from collections import Counter

t, s, z = S.symbols("t s z")
a = 1 - t
p = t**3 + 5*t**2 - 8*t + 1
A = t/a**2 + t**2*z/a**3
B = s/a + t**2*z/a**2 + t*z*s/a**2
C = t*z*s/a
Delta = (1-B)**2 - 4*A*C
xi = (39-26*t-5*t*t)/7

# Direct reductions in Q[t]/(p), without the author's auxiliary q-polynomial.
def mod(expr):
    n, d = S.fraction(S.cancel(expr))
    return S.rem(S.rem(n, p, t)*S.invert(d, p, t), p, t)

critical = {s: 1/xi, z: xi}
assert mod(Delta.subs(critical)) == 0
assert mod((-s*S.diff(Delta,s)+z*S.diff(Delta,z)).subs(critical)) == 0
V = S.cancel((1-B)/(2*C))
W = t*(1/a+V)/(1-s)
assert mod(V.subs(critical)-(t*t+8*t+9)/7) == 0
assert mod(W.subs(critical)-(t*t+8*t+2)/7) == 0
P = [(t/a**2)/V, (t*t*z/a**3)/V, s/a, t*t*z/a**2, t*z*s/a**2, t*z*s/a*V]
assert mod((sum(P)-1).subs(critical)) == 0
assert mod((P[0]+P[1]-P[5]).subs(critical)) == 0
assert mod((P[1]+P[3]-P[2]).subs(critical)) == 0
print("PASS: independent exact critical algebra in Q[t]/(p)")

# Literal incremental avoidance: any newly forbidden triple must end at y.
@lru_cache(None)
def direct(prefix, asc, n):
    if n == 0:
        return 1
    count = 0
    for y in range(asc+2):
        if any(y < prefix[i] < prefix[j]
               for i in range(len(prefix))
               for j in range(i+1, len(prefix))):
            continue
        count += direct(prefix+(y,), asc+(prefix[-1] < y), n-1)
    return count

# Integer word DP from the first-maximum decomposition, by length and ascents.
@lru_cache(None)
def F(m, l, j):
    if l == 0:
        return int(j == 0)
    if m == 0 or j < 0 or j >= l:
        return 0
    ans = F(m-1,l,j) + F(m,l-1,j)
    for r in range(1,l):
        for b in range(1,m):
            for k in range(j):
                ans += (F(b,r,k)-F(b-1,r,k))*F(m-b+1,l-1-r,j-1-k)
    return ans

N = 10
dp = [Counter() for _ in range(N+1)]
for i in range(1,N+1):
    dp[i][0] = 1
for n in range(1,N):
    for h,v in dp[n].items():
        for k in range(h+1):
            for l in range(1,N-n+1):
                for j in range(max(1,l-1)):
                    f = F(k+2,l-1,j)
                    if f:
                        dp[n+l][h+j-k] += v*f
for n in range(1,N+1):
    d,b = direct((0,),0,n-1),sum(dp[n].values())
    assert d == b,(n,d,b)
print("PASS: independent block DP vs literal enumeration through n=10:",
      [sum(dp[n].values()) for n in range(1,N+1)])
