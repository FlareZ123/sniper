#!/usr/bin/env python3
"""Independent exact check of the order-14 graph. No dependencies."""
from math import comb
N=(25,26,44,16335,4051,12324,14424,12440,14104,14104,14104,6232,16360,14312)
n=len(N);full=(1<<n)-1
assert n==14 and all(0<a<=full and a>>i&1 for i,a in enumerate(N))
assert all(bool(a>>j&1)==bool(b>>i&1) for i,a in enumerate(N) for j,b in enumerate(N))
reach=1
while True:
    old=reach
    for i,a in enumerate(N):
        if old>>i&1:reach|=a
    if reach==old:break
assert reach==full
D=[0]*(n+1)
for S in range(1<<n):
    cov=0
    for i,a in enumerate(N):
        if S>>i&1:cov|=a
    if cov==full:D[S.bit_count()]+=1
P=[sum((-1)**(j-i)*comb(j,i)*D[j] for j in range(i,n+1)) for i in range(n+1)]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
factor=[-1,0,0,1]
target=mul(mul(mul(factor,factor),factor),[1,0,0,0,0,1])
assert P==target
assert D==[0,0,0,54,297,891,1782,2502,2520,1838,968,361,91,14,1]
E=sorted(set(a for a in N if not any(a!=b and a&b==b for b in N)))
positive=[0]*(n+1);negative=[0]*(n+1)
for S in range(1<<len(E)):
    cov=0
    for i,a in enumerate(E):
        if S>>i&1:cov|=a
    (negative if S.bit_count()%2 else positive)[n-cov.bit_count()]+=1
assert [a-b for a,b in zip(positive,negative)]==P
print('connected simple graph; all 16384 subsets checked')
print('D=',D,'P=',P,'minimal masks=',E)
print('IE positive=',positive,'negative=',negative)
print('P=(y^3-1)^3(y^5+1); primitive 10 root present, primitive 5 absent.')
