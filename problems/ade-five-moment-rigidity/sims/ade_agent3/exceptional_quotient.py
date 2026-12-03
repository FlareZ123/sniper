#!/usr/bin/env python3
"""Exact scaled formal-D coordinates, full and exceptional-annihilating keys."""
from fractions import Fraction as Q
from math import comb, factorial, lcm, prod
N=149
K=109
L=4172636160
C=3259872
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

def a(r): return [comb(r+1, 2*j)*factorial(2*j)//factorial(j) if 2*j<=r+1 else 0 for j in range(7)]
def d(r):
    base=a(r-1)
    return [sum(base[i]*2**i*comb(i,j-i) for i in range((j+1)//2,j+1)) for j in range(7)]
def e(root,base):
    out=[1]+[root*base[j-1]//j for j in range(1,7)]
    assert all(j*out[j]==root*base[j-1] for j in range(1,7));return out

def v(r,f):
    log=[0]*7
    for j in range(1,7): log[j]=j*f[j]-sum(log[i]*f[j-i] for i in range(1,j))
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
def apply(M,w):return [sum(x*y for x,y in zip(row,w)) for row in M]
PD=inv(list(map(list,zip(*(v(r,d(r)) for r in range(1,8))))))
PA=inv(list(map(list,zip(*(v(r,a(r)) for r in range(1,8))))))
HI=inv(H)
assert v(2,d(2))==[2*x for x in v(1,a(1))]
assert v(3,d(3))==v(3,a(3))
def binomcoords(p):return [sum(comb(i,j)*p[i-1] for i in range(j,8)) for j in range(1,8)]
for r in range(1,N+1):
    assert binomcoords(apply(PD,v(r,d(r))))==[comb(r,j) for j in range(1,8)]
    assert binomcoords(apply(PA,v(r,a(r))))==[comb(r,j) for j in range(1,8)]
E6=e(72,a(5));E7=e(126,d(6));E8=e(240,E7)
assert (12+19*C)%3072==2988 and L%3072==0

def get(r,f):
    p=apply(PD,v(r,f));u=[L*x for x in p];assert all(x.denominator==1 for x in u)
    c=apply(HI,[int(x)%L for x in u]);assert all(x.denominator==1 for x in c);c=list(map(int,c))
    p,x,z=c[1]%2,c[5]%256,(c[6]+C*c[5])%L
    q=(x%8,(2988*x+1536*p-19*z)%3072)
    b=[L*x for x in binomcoords(apply(PD,v(r,f)))];assert all(x.denominator==1 for x in b) and b[0]==L*r
    return p,x,z,*q,*map(int,b)
# Check the full key on every relation column; equality of keys is equivalence modulo L.
for j in range(7):
    c=[R[i][j] for i in range(7)]
    assert (c[1]%2,c[5]%256,(c[6]+C*c[5])%L)==(0,0,0)
# Any kernel element reduced by the last two relation columns is zero there;
# if c6 in [0,L/5), c5 in [0,1280), c5=256*k then z=c6+(L/5)*k in [0,L).
assert C*256==L//5 and C*1280==L
print(N,K,L)
for r in range(1,K+1):
    p=get(r,a(r));print(r,*p)
for r,f in [(6,E6),(7,E7),(8,E8)]:
    p=get(r,f);assert p[3:5]==(0,0);print(r,*p)
