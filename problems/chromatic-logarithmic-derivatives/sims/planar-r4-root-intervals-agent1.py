#!/usr/bin/env python3
"""Exact Bernstein/Descartes root counts for each planar rank-four extremal type."""
import csv, sys
from itertools import combinations
from fractions import Fraction as F
from math import comb
from collections import Counter

def partitions(n):
    if n==0: yield [];return
    for p in partitions(n-1):
        yield p+[[n-1]]
        for i in range(len(p)):yield p[:i]+[p[i]+[n-1]]+p[i+1:]

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):out[i+j]+=x*y
    return out

def poly(w):
    m=sum(w);r=[0]*(m+1);edges=list(combinations(range(5),2))[:-1]
    for p in partitions(5):
        c=sum(wi for wi,(i,j) in zip(w,edges) if not any(i in b and j in b for b in p));k=len(p);t=[1]
        for j in range(k-1):t=mul(t,[1,j])
        for j,v in enumerate(t):r[c-k+1+j]+=(-1)**(k+1)*v
    rr=mul(r,r);d=[i*v for i,v in enumerate(r)];dd=mul(d,d)
    p=mul([1,-2,1],[(m-i*(i+1)//2)*v+2*dd[i] for i,v in enumerate(rr)])
    for i,v in enumerate(rr):p[i]-=3*v
    while p[-1]==0:p.pop()
    for _ in range(8):
        for i in range(1,len(p)):p[i]+=p[i-1]
        assert p[-1]==0;p.pop()
    return p

def bern(p):
    n=len(p)-1
    return [sum(F(p[j]*comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)]
def variations(b):
    s=[v>0 for v in b if v];return sum(x!=y for x,y in zip(s,s[1:]))
def split(b):
    l=[b[0]];r=[b[-1]]
    while len(b)>1:
        b=[(x+y)/2 for x,y in zip(b,b[1:])];l.append(b[0]);r.append(b[-1])
    return l,r[::-1]
def root_count(b,depth=0):
    v=variations(b)
    if v<=1:return v
    if depth==12:raise ValueError('unresolved')
    l,r=split(b)
    return root_count(l,depth+1)+int(l[-1]==0)+root_count(r,depth+1)
def evaluate(p,z):
    v=0
    for a in p[::-1]:v=v*z+a
    return v

def interval_bern(p,a,b):
    # Translate and scale p(a+(b-a)*t), then convert to Bernstein.
    n=len(p)-1
    q=[sum(F(p[j])*comb(j,i)*a**(j-i)*(b-a)**i for j in range(i,n+1)) for i in range(n+1)]
    return bern(q)
if __name__=='__main__':
    rows=list(csv.DictReader(open(sys.argv[1])));ps=[];counts=Counter();rootcounts=Counter()
    for r in rows:
        w=[int(r[f'w{i}']) for i in range(9)];p=poly(w);ps.append(p);b=bern(p);counts[variations(b)]+=1
        assert b[0]>0 and b[-1]>0 and evaluate(p,F(5,6))<0
        rootcounts[root_count(b)]+=1
    print('full Bernstein variations',counts,'exact root counts',rootcounts,flush=True)
    # If two distinct roots total, negative at both ends of a proposed interval proves the entire interval negative.
    assert rootcounts=={2:len(ps)}
    for k in [1000,10000,100000]:
        c=F(1,5);l=r=c
        while all(evaluate(p,1/(1+l-F(1,k)))<0 for p in ps):l-=F(1,k)
        while all(evaluate(p,1/(1+r+F(1,k)))<0 for p in ps):r+=F(1,k)
        print('common y interval on grid',k,l,r,float(l),float(r),flush=True)
