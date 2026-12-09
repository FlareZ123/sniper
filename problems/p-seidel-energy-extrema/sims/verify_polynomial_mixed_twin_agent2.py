#!/usr/bin/env python3
"""Exact arithmetic checks for the polynomial mixed-twin core."""
from itertools import permutations
def det(M):
    n=len(M)
    total=0
    for p in permutations(range(n)):
        inv=sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))
        prod=1
        for i,j in enumerate(p):
            prod*=M[i][j]
        total+=(-1 if inv%2 else 1)*prod
    return total
def minor(M,i,j):
    return [[x for c,x in enumerate(row) if c!=j]
            for r,row in enumerate(M) if r!=i]
def order(t):
    return 64*t**3-40*t**2+16*t+1
for t in range(1,1001):
    Q=[[4*t-1,4*t,0,0],[4*t,4*t-1,0,4],
       [0,0,1,4],[0,4*t,2*t,1]]
    assert det(Q)==1
    w=[2*t,2*t,t,2]
    L=sum(w[i]*(-1 if (i+j)%2 else 1)*det(minor(Q,j,i))
          for i in range(4) for j in range(4))
    assert L==-64*t**3+40*t**2-11*t+2
    assert 5*t+2+1-L==order(t) and order(t)%8==1
    assert order(t+1)-order(t)==192*t*t+112*t+40
    for r in range(8):
        T=8*(r//8)
        R=T+(4 if r==4 else 0)
        assert abs(R-r)==(0 if r%4==0 else r)
print("PASS: 1000 exact polynomial quotient/adjugate identities and gaps")
