#!/usr/bin/env python3
"""Exact arithmetic for the degree-20 dyadic obstruction."""
from collections import Counter
from fractions import Fraction as R
F=[1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1]
G=(1<<10)|(1<<8)|(1<<5)|(1<<1)|1
Gstar=(1<<10)|(1<<9)|(1<<5)|(1<<2)|1

def mul2(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&1024:a^=G
    return c

def fieldpow(a,n):
    r=1
    while n:
        if n&1:r=mul2(r,a)
        a=mul2(a,a);n>>=1
    return r

def trace(a):
    t=0
    for _ in range(10):t^=a;a=mul2(a,a)
    assert t in (0,1)
    return t

def pmul(a,b):
    s=0
    while b:
        if b&1:s^=a
        a<<=1;b>>=1
    return s

assert pmul(G,Gstar)==sum((v%2)<<i for i,v in enumerate(F))
pows=[fieldpow(2,n) for n in range(1023)]
assert set(pows)==set(range(1,1024)) and fieldpow(2,1023)==1
inv=[0]*1024
for n,a in enumerate(pows):inv[a]=pows[(-n)%1023]
tr=[trace(x) for x in range(1024)]
K=[sum(1-2*tr[a^mul2(c,inv[a])] for a in range(1,1024)) for c in range(1,1024)]
assert min(K)==-61 and max(K)==63
print('Kloosterman exact histogram:', sorted(Counter(K).items()))

def rmul(a,b,m):
    c=[0]*39
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%m
    for i in range(38,19,-1):
        for j,v in enumerate(F[:-1]):c[i-20+j]=(c[i-20+j]-v*c[i])%m
    return c[:20]

def rpow(a,n,m):
    b=[1]+[0]*19
    while n:
        if n&1:b=rmul(b,a,m)
        a=rmul(a,a,m);n>>=1
    return b
x=[0,1]+[0]*18
v=rpow(x,1023,4);v[0]-=1
assert all(t%2==0 for t in v)
b=[t//2%2 for t in v]
assert b==[0,0,1,0,1,0,1,0,1,1,0,1,1,0,0,1,1,0,0,1]
beta=0;beta2=0
for i,t in enumerate(b):
    if t:beta^=pows[i];beta2^=pows[-i%1023]
assert beta==beta2 and beta not in (0,1)
c=mul2(beta,beta)^beta
assert c!=0
for z in [beta,c]:
    assert all(fieldpow(z,2**j)!=z for j in [1,2,5])
print('beta=',beta,'gamma=',c,'both degree 10')
M1=R(63,1023);M2=R(128,1023);M3=R(256,1023)
M4=(1+M1+2*M2)/4
assert M4<R(1,3)
print('normalized spectral bound all k:',max(M1,M2,M3,M4),'=',float(M4))
M6=R(9,32)+R(23,32)*M1
assert M6<R(1,3)
print('elementary k>=6:',M6)
