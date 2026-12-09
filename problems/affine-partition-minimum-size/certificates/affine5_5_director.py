#!/usr/bin/env python3
"""Exact witness and all block-pair closures for sigma_5(6) <= 61."""
from itertools import product, combinations
from collections import Counter

p = 5
D = 5
points = list(product(range(p), repeat=D))
blocks = []

def take(pred, size):
    b = [v for v in points if pred(*v)]
    assert len(b) == size
    blocks.append(b)

for h in range(1,5):
    take(lambda t,x,y,u,v: x==0 and y==h, 125)
for s in (2,3,4):
    for h in range(1,5):
        take(lambda t,x,y,u,v: t==s and x==h, 125)
for i in (0,1):
    for m in range(5):
        take(lambda t,x,y,u,v: t==i and y==m*x%5 and (u,v)[i]==m,25)
    for a,h in product(range(1,5),repeat=2):
        take(lambda t,x,y,u,v: t==i and x==a and (u,v)[i]==(y*pow(a,-1,5)+h)%5,25)
for s in (2,3,4):
    take(lambda t,x,y,u,v: t==s and x==0 and y==0,25)

owner = {}
for i,b in enumerate(blocks):
    for x in b:
        assert x not in owner
        owner[x]=i
assert set(owner)==set(points)
assert Counter(map(len,blocks))=={125:16,25:45}

def sub(x,y):
    return tuple((a-b)%p for a,b in zip(x,y))

def add(x,y,c=1):
    return tuple((a+c*b)%p for a,b in zip(x,y))

def insert(basis,v):
    for j,row in sorted(basis.items()):
        v=add(v,row,-v[j])
    if any(v):
        j=next(i for i,c in enumerate(v) if c)
        basis[j]=tuple(a*pow(v[j],-1,p)%p for a in v)

def hull(b):
    basis={}
    for v in b:
        insert(basis,sub(v,b[0]))
    return b[0],basis

def affine_points(origin,basis):
    result=[origin]
    for row in basis.values():
        result=[add(x,row,c) for x in result for c in range(p)]
    return result

data=[]
common=set(points)
for b in blocks:
    origin,basis=hull(b)
    assert set(affine_points(origin,basis))==set(b)
    common &= {sub(v,origin) for v in b}
    data.append((origin,tuple(basis.values())))
assert common=={(0,)*D}

hist=Counter()
for i,j in combinations(range(len(blocks)),2):
    origin=data[i][0]
    basis={}
    seen=set()
    current={i,j}
    rounds=0
    while True:
        for k in current-seen:
            o,rows=data[k]
            insert(basis,sub(o,origin))
            for row in rows:
                insert(basis,row)
        if len(basis)==D:
            hist[rounds]+=1
            break
        seen |= current
        current={owner[x] for x in affine_points(origin,basis)}
        assert current-seen, (i,j,len(basis))
        rounds+=1
assert sum(hist.values())==1830
print('PASS: 3125 points, 16 3-flats, 45 planes, zero common direction; 1830 pair closures:',dict(sorted(hist.items())))
