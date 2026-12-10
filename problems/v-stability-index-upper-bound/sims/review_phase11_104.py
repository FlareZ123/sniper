#!/usr/bin/env python3
"""Independent capacity and irreducibility check of A33's exact obstruction."""
from itertools import product
d=4224
u=(33,1430,2761)
v=(2340,1560,324)
a=(48647,557051,1055185)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mono(s,t):return tuple(s*x+t*y for x,y in zip(u,v))
def cap(a):
    best=-1
    for s,t in product(range(384),range(352)):
        z=sub(a,mono(s,t))
        if min(z)>=0:best=max(best,s+t+sum(x//d for x in z))
    return best
e=[tuple(int(i==j) for i in range(3)) for j in range(3)]
assert cap(a)==392
assert all(cap(add(a,b))==393 for b in e)
assert all(cap(add(a,b))>=394 for b in [tuple(d*x for x in b) for b in e]+[u,v])
for i in range(33):
    j=32-i
    assert mono(12*i,11*j)==tuple(d*x for x in (3+6*j,130,27+7*i))
z=mono(383,10)
for s,t in product(range(384),range(352)):
    if s+t<393:
        w=sub(z,mono(s,t))
        assert min(w)<0 or any(x%d for x in w)
print("A33 independent capacity/reduction PASS")
