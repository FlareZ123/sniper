#!/usr/bin/env python3
"""Small exact checks for rank-stable-sixteen-agent40.md (no dependencies)."""
from math import comb
from collections import Counter
from itertools import product

def M(s,k):
    q,t=divmod(s,k)
    return k*q*(q-1)//2+t*q

for g in range(48):
    k=(49+g)//(g+1)
    assert 112*(g-2)<=90*M(16,k), (g,k)
assert 3*24+45*448//112==252
R=list(product(range(8),range(2)))
def unsigned(dx,dy):
    return min((dx,dy),(-dx,-dy))
counts=Counter(unsigned(x-u,y-v) for i,(x,y) in enumerate(R) for u,v in R[:i])
weights=sorted(counts.values(),reverse=True)
assert len(weights)==22 and sum(weights)==120
assert weights==sorted([2*(8-i) for i in range(1,8)]+[8-abs(i) for i in range(-7,8)],reverse=True)
expected=[(969,912),(1049,1004),(1122,1098),(1197,1197),(1279,1296),(1368,1395),(1458,1494),(1554,1595),(1649,1700)]
for m,(up,lo) in zip(range(16,25),expected):
    U=[min(sum(max(0,m-j) for j in range(1,i+1)),comb(m,2)-(22-i)*(m-14),15*i) for i in range(23)]
    assert U[0]==0
    assert sum(w*(U[i+1]-U[i]) for i,w in enumerate(weights))==up
    assert M(16*(m-1),m+12)==lo
    if m>=20: assert up<lo
V=list(product(range(-21,22),range(-3,4)))
assert max(abs(x*v-y*u) for x,y in V for u,v in V)==126
# Every possible nonzero formal equality between two classes for two rows
# that can occur at p>251 gives the stated short affine span.
for a in range(8,16):
    b=16-a
    forms=[(i,0) for i in range(-(a-1),a)]+[(j,1) for j in range(-(a-1),b)]+[(j,-1) for j in range(-(b-1),a)]
    for x,y in forms:
        for u,v in forms:
            A,D=x-u,y-v
            if D==0: continue
            assert abs(D) in (1,2)
            offset=-A*(1 if D>0 else -1)
            scale=abs(D)
            points=[0,scale*(a-1),offset,offset+scale*(b-1)]
            assert max(points)-min(points)<=28,(a,b,A,D,points)
assert [max(w*2**(16-w) for w in range(w0,16)) for w0 in (9,10,11,12)]==[1152,640,352,192]
print("PASS: span-48 charge, all two-row collision spans, rectangle energy, determinant and rank-exception bounds")
