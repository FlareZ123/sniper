#!/usr/bin/env python3
"""Literal cyclic E=(0,0,5) mod-8 and collinear signed packing exclusions."""
from math import comb, prod
from central39_c7_c14_agent52 import incidence, feasible
from central39_elementary_packing_agent52 import incidence as elementary_incidence, H, LABELS, MODS

N=comb(78,39)
E=(0,0,5)
S=[(1,7,10,13,14,15,18,21,22,23,24),
   (2,3,4,11,14,15,16,17,18,20,23),
   (1,3,7,8,9,10,11,13,17,19,20)]
def transpose(a): return list(map(list,zip(*a)))

def cyclic():
    n=[3+E.count(i) for i in range(25)]
    assert len(set(S))==3 and {sum(n[i] for i in s) for s in S}=={33}
    assert {sum(i*n[i] for i in s)%25 for s in S}=={4}
    assert N==25*16*11*prod(p**e for p,e in MODS)
    assert (N//(25*16))%2==1
    ids,M=incidence(n)
    assert ids==list(range(25)) and all(a%2==0 for row in M for a in row)
    MT=transpose(M)
    H8=transpose([[a//2 for a in row]+[4] for row in M])
    for s in S[1:]:
        v=[int(i in s)-int(i in S[0]) for i in ids]
        for p,e in MODS+[(11,1)]:
            assert feasible(MT,v,p,e),(p,e,v)
        assert feasible(H8,v+[0],2,3),v
    assert 3>2 and 78-2*33>=39-33
    print('PASS cyclic (0,0,5): three 33-subsets in order-two coset')

def collinear():
    E=[(0,0),(1,0),(2,0)]
    b=[4,0,0,0,0,3,0,0,0,0,4,0,0,0,0,2,0,0,0,0,2,0,0,0,0]
    n=[b[i] if p else 3+E.count(h)-b[i] for i,h in enumerate(H) for p in (0,1)]
    blocks=[(2,28),(4,26),(6,24),(8,22),(12,18),(14,16),(32,48),(34,46),(36,44),(38,42)]
    assert sum(n)==78 and sum(b)==15 and min(n)>=0
    assert len(set(i for g in blocks for i in g))==20
    assert all(n[i]==3 for g in blocks for i in g)
    assert all(tuple(sum(n[i]*LABELS[i][j] for i in g)%q for j,q in enumerate((5,5,2)))==(1,0,0) for g in blocks)
    ids,DT=elementary_incidence(n)
    for g in blocks[1:]:
        v=[int(i in g)-int(i in blocks[0]) for i in ids]
        for p,e in MODS:
            assert feasible(DT,v,p,e),(g,p,e)
    assert comb(10,5)==252>88 and 78-2*30>=39-30
    print('PASS collinear: 252 distinct 30-subsets in order-88 coset')

if __name__=='__main__':
    cyclic()
    collinear()
