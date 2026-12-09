#!/usr/bin/env python3
"""Exact arithmetic certificate for the conditional-moment saturated obstruction."""
from collections import Counter
from math import comb, isqrt

R,Q=1000,70
M=(Q+1)*(R+1)
spf=list(range(M+1))
for p in range(2,isqrt(M)+1):
    if spf[p]==p:
        for x in range(p*p,M+1,p):
            if spf[x]==x:spf[x]=p
factors=[[] for _ in range(M+1)]
for x in range(2,M+1):
    p=spf[x];y=x;e=0
    while y%p==0:y//=p;e+=1
    factors[x]=[(p,e)]+factors[y]

def vp_factorial(n,p):
    z=0
    while n:
        n//=p;z+=n
    return z

def vp_binomial(m,r,p):
    return vp_factorial(m,p)-vp_factorial(r,p)-vp_factorial(m-r,p)

def test(r,q):
    m=q*(r+1)+r
    if any(vp_binomial(m,r,p) for p,e in factors[q]):return 'gcd'
    for j in range(1,r):
        for p,e in factors[m-j]:
            if p<=r or pow(-q,j,p)==1:continue
            if e==1:return 'moment'
            if p>comb(r+j-1,j-1):return 'support'
    return 'survivor'

def scan(R0):
    counts=Counter(); survivors=[]
    for r in range(2,R0+1):
        for q in range(2,Q+1):
            m=q*(r+1)+r
            if m>=71*r:continue
            outcome=test(r,q);counts[outcome]+=1
            if outcome=='survivor':survivors.append((r,q,m))
    return counts,survivors

for m,r,p in [(375,7,373),(441,16,439)]:
    q,d=divmod(m,r+1);j=m%p
    assert d==r and spf[p]==p and 0<j<r<p
    assert vp_binomial(m,r,p)==1 and pow(-q,j,p)!=1
    print('two-case check:',m,r,p,j,pow(-q,j,p))

c,s=scan(81)
print('r<=81:',dict(c),'survivors:',s)
assert c==Counter(gcd=3017,moment=2201,support=13,survivor=2)
assert s==[(2,5,17),(2,21,65)]
c,s=scan(1000)
print('r<=1000:',dict(c),'survivors:',s)
assert c==Counter(gcd=52152,moment=15558,support=13,survivor=2)
assert s==[(2,5,17),(2,21,65)]
print('PASS: no saturated nonadjacent pair with 3<=r<=1000, m<71r')
