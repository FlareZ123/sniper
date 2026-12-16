#!/usr/bin/env python3
"""Exact local characteristic-two and fixed-split witnesses for the phantom split problem.
GF(4) encoded 0,1,a,a+1 as 0,1,2,3; a^2+a+1=0.
"""
from itertools import combinations
from fractions import Fraction
from random import Random

def mul(x,y):
    z=0
    while y:
        if y&1:z^=x
        y>>=1; x<<=1
        if x&4:x^=7
    return z

def inv(x):
    assert x
    return next(y for y in range(1,4) if mul(x,y)==1)

def rank4(rows):
    a=[list(r) for r in rows]; n=len(a); k=len(a[0]); r=0
    for j in range(k):
        i=next((i for i in range(r,n) if a[i][j]),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r]; h=inv(a[r][j]); a[r]=[mul(h,x) for x in a[r]]
        for i in range(n):
            if i!=r and a[i][j]:
                h=a[i][j];a[i]=[x^mul(h,y) for x,y in zip(a[i],a[r])]
        r+=1
        if r==n:break
    return r

def dot4(a,b):
    z=0
    for x,y in zip(a,b):z^=mul(x,y)
    return z

def transpose(a):return list(zip(*a))

def solve4(a,b):
    from itertools import product
    return next(c for c in product(range(4),repeat=len(b)) if [dot4(row,c) for row in a]==list(b))

def char2():
    pts=[(1,t,mul(t,t)) for t in range(4)]+[(0,1,0),(0,0,1)]
    # External line a*x+y+z=0. Normalize points to this linear form = 1.
    normalized=[]
    for x,y,z in pts:
        h=inv(mul(2,x)^y^z);normalized.append((1,mul(h,y),mul(h,z)))
    assert all(rank4([normalized[i] for i in s])==3 for s in combinations(range(6),3))
    # Construct F: K^6 -> K^3 with kernel image of normalized matrix.
    base=list(transpose(normalized[:3])); cols=[]
    for row in normalized[3:]:cols.append(solve4(base,row))
    F=[tuple(c)+tuple(int(i==j) for j in range(3)) for i,c in enumerate(cols)]
    f=list(transpose(F))
    assert all(rank4([f[i] for i in s])==3 for s in combinations(range(6),3))
    assert all(dot4(row,[1]*6)==0 for row in F)
    for v in transpose(normalized): assert all(dot4(row,v)==0 for row in F)
    nchecked=0
    for C in combinations(range(6),3):
        a=list(transpose([f[i] for i in C]));outside=set(range(6))-set(C)
        for j in outside:
            co=solve4(a,f[j]);assert all(co) and 1 in co;nchecked+=1
    print('GF4 normalized hyperoval',normalized)
    print('GF4 F rows',F)
    print('full-spark balanced, all singleton splits fail:',nchecked)
    return F

def rankq(rows):
    a=[list(map(Fraction,r)) for r in rows];r=0
    for j in range(len(a[0])):
        i=next((i for i in range(r,len(a)) if a[i][j]),None)
        if i is None:continue
        a[r],a[i]=a[i],a[r];h=a[r][j];a[r]=[x/h for x in a[r]]
        for i in range(r+1,len(a)):
            h=a[i][j];a[i]=[x-h*y for x,y in zip(a[i],a[r])]
        r+=1
        if r==len(a):break
    return r

def fixed_split(n,k,l,rng):
    # C = [0,n), L=[n,n+l), R=rest; a=0, p_a=0.
    assert l>=2 and k-n-l>=1
    p=[0]+list(range(2,n+1))+[1]*l+[0]*(k-n-l)
    # Quotient by q=ones and p. Eliminate columns n (p=1) and 0 (p=0).
    indices=[i for i in range(k) if i not in (0,n)]
    Q=[]
    for j in indices:
        row=[0]*k;row[j]=1;row[n]=-p[j];row[0]=p[j]-1;Q.append(row)
    assert all(sum(row)==0 and sum(x*y for x,y in zip(row,p))==0 for row in Q)
    for s in combinations(range(k),n):assert rankq([[row[i] for i in s] for row in Q])==n
    # Generic rational projection to n-dimensional space.
    tries=0
    while True:
        tries+=1
        A=[[rng.randint(-7,7) for _ in Q] for _ in range(n)]
        F=[[sum(A[i][u]*Q[u][j] for u in range(len(Q))) for j in range(k)] for i in range(n)]
        if all(rankq([[row[i] for i in s] for row in F])==n for s in combinations(range(k),n)):break
    assert all(sum(row)==0 and sum(x*y for x,y in zip(row,p))==0 for row in F)
    return tries

if __name__=='__main__':
    char2(); rng=Random(107)
    ncases=tries=0
    for n in range(2,6):
        for k in range(n+3,n+6):
            for l in range(2,k-n):
                tries+=fixed_split(n,k,l,rng);ncases+=1
    print('fixed prescribed split rational witnesses:',ncases,'projection attempts:',tries)
