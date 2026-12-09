#!/usr/bin/env python3
"""Exact finite replay of the Pell-family determinant and inverse identities.

The infinite recurrence, spectrum, and asymptotic bounds are proved in
../im-results/pell-mixed-twin-crossover-agent2.md. This is not a numerical
spectral test and is not needed for the unbounded proof.
"""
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

def check():
    Z,u=3,1
    for _ in range(100):
        assert Z*Z-7*u*u==2 and Z%32==3 and u%32==1
        X,Y=(7*u+Z)//2,(u+Z)//2
        a,b,d=(X+1)//2,Y//2,(Z+1)//4
        Q=[[2*a-1,2*b,0,0],[2*a,2*b-1,0,2],
           [0,0,1,2],[0,2*b,2*d,1]]
        assert det(Q)==1
        assert (X+Y)*Z-2*X*Y==1
        weights=[a,b,d,1]
        # adj(Q)[i,j] is the cofactor of [j,i]
        L=sum(weights[i]*(-1 if (i+j)%2 else 1)*det(minor(Q,j,i))
              for i in range(4) for j in range(4))
        assert L==-8*a*b*d-4*a*b+10*a*d-3*a+6*b*d+b-3*d+1
        N=1-L
        n=N+a+b+d+1
        assert N>0 and n%8==1
        for delta in range(9):
            assert 1-(N+delta)-L==-delta
        Z,u=32257*Z+85344*u,12192*Z+32257*u
    print("PASS: 100 exact Pell quotient/adjugate identities, 900 determinant offsets")

if __name__=="__main__":
    check()
