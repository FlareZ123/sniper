#!/usr/bin/env python3
"""Literal certificates and finite diagnostic for the analytic layer lemma."""
from math import gcd
from functools import reduce

H={0,2,3,4,7,11,12,14}
ROWS=[
([0,2,3],[11,12,14],(6,16,16,6,16,6,0)),
([11,12,14],[0,2,3,4],(6,16,18,8,17,7,0)),
([0,2,3,7],[7,11,12,14],(10,19,19,10,19,10,0)),
([7,11,12,14],[0,2,3,4,7],(10,19,20,12,19,11,1)),
([0,2,3,7,11],[3,7,11,12,14],(14,22,22,14,22,14,0)),
([3,7,11,12,14],[0,2,3,4,7,11],(14,22,23,16,22,15,1)),
([0,2,3,7,11,12],[2,3,7,11,12,14],(19,24,24,19,24,19,0)),
([2,3,7,11,12,14],[0,2,3,4,7,11,12],(19,24,25,21,24,20,1)),
]
def S(A,B):return {a+b for a in A for b in B}
def D(A,B):return {a-b for a in A for b in B}
assert (len(S(H,H)),len(D(H,H)),reduce(gcd,H))==(26,25,1)
checks=0
for q,(L,R,expected) in enumerate(ROWS,6):
    L,R=set(L),set(R)
    assert L and R and L<=H and R<=H and len(L)+len(R)==q
    counts=(len(S(L,L)),len(S(L,H)),len(S(H,R)),len(S(R,R)),len(D(H,L)|D(R,H)),len(D(R,L)))
    c=sum(counts[:4])-2*sum(counts[4:])
    assert counts+(c,)==expected and c>=0
    for ell in range(1,21):
        prev=-1
        for M in (29,30,31,37,100,999,100003):
            A=L|{x+j*M for j in range(1,ell+1) for x in H}|{x+(ell+1)*M for x in R}
            assert len(A)==8*ell+q
            assert len(S(A,A))==(2*ell-1)*26+sum(counts[:4])
            assert len(D(A,A))==(2*ell-1)*25+2*sum(counts[4:])
            assert len(S(A,A))-len(D(A,A))==2*ell-1+c>0
            assert reduce(gcd,(x-min(A) for x in A))==1
            diameter=max(A)-min(A)
            assert diameter==(ell+1)*M+max(R)-min(L)>prev
            prev=diameter
            checks+=1
print(f"PASS: eight literal fringe certificates; {checks} layer/cardinality/diameter checks")
