#!/usr/bin/env python3
"""Literal finite checks of the separable cross-transversal theorem (not proof)."""
from itertools import product
from math import prod
from random import Random

rng = Random(91081207)

def check(n, m, A, T, box):
    N = tuple(a*b for a,b in zip(n,m))
    D = {tuple((a-b)%v for a,b,v in zip(x,y,N)) for x in A for y in T}
    target = prod(2*a-1 if b>1 else a for a,b in zip(n,m))
    assert len(D)>=target, (n,m,A,T,len(D),target)
    if len(D)==target:
        projections = [set(y[i] for y in T) for i in range(len(n))]
        assert all(len(s)==a for s,a in zip(projections,n))
        if box:
            assert all(any(s=={(k+j)%v for j in range(a)} for k in range(v)) for s,a,v in zip(projections,n,N))
        for i in range(len(n)):
            assert len({d[i] for d in D})==(2*n[i]-1 if m[i]>1 else n[i])
    return len(D)==target

def box_exhaust(n,m):
    Q=list(product(*(range(a) for a in n)))
    H=list(product(*(range(b) for b in m)))
    eq=0
    for g in product(H,repeat=len(Q)):
        T=[tuple(xi+ni*gi for xi,ni,gi in zip(x,n,h)) for x,h in zip(Q,g)]
        eq+=check(n,m,Q,T,True)
    expected=prod(a*b if b>1 else 1 for a,b in zip(n,m))
    assert eq==expected,(n,m,eq,expected)
    print('exhaustive',n,m,'sections',len(H)**len(Q),'equal',eq)

def random_cases(n,m,box,count):
    Q=list(product(*(range(a) for a in n)))
    eq=0
    for _ in range(count):
        A=Q if box else list(product(*[[j+a*rng.randrange(b) for j in range(a)] for a,b in zip(n,m)]))
        T=[tuple(xi+ni*rng.randrange(mi) for xi,ni,mi in zip(x,n,m)) for x in Q]
        eq+=check(n,m,A,T,box)
    print('random',n,m,'box',box,'sections',count,'equal',eq)

if __name__=='__main__':
    box_exhaust((2,2),(2,2))
    box_exhaust((2,2),(2,3))
    box_exhaust((2,2,1),(2,2,2))
    box_exhaust((2,3),(2,1))
    for n,m,box in [((3,3),(3,3),False),((2,3),(4,9),False),((4,2),(2,3),True),((2,3,2),(2,2,1),True),((3,2),(3,2),False),((2,2,2,2),(2,2,2,2),True),((3,4),(2,2),True)]:
        random_cases(n,m,box,500)
    print('PASS')
