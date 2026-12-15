#!/usr/bin/env python3
"""Exact affine F3 core coordinate rowspaces, binary Fano GL(3,2) orbits."""
from itertools import combinations, product
from math import prod
W=[0,2,4,6,9,11,13,15]
G=[x^1 for x in W[1:]]
assert G==[3,5,7,8,10,12,14]
perms=[]
for a,b,c in product(range(1,8),repeat=3):
    p=[0,a,b,a^b,c,a^c,b^c,a^b^c]
    if len(set(p))==8:perms.append(tuple(x-1 for x in p[1:]))
assert len(perms)==168

def rref(A):
    A=[list(row) for row in A]; n=len(A[0]); k=0
    for j in range(n):
        t=next((i for i in range(k,len(A)) if A[i][j]),None)
        if t is None:continue
        A[t],A[k]=A[k],A[t]; a=A[k][j]
        if a==2:A[k]=[2*x%3 for x in A[k]]
        for i in range(len(A)):
            if i==k:continue
            v=A[i][j]
            if v:A[i]=[(x-v*y)%3 for x,y in zip(A[i],A[k])]
        k+=1
    assert k==len(A)
    return tuple(tuple(row) for row in A)

def rowspaces(s):
    for piv in combinations(range(6),s):
        base=[[0]*6 for _ in range(s)]
        for i,j in enumerate(piv):base[i][j]=1
        free=[(i,j) for i in range(s) for j in range(piv[i]+1,6) if j not in piv]
        for vals in product(range(3),repeat=len(free)):
            A=[row[:] for row in base]
            for (i,j),v in zip(free,vals):A[i][j]=v
            yield tuple(tuple(row) for row in A)

def orbit(A):
    M=[(0,)+row for row in A]
    return {rref([[(row[p[j]]-row[p[0]])%3 for j in range(1,7)] for row in M]) for p in perms}

def encode(A):
    M=[(0,)+row for row in A]
    return [1+sum((3**(i+1))*row[j] for i,row in enumerate(M)) for j in range(7)]

if __name__=='__main__':
    import sys
    for s in (2,3,4):
        S=set(rowspaces(s)); N=len(S)
        expected=prod(3**(6-i)-1 for i in range(s))//prod(3**(s-i)-1 for i in range(s))
        assert N==expected
        n=0
        while S:
            A=min(S); O=orbit(A);assert O<=S
            S.difference_update(O);n+=1
            print(s+1,len(O),*encode(A))
        assert n=={2:111,3:294,4:111}[s]
        print(f'rank {s+1}: {N} rowspaces, {n} orbits',file=sys.stderr)
