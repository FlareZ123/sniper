#!/usr/bin/env python3
"""Certify and encode the exact D-lattice residue group, no external packages."""
from generate import col, inverse, apply, LIMIT
from math import prod
import sys
L=4172636160
# HZ^7 contains the scaled pivot residues and LZ^7. R encodes the latter.
H=[[4172636160,0,0,0,0,502020288,1480974299],
   [0,2086318080,0,0,0,1092057120,1478432235],
   [0,0,4172636160,0,0,977961600,3464981695],
   [0,0,0,4172636160,0,570477600,1538972645],
   [0,0,0,0,4172636160,84756672,806646561],
   [0,0,0,0,0,3259872,2318281],
   [0,0,0,0,0,0,5]]
R=[[0]*7 for _ in range(7)]
for i,r in enumerate([1,2,1,1,1,1280,834527232]): R[i][i]=r
R[5][6]=1024
for i in range(7):
    for j in range(7):
        assert sum(H[i][k]*R[k][j] for k in range(7))%L==0
assert prod(H[i][i]*R[i][i] for i in range(7))==L**7
I=inverse(list(zip(*H)))
W=inverse([col('D',r) for r in range(1,8)])
weights=(1,113,65537,1777,31337,99991,23869)

def key(v):
    c=apply(I,v)
    assert all(x.denominator==1 for x in c),c
    c=list(map(int,c))
    return (c[1]%2,c[5]%256,(c[6]+3259872*c[5])%L)

T=sorted([('A',r) for r in range(1,LIMIT+1) if r!=3]+[('E',6),('E',7),('E',8)],key=lambda t:(t[1],t[0]))
print(L,len(T))
for t,r in T:
    c=apply(W,col(t,r));assert all((L*x).denominator==1 for x in c)
    v=[int(L*x)%L for x in c]
    p,x,z=key(v)
    print(t,r,p,x,z,sum(w*y for w,y in zip(weights,v))%L)
print('PASS H/R determinant, inclusion, and every reduced column; order',2*256*L,file=sys.stderr)
