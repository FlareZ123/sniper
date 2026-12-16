#!/usr/bin/env python3
"""Exact rational certificate for the seed in Agent24's threshold-range proof.
No external packages, numerical sampling, or floating-point sign tests.
"""
from fractions import Fraction as Q
from itertools import permutations, combinations
from math import prod

M = ((3, 6, 14, 36), (6, 14, 36, 98), (14, 36, 98, 276), (36, 98, 284, 842))
x = Q(1, 100000)

def parity(p):
    return (-1)**sum(p[i] > p[j] for i in range(len(p)) for j in range(i+1, len(p)))

def det(A):
    return sum(parity(p)*prod(A[i][p[i]] for i in range(len(A))) for p in permutations(range(len(A))))

def add(a,b): return (a[0]+b[0], a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    t=[u*v for u in a for v in b]
    return min(t),max(t)

def ilog(y):
    # Alternating Taylor expansion for 0<y<1. Even truncation is lower bound.
    assert 0<y<1
    lo = sum((-1)**(k+1)*y**k/k for k in range(1,13))
    return lo,lo+y**13/13

def idet(A):
    z=(Q(0),Q(0))
    for p in permutations(range(len(A))):
        y=(Q(1),Q(1))
        for i,j in enumerate(p): y=mul(y,A[i][j])
        z=add(z,y if parity(p)==1 else neg(y))
    return z

def mixed(A):
    return [[A[i+1][j+1]-A[i+1][j]-A[i][j+1]+A[i][j] for j in range(len(A[0])-1)] for i in range(len(A)-1)]

D=mixed(M)
D2=mixed([[ -Q(z*z,2) for z in row] for row in M])
coef4=sum(parity(p)*sum(D2[i][p[i]]*prod(D[j][p[j]] for j in range(3) if j!=i) for i in range(3)) for p in permutations(range(3)))
assert det(D)==0 and coef4==28584
for k in (1,2):
    assert all(det([[D[i][j] for j in J] for i in I])>0 for I in combinations(range(3),k) for J in combinations(range(3),k))
L=[[ilog(x*z) for z in row] for row in M]
K=[[add(sub(sub(L[i+1][j+1], L[i+1][j]), L[i][j+1]), L[i][j]) for j in range(3)] for i in range(3)]
checked=0
for k in range(1,4):
    for I in combinations(range(3),k):
        for J in combinations(range(3),k):
            bound=idet([[K[i][j] for j in J] for i in I])
            assert bound[0]>0,(I,J,bound)
            checked+=1
A=[[1+x*z for z in row] for row in M]
assert det(A)==0
sq=det([[z*z for z in row] for row in A])
assert sq<0
assert sq == 192*x**4*(8925644*x**4+21243270*x**3+16648278*x**2+4389311*x-1191)
assert all(M[i][j]==M[j+1][i-1] for i in range(1,4) for j in range(3))
print('PASS: 28584 exact log coefficient;',checked,'strict log-difference minors; det(A)=0; det(A^2)<0; shifted overlap symmetry.')
print('x =',x,'exact squared determinant =',sq)
