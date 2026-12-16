#!/usr/bin/env python3
"""Exact finite correction for Gamma={(x,y)>=0:x+2*y=0 mod 5}."""
from itertools import product
G = ((5,0),(3,1),(1,2),(0,5))
def member(x,y):
    return x>=0 and y>=0 and (x+2*y)%5==0

def vectors_leq_sum(bound):
    for a in range(bound+1):
        for b in range(bound-a+1):
            for c in range(bound-a-b+1):
                for d in range(bound-a-b-c+1):
                    yield a,b,c,d

def bullet(v,x,y):
    a,b,c,d=v
    rx=5*a+3*b+c-x
    ry=b+2*c+5*d-y
    return member(rx,ry) and all(t==0 or not member(rx-gx,ry-gy)
                                    for t,(gx,gy) in zip(v,G))

def omega(x,y):
    return max(1,max(sum(v) for v in vectors_leq_sum(max(x,y)+4) if bullet(v,x,y)))

changes=[]
for x,y in product(range(8),repeat=2):
    if member(x,y):
        w=omega(x,y)
        assert w>=max(x,y)
        print(x,y,w)
        if w!=max(x,y): changes.append((x,y,w-max(x,y)))
assert changes==[(0,0,1)], changes
print('corrections:',changes)
for x,y in product(range(201),repeat=2):
    if not member(x,y):
        continue
    r=y%5; q=(y-r)//5
    base=r+5*q
    extra=0
    if x>y:
        d0=(x-y-1)%5+1
        p=(x-y-d0)//5
        assert (d0+3*r)%5==0
        extra=d0+5*p
    assert base+extra==max(x,y)
print('five-variable count identity PASS (201x201)')
