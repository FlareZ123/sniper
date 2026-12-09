#!/usr/bin/env python3
"""Exact separating functional for the fixed golden-ratio imaginary factor."""
from fractions import Fraction as F
from math import comb

def mul(v,w):
    c=[0]*7
    for i,x in enumerate(v):
        for j,y in enumerate(w):c[i+j]+=x*y
    for i in range(6,3,-1):c[i-2]-=3*c[i];c[i-4]-=c[i]
    return tuple(c[:4])
inv=tuple(F(x,5) for x in (4,-4,1,-1))
x=(0,1,0,0)
assert mul(inv,(1,1,0,0))==(1,0,0,0)
def step(v):return mul(v,inv)
w=tuple(F(a,100000) for a in (100000,89339,-193820,-218215))
def dot(v):return sum(a*b for a,b in zip(w,v))
# Exact infinity-norm contraction of multiplication by inv^20.
columns=[]
for j in range(4):
    v=tuple(int(i==j) for i in range(4))
    for _ in range(20):v=step(v)
    columns.append(v)
norm=max(sum(abs(columns[j][i]) for j in range(4)) for i in range(4))
assert norm<1
bounds=[F(a,100000) for a in (4990,2206,1881,2640,20570)]
v=(1,0,0,0)
for s,b in enumerate(bounds,1):
    v=mul(v,x);p=v
    for a in range(120):
        if a>=s:assert dot(p)>=-b,(s,a)
        if a>=100:assert sum(map(abs,w))*max(map(abs,p))<=b,(s,a)
        p=step(p)
margin=1-sum(comb(5,s)*b for s,b in enumerate(bounds,1))
assert margin==F(41,10000)
# For a six-vertex cover C, if G[C] has two disjoint edges or a triangle,
# its independent-set counts are bounded by these two profiles.
for v in [(6,13,12,4,0),(6,12,10,3,0)]:
    assert 1-sum(a*b for a,b in zip(v,bounds))>0
print("cover <=5 excluded, exact margin",margin)
print("cover six implies its induced graph has all edges incident to one vertex")
