#!/usr/bin/env python3
"""Orbit census of the surviving weight-six supports in hypercontract49 output."""
from itertools import product
from functools import reduce
from operator import xor
import sys
S={int(l.split()[1],16) for l in open(sys.argv[1]) if len(l.split())==2 and l.startswith('six ')}
assert len(S)==20820
def mk(c):return [reduce(xor,[c[i] for i in range(5) if g>>i&1],0) for g in range(32)]
perms=[mk([2,1,4,8,16]),mk([1,3,4,8,16])]
for i in range(2,5):
    c=[1,2,4,8,16];c[i]^=1;perms.append(mk(c));c[i]^=3;perms.append(mk(c))
for a,b,c in product(range(1,8),repeat=3):
    if a^b^c==7 and len({0,a,b,c,a^b,a^c,b^c,a^b^c})==8:perms.append(mk([1,2,4*a,4*b,4*c]))
assert all(set(p[1:28])==set(range(1,28)) for p in perms)
def tr(s,p):return sum(1<<p[g] for g in range(1,28) if s>>g&1)
reps=[]
while S:
    s=min(S);orb={s};q=[s]
    for u in q:
        for p in perms:
            v=tr(u,p)
            if v not in orb:orb.add(v);q.append(v)
    assert orb<=S
    S-=orb;reps.append((s,len(orb)))
assert len(reps)==18
for s,n in reps:print(f'{s:08x} {n}')
