#!/usr/bin/env python3
"""Exact rational reproduction of the 30-coordinate overlapping tree obstruction.
No external dependencies. Coefficients are in t_i=x_i^2; all input monomials
are even in x, and every square's coordinate support has size <=4.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import prod

R=16
sets=[1<<i for i in range(R)]
children={}
for level in (1,2,3):
    prev=0 if level==1 else {2:16,3:24}[level]
    for i in range(R>>level):
        a,b=prev+2*i,prev+2*i+1
        j=len(sets); children[j]=(a,b)
        assert not sets[a]&sets[b]
        sets.append(sets[a]|sets[b])
m=len(sets)
assert m==30 and len(set(sets))==m
M=[[F((a&b).bit_count()) for b in sets] for a in sets]
P=defaultdict(F)

def square(c,coeff,weight=F(1)):
    assert weight>0 and len(set(coeff)|{c})<=4
    for i,u in coeff.items():
        for j,v in coeff.items():
            P[tuple(sorted((c,i,j)))]+=weight*u*v

def loads(moment):
    l=[F(0)]*m
    for mon,a in P.items():
        for i in set(mon):
            d=mon.count(i);rem=list(mon);rem.remove(i)
            l[i]+=a*(2*d)*(2*d-1)*moment[rem[0]][rem[1]]
    return l

for c in range(R):
    pair=16+c//2
    quarter=24+(c//4^1)
    half=28+(c//8^1)
    assert (sets[pair]&sets[quarter])==(sets[pair]&sets[half])==(sets[quarter]&sets[half])==0
    assert (sets[quarter]|sets[half]).bit_count()==12
    square(c,{c:36,pair:42,quarter:-73,half:-73})
l=loads(M)
ideal=[sum(l[j] for j in range(m) if sets[j]>>a&1) for a in range(R)]
assert ideal==[-8760]*R,ideal
h=F(1,10**8); tau=F(1)
for j in reversed(range(R,m)):
    u,v=children[j]
    c=next(i for i in range(R) if not sets[i]&sets[j])
    T=-l[j]-tau
    if T:
        sign=1 if T>0 else -1
        square(c,{u:sign,v:sign,j:-sign,c:-h},abs(T)/(4*h))
    l=loads(M)
    assert l[j]==-tau
assert max(l)<0 and l[R:]==[-tau]*(m-R)
print('Q0 basis load range',min(l[:R]),max(l[:R]))
# Strict Gaussian moment, interior SOS radial term.
eps=F(1,10**24);eta=F(1,10**24)
Q=[[M[i][j]+eps*(3 if i==j else 1) for j in range(m)] for i in range(m)]
for i in range(m):
    for j in range(m):
        for k in range(m):
            P[tuple(sorted((i,j,k)))]+=eta
l=loads(Q)
assert max(l)<F(-1,2)
for i in range(m):
    P[(i,i,i)]-=l[i]/(30*Q[i][i])
assert loads(Q)==[0]*m
# Every ordered mixed pair coefficient nonzero; pure derivative coefficient minor.
assert all(P[tuple(sorted((i,i,j)))] for i in range(m) for j in range(m) if i!=j)
B=[[30*P[(i,i,i)] if i==j else 2*P[tuple(sorted((i,i,j)))] for j in range(m)] for i in range(m)]
def detmod(B,p):
    if any(x.denominator%p==0 for row in B for x in row):return None
    a=[[x.numerator*pow(x.denominator,-1,p)%p for x in row] for row in B]
    d=1
    for i in range(len(a)):
        z=next((j for j in range(i,len(a)) if a[j][i]),None)
        if z is None:return 0
        if z!=i:a[z],a[i]=a[i],a[z];d=-d
        q=a[i][i];d=d*q%p;iv=pow(q,-1,p)
        for j in range(i+1,len(a)):
            c=a[j][i]*iv%p
            a[j]=[(u-c*v)%p for u,v in zip(a[j],a[i])]
    return d%p
for p in (7,11,13,17,19,23,29,31,37,41,43,47):
    d=detmod(B,p)
    if d:break
else:raise AssertionError('no invertible modular minor')
print('strict perturbation, cancellation and all ordered pair witnesses PASS')
print('pure derivative minor determinant',d,'mod',p)
