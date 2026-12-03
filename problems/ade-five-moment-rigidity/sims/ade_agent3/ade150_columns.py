#!/usr/bin/env python3
"""Exact A-binomial coordinates for rank-150 ADE classification."""
from fractions import Fraction as Q
from math import comb,factorial,lcm
N=150

def a(r):return [comb(r+1,2*j)*factorial(2*j)//factorial(j) if 2*j<=r+1 else 0 for j in range(7)]
def d(r):
    aa=a(r-1);return [sum(aa[i]*2**i*comb(i,j-i) for i in range((j+1)//2,j+1)) for j in range(7)]
def e(root,base):
    out=[1]+[root*base[j-1]//j for j in range(1,7)];assert all(j*out[j]==root*base[j-1] for j in range(1,7));return out

def v(r,f):
    log=[0]*7
    for j in range(1,7):log[j]=j*f[j]-sum(log[i]*f[j-i] for i in range(1,j))
    return [r]+log[1:]
def inv(a):
    n=len(a);b=[[Q(x) for x in row]+[Q(int(i==j)) for j in range(n)] for i,row in enumerate(a)]
    for i in range(n):
        p=next(j for j in range(i,n) if b[j][i]);b[i],b[p]=b[p],b[i]
        q=b[i][i];b[i]=[x/q for x in b[i]]
        for j in range(n):
            if i!=j:
                q=b[j][i];b[j]=[x-q*y for x,y in zip(b[j],b[i])]
    return [row[n:] for row in b]
P=inv(list(map(list,zip(*(v(r,a(r)) for r in range(1,8))))))
def apply(M,w):return [sum(x*y for x,y in zip(row,w)) for row in M]
def coord(r,f):
    p=apply(P,v(r,f));return [sum(comb(i,j)*p[i-1] for i in range(j,8)) for j in range(1,8)]
for r in range(1,N+1):assert coord(r,a(r))==[comb(r,j) for j in range(1,8)]
E6=e(72,a(5));E7=e(126,d(6));E8=e(240,E7)
rows=sorted([(r,0,coord(r,d(r))) for r in range(4,N+1)]+[(r,1,coord(r,f)) for r,f in [(6,E6),(7,E7),(8,E8)]])
L=lcm(*(x.denominator for _,_,b in rows for x in b));assert L==1018710
raw=[[int(L*x) for x in b] for _,_,b in rows];assert all(Q(w)==L*x for (_,_,b),z in zip(rows,raw) for x,w in zip(b,z))
base=raw[0];k=pow(base[-1],-1,L);G=[(x*k)%L for x in base];assert G[-1]==1
print(N,L,len(rows))
for (r,e,b),z in zip(rows,raw):
    t=z[-1]%L
    assert all(x%L==t*g%L for x,g in zip(z,G)) and z[0]==L*r
    print(r,e,t,*z)
