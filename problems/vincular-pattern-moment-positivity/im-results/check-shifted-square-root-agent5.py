#!/usr/bin/env python3
"""Exact diagnostic for both-class loss-sensitive densities; theorem is analytic."""
from fractions import Fraction as Q
from math import comb, factorial
import sys

def moments(J, C):
    # v[h] indexed by zero-based last-value rank; entries are y-polynomials.
    v=[[1]+[0]*J]
    P=[[1]+[0]*J, v[0][:]]
    for n in range(2, 3*J+5):
        w=[[0]*(J+1) for _ in range(n)]
        for h,a in enumerate(v):
            for k in range(n):
                e=(h if h<k else 0) if C==1 else (k if k<=h else 0)
                for i,x in enumerate(a):
                    for z in range(min(e,J-i)+1):
                        w[k][i+z]+=x*comb(e,z)
        v=w
        P.append([sum(a[i] for a in v) for i in range(J+1)])
    return P

def rise(n,p):
    return factorial(n+p)//factorial(n)

def solve(A):
    A=[list(map(Q,row)) for row in A]
    m=len(A)
    for k in range(m):
        j=next(j for j in range(k,m) if A[j][k])
        A[k],A[j]=A[j],A[k]
        z=A[k][k]
        A[k]=[x/z for x in A[k]]
        for j in range(m):
            if j!=k:
                z=A[j][k]
                A[j]=[x-z*y for x,y in zip(A[j],A[k])]
    return [row[-1] for row in A]

def main(J):
    tests=0
    for C in (1,2):
        P=moments(J,C)
        for j in range(1,J+1):
            A=[[rise(n,p) for p in range(2*j+1)]+[Q(P[n][j],factorial(n))]
               for n in range(j,3*j+1)]
            b=solve(A)
            cj=Q(1,12**j*factorial(j))
            assert b[-1]==cj,(C,j,b[-1],cj)
            for l in range(2*j+1):
                assert abs(b[2*j-l])<=cj*comb(2*j,l)*(5000*j)**l
                tests+=1
            for n in range(3*j+1,len(P)):
                assert sum(b[p]*rise(n,p) for p in range(2*j+1))==Q(P[n][j],factorial(n))
                tests+=1
    print("PASS",tests,"exact density checks, j<=",J)
if __name__=="__main__":
    main(int(sys.argv[1]) if len(sys.argv)>1 else 6)
