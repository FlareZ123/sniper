#!/usr/bin/env python3
"""Exact finite regression for residue-one population theorem. Not a geometric proof."""
from itertools import product, combinations_with_replacement
from math import isqrt
from random import Random

def area(x,y,c,p):
    return 2*x*y-c*c-p*p

def C(g,i,j):
    return g(i+1,j)+g(i,j+1)-g(i+1,j+1)-g(i,j)

def K(g,i,j):
    x=g(i-1,j)+g(i+1,j)-2*g(i,j)
    y=g(i,j-1)+g(i,j+1)-2*g(i,j)
    return area(x,y,C(g,i,j),C(g,i-1,j-1))

for x,y,c,p in product(range(-4,5),repeat=4):
    a=area(x,y,c,p)%4
    assert a==area(x%2,y%2,c%2,p%2)%4
    lengths=(x-p,y-c,c,x-c,y-p,p)
    if a==1:
        assert x%2==y%2==1 and (c+p)%2==1
        assert all((lengths[i]+lengths[(i+1)%6])%2==1 for i in range(6))
    if a in (1,2):
        for i in range(6):
            if lengths[i]%2==0: assert lengths[i-1]%2==lengths[(i+1)%6]%2==1
    if y%2==0: assert area(x,y,c,0)%4 not in (1,2)
print('area identities:',9**4)

pairs=0
for x,y,c,u,v in product(range(4),repeat=5):
    if area(x,y,c,0)%4==1:
        assert area(u,y-c,v,0)%4 not in (1,2)
        pairs+=1
print('boundary pairs with first residue one:',pairs)

# The area stencil modulo four depends only on potential parities.
nb=((0,0),(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1))
for tri in (((0,0),(0,1),(-1,0)),((0,0),(0,-1),(1,0))):
    support=sorted({(i+a,j+b) for i,j in tri for a,b in nb})
    for bits in product(range(2),repeat=len(support)):
        d=dict(zip(support,bits)); g=lambda i,j:d[i,j]
        vals=[K(g,i,j)%4 for i,j in tri]
        assert vals!=[1,1,1]
    print('elementary triangle:',tri,'support',len(support),'assignments',2**len(support))

# Exact algebraic parity pattern of clean density 2/3 (not a tiling).
g=lambda i,j:int((i+j)%3!=0)
vals=[K(g,i,j)%4 for i,j in product(range(3),repeat=2)]
assert vals.count(1)==6 and vals.count(2)==3
print('period-three parity witness:',vals)

# Triple 120-degree vertex: an odd cycle of pairwise unequal parities.
for a,b,c in product(range(2),repeat=3):
    assert not all((u+v)%2==1 for u,v in ((a,b),(b,c),(c,a)))

# Full chord geometry. The six side normals are in cyclic order.
normal=((0,1),(1,1),(1,0),(0,-1),(-1,-1),(-1,0))
chord_pairs=0;cap_triples=0
for n in range(2,41):
    for i in range(6):
        a,b=normal[i]; c,d=normal[(i+1)%6]
        det=a*d-b*c
        assert abs(det)==1
        for s,t in product(range(1,n),repeat=2):
            x=(s*d-b*t)//det; y=(a*t-s*c)//det
            assert max(abs(x),abs(y),abs(x+y))<n
            chord_pairs+=1
        c,d=normal[(i+2)%6];det=a*d-b*c
        assert abs(det)==1
        for s,t in product(range(1,n),repeat=2):
            x=(s*d-b*t)//det; y=(a*t-s*c)//det
            assert (max(abs(x),abs(y),abs(x+y))<=n)==(s+t<=n)
            chord_pairs+=1
    for s in range(1,n):
        v=[(-n,s),(n-s,s),(0,n),(-n,n)]
        cap=sum(x*v1-u*y for (x,y),(u,v1) in zip(v,v[1:]+v[:1]))
        assert cap==(2*n-s)**2-n*n
        if n%2==s%2==1: assert cap%4==0
    for z3,z2,z1 in combinations_with_replacement(range(n+1,2*n),3):
        if z1+z2>3*n: continue
        masses=[z*z-n*n for z in (z1,z2,z3)]
        center=6*n*n-sum(masses)
        assert center-min(masses)>=n*n
        cap_triples+=1
print('full-chord intersection pairs:',chord_pairs,'three-cap cases:',cap_triples)

# Exact square-root elimination for the population inequality.
rng=Random(13720261215)
for _ in range(100000):
    r=rng.randrange(1,10**9);t=rng.randrange(r+1)
    S=rng.randrange(isqrt(625*r)//2+1)
    assert 4*S*S<=625*r
    assert 8*S<=4*r+625
    if r<=3*t+S+4: assert r<=6*t+164
print('100000 exact population-bound checks passed')
