#!/usr/bin/env python3
"""Exact finite identities for the 01324675 masked-switch exclusion."""
import itertools as I
from collections import Counter

N=8
RED=(0,1,2,3,4,5,6,7)
BLUE=(0,1,3,2,4,6,7,5)
A=(((0,7),(4,5),(5,6)),((0,5),(4,6),(5,7)))
B=(((1,2),(3,4)),((1,3),(2,4)))
COMMON=((0,1),(2,3),(6,7))
E=(0,7);F=(4,6)
PATHS=(
    ((0,1,2,3,4,5,7,6),(7,6,5,0,1,2,3,4)),
    ((0,1,3,2,4,5,7,6),(7,6,5,0,1,3,2,4)),
)

def edge(a,b):return tuple(sorted((a,b)))
def path_edges(word):return tuple(edge(a,b) for a,b in zip(word,word[1:]))
def cycle_edges(word):return path_edges(word+(word[0],))
def hamilton(es):
    assert len(es)==N and len(set(es))==N
    assert all(sum(v in e for e in es)==2 for v in range(N))
    seen={0}
    for _ in range(N):
        for e in es:
            if set(e)&seen:seen|=set(e)
    return seen==set(range(N))

def verify():
    assert Counter(COMMON+A[0]+B[0])==Counter(cycle_edges(RED))
    assert Counter(COMMON+A[1]+B[1])==Counter(cycle_edges(BLUE))
    for i,j in I.product((0,1),repeat=2):assert hamilton(COMMON+A[i]+B[j])
    bad=[]
    for part in (A,B):
        bad.extend((e,f) for e in part[0] for f in part[1] if not set(e)&set(f))
    assert bad==[(E,F)]
    for bit,(u,v) in enumerate(PATHS):
        assert len(u)==len(v)==N and set(u)==set(v)==set(range(N))
        assert (u[0],u[-1],v[0],v[-1])==(0,6,7,4)
        allowed=set(COMMON+A[0]+A[1]+B[bit])-{E,F}
        assert set(path_edges(u)+path_edges(v))<=allowed
        lhs=Counter(path_edges(u)+path_edges(v)+(E,F))
        rhs=Counter(COMMON*2+B[bit]*2+A[0]+A[1])
        assert lhs==rhs
    return 'PASS: four Hamilton side choices, one disjoint opposite pair, two exact masked Hamilton-path-pair identities'

if __name__=='__main__':print(verify())
