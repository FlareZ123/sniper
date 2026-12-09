#!/usr/bin/env python3
"""Derive exact ADE frame moments and the exceptional-annihilating quotient.
Agent 13, 2026-12-03.  No numerical linear algebra.
"""
from fractions import Fraction as F
from math import comb, factorial, lcm, prod
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def A(r):
    return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(7)]

def D(r):
    a=A(r-1)
    return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(7)]

def E(roots,perp):
    a=[1]+[F(roots*perp[i-1],i) for i in range(1,7)]
    assert all(F(x).denominator==1 for x in a)
    return list(map(int,a))

EX=[E(72,A(5)),E(126,D(6))]
EX.append(E(240,EX[-1]))

def v(r,f):
    # Coefficients of tF'/F, with rank included.
    a=[r]
    for i in range(1,7):a.append(i*f[i]-sum(f[i-j]*a[j] for j in range(1,i)))
    return a

def inv(M):
    n=len(M); T=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(M)]
    for i in range(n):
        k=next(j for j in range(i,n) if T[j][i]);T[i],T[k]=T[k],T[i]
        a=T[i][i];T[i]=[x/a for x in T[i]]
        for k in range(n):
            if k!=i:
                a=T[k][i];T[k]=[x-a*y for x,y in zip(T[k],T[i])]
    return [row[n:] for row in T]

def mv(M,w):return [sum(a*b for a,b in zip(row,w)) for row in M]
def mm(A,B):return [list(map(lambda x:sum(a*b for a,b in zip(row,x)),zip(*B))) for row in A]

P=inv(list(map(list,zip(*(v(r,D(r)) for r in range(1,8))))))
T=[[C(r,j) for r in range(1,8)] for j in range(1,8)]
M=mm(T,P)
assert v(2,D(2))==[2*x for x in v(1,A(1))]
assert v(3,D(3))==v(3,A(3))

N=int(sys.argv[1]) if len(sys.argv)>1 else 150
K=int(sys.argv[2]) if len(sys.argv)>2 else 111
for r in range(1,N+1):
    assert mv(M,v(r,D(r)))==[C(r,j) for j in range(1,8)]
PA=inv(list(map(list,zip(*(v(r,A(r)) for r in range(1,8))))))
for r in range(1,N+1):
    assert mv(mm(T,PA),v(r,A(r)))==[C(r,j) for j in range(1,8)]
cols=[(r,v(r,A(r))) for r in range(1,K+1)]+[(r,v(r,f)) for r,f in zip((6,7,8),EX)]
# L is a common denominator of the formal-D pivot coordinates.
L=4172636160
for r,w in cols: assert all((L*x).denominator==1 for x in mv(P,w))
H=[[4172636160,0,0,0,0,502020288,1480974299],
   [0,2086318080,0,0,0,1092057120,1478432235],
   [0,0,4172636160,0,0,977961600,3464981695],
   [0,0,0,4172636160,0,570477600,1538972645],
   [0,0,0,0,4172636160,84756672,806646561],
   [0,0,0,0,0,3259872,2318281],
   [0,0,0,0,0,0,5]]
HI=inv(H)
C0=3259872

def full(w):
    u=mv(HI,[L*x for x in mv(P,w)])
    assert all(x.denominator==1 for x in u)
    c=list(map(int,u))
    return (c[1]%2,c[5]%256,(c[6]+C0*c[5])%L)

# Compute the exact quotient by the exceptional subgroup, rather than assuming
# the earlier projection is maximal. This diagnostic is not needed for solver.
if '--diagnose' in sys.argv:
    from sympy import Matrix,ZZ
    from sympy.matrices.normalforms import hermite_normal_form,smith_normal_form
    ks=[full(v(r,f)) for r,f in zip((6,7,8),EX)]
    R=Matrix([[2,0,0],[0,256,0],[0,0,L]]).row_join(Matrix(ks).T)
    h=hermite_normal_form(R)
    print('exceptional full keys:',ks)
    print('HNF',h,'order',h.det(),'SNF',smith_normal_form(R,domain=ZZ))
    sys.exit()

def q(c):return (int(c[5])%8,int(12*c[5]+1536*c[1]-19*c[6])%3072)
# The projection is a homomorphism on the scaled pivot lattice:
# check integrality and invariance for each coordinate of L Z^7 directly.
for j in range(7):
    c=mv(HI,[L*(i==j) for i in range(7)])
    assert all(x.denominator==1 for x in c) and q(c)==(0,0) and (c[6]+C0*c[5])%L==0

print(N,K,L)
for r,w in cols:
    u=[L*x for x in mv(P,w)]; c=mv(HI,u)
    assert all(x.denominator==1 for x in c)
    p=q(c)
    b=[L*x for x in mv(M,w)]
    assert all(x.denominator==1 for x in b) and b[0]==L*r
    print(r,*p,int(c[6]+C0*c[5])%L,*map(int,b))
    if r in (6,7,8) and (r,w) in cols[-3:]:assert p==(0,0)
