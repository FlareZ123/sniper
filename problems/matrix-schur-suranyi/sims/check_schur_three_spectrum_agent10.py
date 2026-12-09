#!/usr/bin/env python3
"""Exact check of the spectral moment obstruction; not a matrix witness."""
from itertools import combinations, combinations_with_replacement, product
from fractions import Fraction
from math import prod

def det(M):
    if not M: return 1
    return sum((-1)**j * M[0][j] * det([row[:j] + row[j+1:] for row in M[1:]]) for j in range(len(M)))

def psd(M):
    n = len(M)
    return all(det([[M[i][j] for j in S] for i in S]) >= 0
               for k in range(1,n+1) for S in combinations(range(n),k))

# Exact coefficient replay of (6), using r=s^2 for rational square roots.
for i in range(1,51):
    s=Fraction(i,51); r=s*s
    p=(1-r)**2; q0=r**3*p; h=(r-r*s)**2/2
    assert (1-s**5)**2+p-2*h+q0-h+h == 2*(1-r)*(1-r**4)
    assert p-2*h >= 0
    assert (q0>=h) == (2*r*(1+s)**2>=1)
keys=list(combinations_with_replacement(range(3),3))
t=dict(zip(keys,[2**40,1023*1024,-1023,4096*1024,1024,4096*1024,2**40,-1023,1023,2**40]))
def T(i,j,k): return t[tuple(sorted((i,j,k)))]
P=[[sum(T(i,j,k) for k in range(3)) for j in range(3)] for i in range(3)]
assert all(x>=0 for row in P for x in row)
for i in range(3):
    for sign in [-1,1]:
        assert psd([[(P[i][j] if j==k else 0)+sign*T(i,j,k) for k in range(3)] for j in range(3)])
m=list(map(sum,P))
for sign in [-1,2]:
    assert psd([[(m[i] if i==j else 0)+sign*P[i][j] for j in range(3)] for i in range(3)])
for mask in range(8):
    I=[i for i in range(3) if mask>>i&1]
    ti=sum(T(i,j,k) for i,j,k in product(I,repeat=3))
    pi=sum(P[i][j] for i,j in product(I,repeat=2))
    mi=sum(m[i] for i in I)
    assert min(2*ti+pi,4*ti-2*pi+mi,ti-2*pi+mi)>=0
a=[0,1,16]
def f(x,y,z): return x**3*(x-y)*(x-z)+y**3*(y-z)*(y-x)+z**3*(z-x)*(z-y)
F=sum(T(i,j,k)*f(a[i],a[j],a[k]) for i,j,k in product(range(3),repeat=3))
assert F==-2931363
print("PASS: 50 rational identities, all pivot/global PSD principal minors, 24 subset inequalities; formal objective",F)
