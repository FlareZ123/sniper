#!/usr/bin/env python3
"""Exact AGL(r,2) subset orbit counts by affine cycle index, r<=6."""
from collections import Counter
from fractions import Fraction
from math import prod
import sys

def deg(f): return f.bit_length()-1

def rem(f,g):
    while deg(f)>=deg(g): f ^= g << (deg(f)-deg(g))
    return f

def mul(f,g):
    h=0
    while g:
        if g&1: h^=f
        f<<=1; g>>=1
    return h

def powpoly(f,s):
    h=1
    for _ in range(s): h=mul(h,f)
    return h

def irreducibles(n):
    # Any reducible monic polynomial has a monic factor of degree <= half.
    return [f for d in range(1,n+1) for f in range((1<<d)|1,1<<(d+1),2)
            if all(rem(f,g) for e in range(1,d//2+1)
                   for g in range(1<<e,1<<(e+1)))]

def partitions(n,lo=1):
    if n==0: yield ()
    else:
        for i in range(lo,n+1):
            for tail in partitions(n-i,i): yield (i,)+tail

def types(fs,n,i=0):
    if not n: yield ();return
    if i==len(fs):return
    f=fs[i];d=deg(f)
    for t in range(n//d+1):
        for lam in partitions(t):
            for tail in types(fs,n-d*t,i+1):
                yield ((f,lam),)+tail if lam else tail

def gl(n,q):return prod(q**n-q**i for i in range(n))

def centralizer(tp):
    z=Fraction(1)
    for f,lam in tp:
        q=2**deg(f)
        z*=q**sum(min(a,b) for a in lam for b in lam)
        for m in Counter(lam).values():z*=Fraction(gl(m,q),q**(m*m))
    assert z.denominator==1
    return z.numerator

def matrix(tp):
    columns=[];shift=0
    for f,lam in tp:
        for s in lam:
            h=powpoly(f,s);d=deg(h)
            columns.extend(rem(1<<(j+1),h)<<shift for j in range(d));shift+=d
    return columns

def cycle_lengths(p):
    seen=set(); ls=[]
    for x in range(len(p)):
        if x in seen:continue
        n=0;y=x
        while y not in seen:seen.add(y);n+=1;y=p[y]
        assert y==x;ls.append(n)
    return ls

def orbit_counts(r):
    N=1<<r;G=gl(r,2);out=[0]*(N+1);mass=0;classes=0
    for tp in types(irreducibles(r),r):
        z=centralizer(tp);assert G%z==0;weight=G//z;mass+=weight;classes+=1
        cols=matrix(tp);assert len(cols)==r
        vals=[0]*N
        for x in range(1,N):
            j=(x&-x).bit_length()-1;vals[x]=vals[x^(1<<j)]^cols[j]
        assert len(set(vals))==N
        for b in range(N):
            lengths=cycle_lengths([v^b for v in vals]);c=[1]+[0]*N
            for l in lengths:
                for j in range(N,l-1,-1):c[j]+=c[j-l]
            for k,v in enumerate(c):out[k]+=weight*v
    assert mass==G and all(x%(G*N)==0 for x in out)
    ans=[x//(G*N) for x in out];assert ans==ans[::-1]
    return classes,ans

if __name__=='__main__':
    r=int(sys.argv[1]) if len(sys.argv)>1 else 6
    c,a=orbit_counts(r);print('dimension',r,'linear conjugacy classes',c)
    for k,x in enumerate(a[:len(a)//2+1]): print(k,x)
