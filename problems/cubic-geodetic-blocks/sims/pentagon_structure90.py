#!/usr/bin/env python3
"""Local table and synchronization checks for the ordinary-vertex obstruction.
Run beside pentagon_factor90.py.  No ambient graph order is enumerated.
"""
from itertools import product
import pentagon_factor90 as base

V=range(5)
for i in V:
    for t in base.triples(base.M,('C',i)):
        m={(b,d) for b,d,_ in t}
        if (('C',i),-1) in m:
            assert all(b==('C',i) or b==('A',0) for b,d in m)
        else:
            assert m=={(('G',i),-1),(('G',(i+1)%5),-1),(('D',(i+3)%5),0)}
for t in base.triples(base.M,('A',0)):
    m=[(b,d) for b,d,_ in t]
    if (('A',0),-1) not in m:
        assert all(d==-1 for b,d in m)
        assert sorted(b[0] for b,d in m)==['C','C','D']
S={s:v for s,v in base.S.items() if s[0]!='A'}
M=base.moves(S)
for i in V:
    for t in base.triples(M,('D',i)):
        m={(b,d) for b,d,_ in t}
        if (('D',i),-1) in m:
            assert all(b==('D',i) for b,d in m)
        elif (('C',(i+2)%5),0) in m:
            assert (('G',i),-1) in m
            assert any((('D',i),d) in m for d in [0,1])
        else:
            assert m=={(('G',i),-1),(('D',(i+2)%5),0),(('D',(i+3)%5),0)}

# Global propagation of the reflected arm-column constraints.  The proof
# uses these implications symbolically for arbitrary column count.
for row in product([0,1],repeat=10):
    E,F=row[:5],row[5:]
    if all(E[i] or not F[(i+j)%5] for i in V for j in [2,3]) and all(F[i] or not E[(i+j)%5] for i in V for j in [1,4]):
        assert len(set(row))==1
# Relative profiles of a pentagon joined by a D-permutation to P,
# in the four-vertex path x2,p2,p3,x3 in the mixed-pair argument.
for a,b in product(V,repeat=2):
    if base.dist(a,b)!=2: continue
    for r in V:
        f=(base.dist(r,a)-1, int(r!=a), int(r!=b),base.dist(r,b)-1)
        assert len(set(f))!=1
print('PASS: C/A/D local stars, 1024 reflected columns, and D-permutation path-profile obstruction')
