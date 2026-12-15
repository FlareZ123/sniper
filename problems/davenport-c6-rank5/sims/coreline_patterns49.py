#!/usr/bin/env python3
"""Exhaustiveness of the 11 affine-line patterns and single-block quotient directions."""
from itertools import product
W=[0,2,4,6,9,11,13,15]
G=[x^1 for x in W[1:]]
assert G==[3,5,7,8,10,12,14]
perms=[]
for a,b,c in product(range(1,8),repeat=3):
    p=[0,a,b,a^b,c,a^c,b^c,a^b^c]
    if len(set(p))==8:perms.append(tuple(x-1 for x in p[1:]))
assert len(perms)==168
P=[];seen=set()
for t in product(range(3),repeat=7):
    if t in seen or len(set(t))==1:continue
    orb={tuple((a*t[j]+b)%3 for j in p) for p in perms for a in [1,2] for b in range(3)}
    seen.update(orb);P.append((''.join(map(str,t)),len(orb)))
assert P==[('0000001',42),('0000011',126),('0000012',126),('0000111',168),('0000112',504),('0001111',42),('0001112',168),('0001122',126),('0010120',126),('0010121',252),('0010122',504)]
assert len(seen)==2184
print('all 2184 nonconstant patterns, 11 orbits verified')
# For a ternary-zero singleton of binary type b, quotient rank four.
# The length-26 atom has family B, odd support all 12 points outside a 2-space.
import sys
orbits=[int(line.split()[0],16) for line in open(sys.argv[1]) if line.strip()]
assert len(orbits)==36
def proj(x,b):
    k=b.bit_length()-1
    if x>>k&1:x^=b
    return (x&((1<<k)-1))|((x>>(k+1))<<k)
total=0
for O in orbits:
    good=[]
    for b in range(1,32):
        if not O>>b&1:continue
        odd=0
        for g in range(1,32):
            if g!=b and O>>g&1:odd^=1<<proj(g,b)
        if odd.bit_count()!=12 or odd&1:continue
        missing=[g for g in range(1,16) if not odd>>g&1]
        if len(missing)==3 and missing[0]^missing[1]^missing[2]==0:good.append(b)
    if good:print(f'{O:08x}:',*good);total+=1
print('orbits allowing ternary-zero singleton after quotient:',total)
assert total==14
