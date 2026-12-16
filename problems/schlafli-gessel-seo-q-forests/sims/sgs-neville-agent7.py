#!/usr/bin/env python3
"""Exact rational dual-number regression for the q-SGS first boundary band."""
from fractions import Fraction as F
from itertools import permutations
from math import prod

Z=(F(0),F(0)); O=(F(1),F(0))
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def mul(a,b): return (a[0]*b[0],a[0]*b[1]+a[1]*b[0])
def div(a,b): return (a[0]/b[0],(a[1]*b[0]-a[0]*b[1])/b[0]**2)
def qm(q,n): return sum((q**i for i in range(n)),F(0))
def original_normalized(q,y,a,N):
    rows=[[Z]*(N+1) for _ in range(N+1)]; rows[0][0]=O
    for n in range(1,N+1):
        p=[Z,O]
        for i in range(1,n):
            v=(q**(-i)*(y+a*qm(q,i)), qm(q,n-i))
            z=[Z]*(len(p)+1)
            for k,c in enumerate(p):
                z[k]=add(z[k],mul(c,v));z[k+1]=add(z[k+1],c)
            p=z
        rows[n][:len(p)]=p
    return rows

def det(M):
    n=len(M);out=Z
    for p in permutations(range(n)):
        t=O
        for i,j in enumerate(p):t=mul(t,M[i][j])
        if sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))%2:out=sub(out,t)
        else:out=add(out,t)
    return out

def expected(q,y,a,n,j):
    k=n-j; c=q**(-k)*(y+a*qm(q,k))
    A=lambda i:q*(y+a*qm(q,i-1))/(y+a*qm(q,i))
    return (c,(y+a*qm(q,k))*sum((A(i)**(j-1)/(y+a*qm(q,i)) for i in range(1,k+1)),F(0)))

def main():
    count=solids=0
    for q in map(F,['1/2','1','3/2','2','3']):
        for y,a in [(F(0),F(2)),(F(1),F(0)),(F(3,2),F(2,3))]:
            N=12;R=original_normalized(q,y,a,N);A=[row[:] for row in R]
            for j in range(1,N):
                for n in range(N,j,-1):
                    m=div(A[n][j],A[n-1][j]);assert m==expected(q,y,a,n,j),(q,y,a,n,j,m)
                    assert m[0]>0 and m[1]>=0;count+=1
                    for h in range(j,N+1):A[n][h]=sub(A[n][h],mul(m,A[n-1][h]))
            assert all(A[n][j]==(O if n==j else Z) for n in range(N+1) for j in range(N+1))
            for m in range(1,6):
                for k in range(0,5):
                    actual=det([[R[k+i][j] for j in range(1,m+1)] for i in range(1,m+1)])
                    base=prod(q**(-i)*(y+a*qm(q,i)) for i in range(1,k+1))**m
                    logder=sum((sum(( (q*(y+a*qm(q,i-1))/(y+a*qm(q,i)))**(j-1)*qm(q,k+1-i)*q**i/(y+a*qm(q,i)) for i in range(1,k+1)),F(0)) for j in range(1,m+1)),F(0))
                    assert actual==(base,base*logder),(q,y,a,m,k,actual)
                    solids+=1
    print(f'PASS {count} exact multipliers; {solids} independent signed-permutation solid-minor formulas')
if __name__=='__main__':main()
