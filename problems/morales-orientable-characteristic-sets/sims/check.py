#!/usr/bin/env python3
"""Exact polynomial determinant diagnostics for Morales Q5.2.
The general proof is symbolic; this script exhausts triples for selected N,p.
No random specialization is used. Sparse Z-linear polynomials are reduced
coefficientwise modulo p (p=0: integral coefficients, b=a)."""
from itertools import combinations
from collections import defaultdict
from math import isqrt
import sys

def add(*terms):
    z=defaultdict(int)
    for t in terms:
        for k,v in t.items(): z[k]+=v
    return {k:v for k,v in z.items() if v}
def neg(t):return {k:-v for k,v in t.items()}
def sub(t,u):return add(t,neg(u))
def mul(t,u):
    z=defaultdict(int)
    for k,v in t.items():
        for l,w in u.items():z[tuple(sorted(k+l))]+=v*w
    return {k:v for k,v in z.items() if v}
def var(s):return {(s,):1}
def zero(t,p):return all(v==0 if p==0 else v%p==0 for v in t.values())

def configuration(N,p,closed=True):
    assert N>=1 and (p==0 or (N%p==0 if closed else N%p!=0))
    r=max(2,N)
    a=var('a'); b=a if closed and p==0 else var('b')
    lengths={'A':a,'B':b}|{f's{i}':var(f's{i}') for i in range(1,r+1)}
    def half(label,sign):
        if N==1:return [(label,sign)]+[(f's{i}',sign) for i in range(1,r+1)]
        return [(g,sign) for i in range(1,N+1) for g in (label,f's{i}')]
    seq=half('A',1)+half('B',-1)
    m=len(seq)
    X=[{}]
    for g,sgn in seq:X.append(add(X[-1],lengths[g] if sgn==1 else neg(lengths[g])))
    assert zero(X[-1],p)==closed
    if closed:X.pop()
    Y={(g,e):add(var('Y'+g),lengths[g] if e else {}) for g in lengths for e in (0,1)}
    points=[]
    diagonal=[]
    for j,(g,sgn) in enumerate(seq):
        first=0 if sgn==1 else 1
        pair=[]
        for k,e in ((j,first),((j+1)%m if closed else j+1,1-first)):
            pair.append(len(points)+3)
            points.append((k,g,e,X[k],Y[g,e]))
        diagonal.append(tuple(pair))
    T=var('T')
    for g in (('A','B') if closed else ()): 
        pair=[]
        for e in (0,1):
            pair.append(len(points)+3)
            points.append((m+e,g,e,add(T,a if e else {}),Y[g,e]))
        if g=='A' or p==0:diagonal.append(tuple(pair))
    relaxation=(2,len(points)+1,len(points)+2) if closed else None
    # labels 0,1,2 denote H,V,D; remaining points begin at 3.
    diag_pairs={tuple(sorted(q)) for q in diagonal}
    for i,j in combinations(range(len(points)),2):
        a1,g1,e1,x1,y1=points[i];a2,g2,e2,x2,y2=points[j]
        assert zero(sub(x1,x2),p)==(a1==a2)
        assert zero(sub(y1,y2),p)==((g1,e1)==(g2,e2))
        assert not (a1==a2 and (g1,e1)==(g2,e2))
        assert zero(sub(sub(y1,x1),sub(y2,x2)),p)==((i+3,j+3) in diag_pairs)
    dep={(0,1,2)}
    for i,j in combinations(range(len(points)),2):
        a1,g1,e1,x1,y1=points[i];a2,g2,e2,x2,y2=points[j]
        if zero(sub(y1,y2),p):dep.add((0,i+3,j+3))
        if zero(sub(x1,x2),p):dep.add((1,i+3,j+3))
        if zero(sub(sub(y1,x1),sub(y2,x2)),p):dep.add((2,i+3,j+3))
    for i,j,k in combinations(range(len(points)),3):
        a1,g1,e1,x1,y1=points[i];a2,g2,e2,x2,y2=points[j];a3,g3,e3,x3,y3=points[k]
        det=sub(mul(sub(x1,x2),sub(y3,y2)),mul(sub(x3,x2),sub(y1,y2)))
        actual=zero(det,p)
        expected=(a1==a2==a3 or (g1,e1)==(g2,e2)==(g3,e3))
        assert actual==expected,(N,p,i,j,k,det,expected)
        if actual:dep.add((i+3,j+3,k+3))
    return len(points)+3,dep,relaxation

def primes(n):
    return [p for p in range(2,n+1) if n%p==0 and all(p%d for d in range(2,isqrt(p)+1))]
def check(N):
    size,dep,rel=configuration(N,0)
    assert rel in dep
    assert all(tuple(sorted((rel[0],rel[1],j))) not in dep for j in range(size) if j not in rel)
    dep.remove(rel)
    for p in primes(N):
        size2,dep2,_=configuration(N,p)
        assert size2==size and dep2==dep,(N,p,dep-dep2,dep2-dep)
    print(f'N={N}: {size} points, {len(dep)} dependent triples after relaxation, characteristic set {primes(N)}; PASS',flush=True)
def check_path(N):
    size,dep,_=configuration(N,0,False)
    tested=[]
    for p in (2,3,5,7,11,13):
        if N%p:
            size2,dep2,_=configuration(N,p,False)
            assert size2==size and dep2==dep
            tested.append(p)
    print(f'PATH N={N}: {size} points, same pattern in char 0 and {tested}; PASS',flush=True)
if __name__=='__main__':
    for N in map(int,sys.argv[1:] or [1,2,3,4,5,6,10]):
        check(N)
        if N>1:check_path(N)
