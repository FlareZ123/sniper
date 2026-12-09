#!/usr/bin/env python3
"""Exact certificate for two connected equitable-layer lifts."""
from fractions import Fraction
from itertools import product
E=[(0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4),(3,5),(5,6)]
Nplus={(1,5),(2,3),(2,5)}
Nzero=Nplus|{(3,4),(3,5)}
q=[-1,1,1,-1,2,-1,1]
r=[-1,1,-1,1,0,-1,1]

def matrix(negative):
    A=[[int(i==j) for j in range(7)] for i in range(7)]
    for i,j in E:A[i][j]=A[j][i]= -1 if (i,j) in negative else 1
    return A

def mv(A,x): return [sum(a*b for a,b in zip(row,x)) for row in A]

def rank(A):
    B=[list(map(Fraction,row)) for row in A]
    i=0
    for j in range(len(B[0])):
        k=next((k for k in range(i,len(B)) if B[k][j]),None)
        if k is None:continue
        B[i],B[k]=B[k],B[i]
        p=B[i][j];B[i]=[x/p for x in B[i]]
        for k in range(i+1,len(B)):
            p=B[k][j]
            if p:B[k]=[x-p*y for x,y in zip(B[k],B[i])]
        i+=1
    return i

def lift(negative):
    G=[set() for _ in range(14)]
    for u,v in E:
        for i in (0,1):
            a,b=2*u+i,2*v+(i^((u,v) in negative))
            G[a].add(b);G[b].add(a)
    seen={0};stack=[0]
    while stack:
        u=stack.pop()
        for v in G[u]-seen:seen.add(v);stack.append(v)
    assert len(seen)==14
    assert all(len({w for w in G[2*v+i] if w//2==u})==int(tuple(sorted((u,v))) in E) for u,v in product(range(7),repeat=2) for i in (0,1))
    return G

def brute(G):
    best=0
    for x in product((-1,0,1),repeat=14):
        w=sum(x)
        if w>best and all(x[i]+sum(x[j] for j in G[i])==0 for i in range(14)):best=w
    return best

M=matrix(set());assert rank(M)==6 and mv(M,q)==[0]*7 and sum(q)==2
assert mv(matrix(Nplus),r)==[0]*7
assert rank(matrix(Nzero))==7
Gplus,Gzero=lift(Nplus),lift(Nzero)
x=[v for a,b in zip(q,r) for v in ((a+b)//2,(a-b)//2)]
assert all((a+b)%2==0 for a,b in zip(q,r))
assert all(v in (-1,0,1) for v in x) and sum(x)==2
assert all(x[i]+sum(x[j] for j in Gplus[i])==0 for i in range(14))
assert brute(Gplus)==2 and brute(Gzero)==0
print("same equitable data; both connected; exact ranks 6 and 7; BDF maxima 2 and 0")
