#!/usr/bin/env python3
"""Finite initial range for the all-order linear-a theorem, all exact."""
from fractions import Fraction as Q
from math import factorial, comb

# Analytic induction starts at n=256. At m<=255, 2 H_m<14,
# hence all k>=14 have nonpositive elementary coefficient difference.
N, K = 256, 14
h = Q(0)
e = [Q(1)] + [Q(0)] * (K + 1)
a = [Q(0)] * (K + 1)
checks = 0
for m in range(1, N):
    h += Q(1, m)
    # e is elementary symmetric vector of 1, 1/2, ..., 1/(m-1).
    dup = [sum(e[j] * e[k-j] for j in range(k+1)) for k in range(K+1)]
    for k in range(K+1):
        a[k] += h * max(0, dup[k] - (dup[k-1] if k else 0)) / (m*(m+1))
    for k in range(K+1, 0, -1):
        e[k] += e[k-1] / m
    n = m + 1
    for k in range(K+1):
        assert a[k] <= (2*n-k-3)*e[k+1], (n, k)
        checks += 1
assert 6 < h < 7
assert 256**3 > 24**5
print(f'Exact initial bound: {checks} inequalities, 6 < H_255 < 7')

# Independent small-index algebraic diagnostic of the Laguerre formula.
# Uses elementary integer polynomial arithmetic in x, not symbolic integration.
def add(p, q):
    return [ (p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
             for i in range(max(len(p),len(q))) ]
def sc(p,c):return [c*t for t in p]
def mul(p,q):
    out=[0]*(len(p)+len(q)-1)
    for i,a0 in enumerate(p):
        for j,b0 in enumerate(q):out[i+j]+=a0*b0
    return out
def rise(s,n):
    p=[1]
    for k in range(n):p=mul(p,[s+k,1])
    return p
def der(p):return [i*p[i] for i in range(1,len(p))] or [0]
def trim(p):
    while len(p)>1 and p[-1]==0:p.pop()
    return p
R=[rise(0,j) for j in range(21)]
C=[[0]]
for j in range(1,21):
    c=[0]
    for l in range(1,j+1):c=add(c,sc(R[j-l],factorial(l-1)))
    C.append(c)
for i in range(1,11):
    # Monic Laguerre p_i(t): coefficient t^j = (-1)^(i-j) binom(i,j) (x+j)_(i-j).
    p=[sc(rise(j,i-j),(-1)**(i-j)*comb(i,j)) for j in range(i+1)]
    c=[0]
    for j in range(i+1):
        for k in range(i+1):c=add(c,mul(mul(p[j],p[k]),C[j+k]))
    pred=[0]
    for m in range(i):
        for j in range(m+1):
            v=sc(mul(R[m],R[j]),Q(factorial(i)*comb(i-1-m+j,j)*factorial(i-1-j),factorial(m+1)))
            pred=add(pred,v)
    pred=mul([1,-1],pred)
    assert trim(c)==trim(pred),(i,c,pred)
    hi=sc(R[i],factorial(i)); Si=add(add(sc(hi,2*i),mul([1,-1],der(hi))),sc(c,-1))
    assert all(v>=0 for v in Si),(i,Si)
print('Independent Laguerre C and S formula checks: 10')
