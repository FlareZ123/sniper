#!/usr/bin/env python3
"""Exact replay of sparse determinant-minimal cores for all sufficiently large n."""
from fractions import Fraction as F

E1=[(0,1),(0,2),(0,3),(1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,5),(4,6)]
E2=[(0,3),(0,5),(1,2),(1,4),(1,6),(2,4),(2,6),(3,5),(3,6),(4,5),(4,6),(5,6)]
EP=[(0,1),(0,4),(1,4),(2,4),(2,5),(2,6),(3,4),(3,5)]
EM=[(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(1,6),(2,3),(2,4),(3,4),(5,6)]
U1=(0,0,1,1,1,1,0); V1=(1,0,1,1,1,0,0)
U2=(0,1,1,0,0,1,1); V2=(0,0,1,0,1,1,1)

def mat(edges):
    B=[[int(i==j) for j in range(7)] for i in range(7)]
    for i,j in edges:B[i][j]=B[j][i]=2
    return B

def inv(A):
    n=len(A)
    W=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for j in range(n):
        i=next(i for i in range(j,n) if W[i][j]);W[j],W[i]=W[i],W[j]
        d=W[j][j];W[j]=[x/d for x in W[j]]
        for i in range(n):
            if i!=j:
                d=W[i][j];W[i]=[x-d*y for x,y in zip(W[i],W[j])]
    K=[row[n:] for row in W]
    assert all(x.denominator==1 for row in K for x in row)
    return [[int(x) for x in row] for row in K]

def mv(A,v):return [sum(x*y for x,y in zip(row,v)) for row in A]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(A,B):return [[dot(row,col) for col in zip(*B)] for row in A]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]

B1,B2,BP,BM=map(mat,(E1,E2,EP,EM));K1,K2,KP,KM=map(inv,(B1,B2,BP,BM))
for B,K in zip((B1,B2,BP,BM),(K1,K2,KP,KM)):assert mul(B,K)==eye(7)
for K,u,v,b,t in ((K1,U1,V1,2,56),(K2,U2,V2,4,16)):
    assert dot(u,mv(K,u))==dot(v,mv(K,v))==0
    assert sum(mv(K,u))==2 and sum(mv(K,v))==b
    assert dot(u,mv(K,v))==-1
    assert 7-sum(map(sum,K))==t
assert 7-sum(map(sum,KP))==8
assert 7-sum(map(sum,KM))==-8

def digits(z):
    ds=[]
    while z:
        d=1+(z-1)%2;ds.append(d);z=(z-d)//2
    return ds[::-1]

def plan(n):
    cycle=n%8==5
    T=n-5 if cycle else 8*((n+3)//8)
    z=T//16;ds=digits(z)
    h=t=0
    for d in ds:
        t+=(56 if d==1 else 16)+8*h;h=2*h+2*d
    assert h==2*z
    assert t==16*z+40*ds.count(1)-16*ds.count(2)
    assert (T-t)%8==0
    pad=(T-t)//8
    m=7*(len(ds)+abs(pad))+5*cycle
    assert abs(pad)<=5*len(ds)+1
    assert m<n
    q=m-T-4*cycle
    delta=n-1-T-4*cycle
    assert (n-m)+q==1+delta
    target=0 if n%4==1 else 2 if n%2 else 1 if n%8 in (0,2) else 3
    assert abs(delta)==target
    return ds,pad,cycle,m,delta

for n in range(10000,30000):plan(n)
for n in [10**k+i for k in range(4,101) for i in range(8)]:plan(n)
for n in (10000,10001,10002,10003,10004,10005,10006,10007,65537):
    ds,pad,cycle,m,delta=plan(n)
    A=[];K=[];w=[]
    for d in ds:
        B,C,u,v=(B1,K1,U1,V1) if d==1 else (B2,K2,U2,V2)
        size=len(A)
        if size:
            kw=mv(K,w);cu=mv(C,u)
            assert dot(w,kw)==0
            X=[[2*x*y for y in u] for x in w];Y=[[-2*x*y for y in cu] for x in kw]
            A=[row+ext for row,ext in zip(A,X)]+[list(row)+brow for row,brow in zip(zip(*X),B)]
            K=[row+ext for row,ext in zip(K,Y)]+[list(row)+crow for row,crow in zip(zip(*Y),C)]
        else:A=[r[:] for r in B];K=[r[:] for r in C]
        w=[0]*size+list(v)
    assert mul(A,K)==eye(len(A))
    assert max(sum(x!=0 for x in row)-1 for row in A)<=13
    q=sum(map(sum,K))+(7-8 if pad>0 else 7+8)*abs(pad)+int(cycle)
    assert q+n-m==1+delta
    print(n,m,delta,'chain inverse OK')
print('All exact digit, determinant, and matrix checks passed.')
