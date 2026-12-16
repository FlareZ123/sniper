#!/usr/bin/env python3
"""Exact rational near-axis critical-degree certificates (stdlib only)."""
from fractions import Fraction as F
from math import comb

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):c[i+j]+=u*v
    return c

def power(a,s):
    b=[1]
    for _ in range(s):b=mul(b,a)
    return b

def axis_h(r):
    s=r-1;v=[0]*(2*s+1)
    for j in range(s+1):
        p=mul(power([1,2,1],j),power([-1,2,-1],s-j))
        for i,t in enumerate(p):v[i]+=t
    assert v[s]>0 and all(v[i]==v[-1-i] for i in range(len(v)))
    return {i-s:F(t,v[s]) for i,t in enumerate(v) if t}

def rho(r,j):return F(comb(2*r,r-abs(j)),comb(2*r,r)) if abs(j)<=r else F(0)
def transpose(A):return list(map(list,zip(*A)))
def matmul(A,B):
    BT=transpose(B)
    return [[sum(x*y for x,y in zip(a,b) if x and y) for b in BT] for a in A]

def scaled_ldl_inverse(A):
    n=len(A);L=[[F(int(i==j)) for j in range(n)] for i in range(n)];D=[]
    for i in range(n):
        d=A[i][i]-sum(L[i][l]**2*D[l] for l in range(i));assert d>0;D.append(d)
        for j in range(i+1,n):
            L[j][i]=(A[j][i]-sum(L[j][l]*L[i][l]*D[l] for l in range(i)))/d
    P=[[F(int(i==j)) for j in range(n)] for i in range(n)]
    for i in range(n):
        for j in range(i):P[i][j]=-sum(L[i][l]*P[l][j] for l in range(j,i))
    for i in range(n):
        d=D[i];s=F(1)
        while d<1:d*=4;s*=2
        while d>=4:d/=4;s/=2
        D[i]=d;P[i]=[x*s for x in P[i]]
    return P,D

def certificate(r,N):
    k=2*r-1;n=k+1;h=axis_h(r)
    def R(l):return [[rho(r,l)*h.get(i-j-l,F(0))/rho(k,i-j) for j in range(n)] for i in range(n)]
    A=[[sum(rho(r,l)*h.get(i-j-l,F(0))/rho(k,i-j) for l in range(-r,r+1) if l%2==0) for j in range(n)] for i in range(n)]
    P,D=scaled_ldl_inverse(A);PT=transpose(P)
    assert matmul(matmul(P,A),PT)==[[D[i] if i==j else 0 for j in range(n)] for i in range(n)]
    assert all(1<=d<4 for d in D)
    row=[F(0)]*n
    for l in range(2,r+1):
        B=matmul(matmul(P,R(l)),PT);BT=transpose(B);c=l*l//4
        for i in range(n):row[i]+=c*sum(abs(B[i][j])+abs(BT[i][j]) for j in range(n))
    assert all(N*d>v for d,v in zip(D,row))
    return n

if __name__=='__main__':
    total=0
    for r,N in [(10,35000),(11,100000),(12,260000),(13,950000),(14,2500000),(15,7500000)]:
        total+=certificate(r,N);print(r,N,'PASS',flush=True)
    assert total==150
    print('PASS 150 exact strict row inequalities')
