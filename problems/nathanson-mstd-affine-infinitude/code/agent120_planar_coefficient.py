#!/usr/bin/env python3
"""Reconstruct all reported rank-two patterns and exact polar-area coefficients.
Input files are the complete or partial logs of agent120_dimensions.cpp (TARGET=2).
Completeness is a separate property: this script computes the union of supplied patterns.
"""
import sys, itertools as it
from math import lcm
from fractions import Fraction as F
from sympy import Matrix
from sympy.matrices.normalforms import hermite_normal_form
P=65521

def det(a,b): return a[0]*b[1]-a[1]*b[0]
def sub(a,b): return (a[0]-b[0],a[1]-b[1])
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def coords(A, i, j, k, mod=None):
    z=A[i]; u=sub(A[j],z); v=sub(A[k],z); d=det(u,v)
    if mod:
        d%=mod
        if not d:return None
        inv=pow(d,-1,mod)
        return tuple(sorted(((det(sub(x,z),v)*inv)%mod,(det(u,sub(x,z))*inv)%mod) for x in A))
    if not d:return None
    return tuple(sorted((F(det(sub(x,z),v),d),F(det(u,sub(x,z)),d)) for x in A))

def canonical(A,mod=None):
    return min(C for i,j,k in it.permutations(range(len(A)),3) if (C:=coords(A,i,j,k,mod)) is not None)

def reconstruct(A):
    n=len(A); S={}; rows=[]
    for i,j in it.combinations_with_replacement(range(n),2):
        s=tuple(x%P for x in add(A[i],A[j])); v=[0]*(n-1)
        for k in (i,j):
            if k:v[k-1]+=1
        if s in S:rows.append([a-b for a,b in zip(v,S[s])])
        else:S[s]=v
    K=Matrix(rows).nullspace(); assert len(K)==2
    B=Matrix([[0]+list(v) for v in K]); den=lcm(*(int(x.q) for x in B)); B=(B*den).applyfunc(int)
    H=hermite_normal_form(B); assert H.shape==(2,2)
    C=H.inv()*B; assert all(x.q==1 for x in C)
    return tuple((int(C[0,i]),int(C[1,i])) for i in range(n))

def hull(points):
    points=sorted(set(points)); low=[]; high=[]
    for p in points:
        while len(low)>=2 and det(sub(low[-1],low[-2]),sub(p,low[-1]))<=0:low.pop()
        low.append(p)
    for p in reversed(points):
        while len(high)>=2 and det(sub(high[-1],high[-2]),sub(p,high[-1]))<=0:high.pop()
        high.append(p)
    return low[:-1]+high[:-1]

def area(A):
    D=hull(sub(x,y) for x in A for y in A)
    V=[]
    for p,q in zip(D,D[1:]+D[:1]):
        d=det(p,q); assert d>0
        V.append((F(q[1]-p[1],d), F(p[0]-q[0],d)))
    assert all(sum(a*b for a,b in zip(v,w))<=1 for v in V for w in D)
    return sum(det(v,w) for v,w in zip(V,V[1:]+V[:1]))/2

def automorphisms(A):
    idx=next((i,j,k) for i,j,k in it.permutations(range(len(A)),3) if coords(A,i,j,k) is not None)
    standard=coords(A,*idx)
    return sum(coords(A,i,j,k)==standard for i,j,k in it.permutations(range(len(A)),3))

records={}
for f in sys.argv[1:]:
    for line in open(f):
        if line.startswith('CLASS '):
            before, after=line.split(' coords '); A=tuple(tuple(map(int,x.split(','))) for x in after.split()); assert len(A)==11
            vals=before.split(); counts=(int(vals[3]),int(vals[5])); records[canonical(A,P)]=(A,counts)
results={}
for A,(s,d) in records.values():
    B=reconstruct(A); assert len(set(B))==11
    assert len({add(x,y) for x in B for y in B})==s
    assert len({sub(x,y) for x in B for y in B})==d and s>d
    can=canonical(B); a=area(B); g=automorphisms(B); q=a/(2*g)
    if can in results: assert results[can][0]==q
    else: results[can]=(q,B,s,d,a,g)
for i,(q,B,s,d,a,g) in enumerate(sorted(results.values()),1):
    print(i, 'S',s,'D',d,'area',a,'aut',g,'coefficient times zeta2',q,'coords',B)
print('PATTERNS',len(results),'TOTAL times zeta2',sum(x[0] for x in results.values()))
