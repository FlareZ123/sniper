#!/usr/bin/env python3
"""Exact integer replay of the bounded-degree unimodular chain construction."""
EDGES=[(0,4),(0,5),(1,2),(1,3),(1,4),(2,3),(2,4),(4,5)]
U=[1,0,1,0,1,1];V=[1,1,0,0,1,1]
C=[[-7,4,4,-16,10,-6],[4,-3,-2,10,-6,4],[4,-2,-3,10,-6,4],[-16,10,10,-39,24,-16],[10,-6,-6,24,-15,10],[-6,4,4,-16,10,-7]]
B=[[int(i==j) for j in range(6)] for i in range(6)]
for i,j in EDGES:B[i][j]=B[j][i]=2
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def mul(A,B):return [[dot(row,col) for col in zip(*B)] for row in A]
def mv(A,v):return [dot(row,v) for row in A]
def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
assert mul(B,C)==eye(6)
assert dot(U,mv(C,U))==dot(V,mv(C,V))==0
assert sum(mv(C,U))==sum(mv(C,V))==2
assert dot(U,mv(C,V))==1
assert sum(map(sum,C))==-18
A,K=B,C
h,q=2,-18
for k in range(1,13):
    m=6*k
    assert mul(A,K)==eye(m)
    w=[0]*(m-6)+V;kw=mv(K,w)
    assert dot(w,kw)==0
    assert sum(kw)==h and sum(map(sum,K))==q
    assert 3*h==2+4*(-2)**(k-1)
    assert 9*q==-210*k+16+32*(-2)**(k-1)
    assert max(sum(x!=0 for x in row)-1 for row in A)<=12
    if k%2==0:
        N=1-q;z=mv(K,[1]*m)
        assert N+sum(z)==1 and mv(A,z)==[1]*m
        print(f'k={k}, core={m}, q={q}, order={N+m}, nullity=1')
    if k==12:break
    cu=mv(C,U)
    X=[[2*x*y for y in U] for x in w]
    Y=[[-2*x*y for y in cu] for x in kw]
    A=[row+ext for row,ext in zip(A,X)]+[list(row)+brow for row,brow in zip(zip(*X),B)]
    K=[row+ext for row,ext in zip(K,Y)]+[list(row)+crow for row,crow in zip(zip(*Y),C)]
    q,h=q-18-8*h,2-2*h
print('All exact checks passed.')
