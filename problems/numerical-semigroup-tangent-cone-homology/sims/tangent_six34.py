#!/usr/bin/env python3
"""Exact characteristic-dependence witness and optional whole-ring Betti census.
No external dependencies for the witness or prime-field/rational census.
"""
from itertools import combinations, combinations_with_replacement
from fractions import Fraction
from math import gcd
from functools import reduce
import argparse

G=(11,13,14,16,17,18)
S,J=63,4
# Vertex indices 0..5 denote the six generators; 6 is the cone vertex.
F4=((0,3,5,5),(0,4,4,5),(1,2,5,5),(1,3,3,5),(1,3,4,4),
    (2,2,4,5),(2,3,3,4))
F5=((0,0,0,1,4),(0,0,0,2,3),(0,0,1,2,2),(0,1,1,1,1))
FACETS=((0,1,2),(0,2,3),(0,1,4),(1,3,4),(2,3,4),
        (1,2,5),(0,3,5),(1,3,5),(0,4,5),(2,4,5))

def complex_of(facets):
    return {f for facet in facets for r in range(len(set(facet))+1)
            for f in combinations(sorted(set(facet)),r)}

def rank(mat,p=None):
    a=[[Fraction(x) if p is None else x%p for x in row] for row in mat]
    if not a:return 0
    i=0
    for j in range(len(a[0])):
        k=next((k for k in range(i,len(a)) if a[k][j]),None)
        if k is None:continue
        a[i],a[k]=a[k],a[i]
        v=a[i][j];inv=1/v if p is None else pow(v,-1,p)
        a[i]=[x*inv if p is None else x*inv%p for x in a[i]]
        for k in range(i+1,len(a)):
            v=a[k][j]
            if v:a[k]=[x-v*y if p is None else (x-v*y)%p
                       for x,y in zip(a[k],a[i])]
        i+=1
        if i==len(a):break
    return i

def boundary(cells,i):
    pos={f:k for k,f in enumerate(cells[i-1])}
    b=[[0]*len(cells[i]) for _ in cells[i-1]]
    for j,f in enumerate(cells[i]):
        for k in range(len(f)):
            h=f[:k]+f[k+1:]
            if h in pos:b[pos[h]][j]=(-1)**k
    return b

def bettis(C,p=None):
    d=max(map(len,C));cells=[sorted(f for f in C if len(f)==i) for i in range(d+1)]
    ranks=[0]+[rank(boundary(cells,i),p) for i in range(1,d+1)]+[0]
    return tuple(len(cells[i])-ranks[i]-ranks[i+1] for i in range(d+1))

def witness():
    assert reduce(gcd,G)==1 and len(set(G))==6 and max(G)<2*min(G)
    assert 3*max(G)<S<6*min(G)
    fs={L:tuple(f for f in combinations_with_replacement(range(len(G)),L)
                if sum(G[i] for i in f)==S) for L in (4,5)}
    assert fs=={4:F4,5:F5}
    D=complex_of(F4+F5);B=complex_of(F5);K=D|complex_of(f+(6,) for f in F5)
    assert D==complex_of(FACETS)
    assert all(tuple(sorted(set(f)|{0})) in B for f in B)
    assert all(sum(set(e)<=set(f) for f in FACETS)==2
               for e in combinations(range(6),2))
    assert 6-15+10==1
    # Verify vertex links, independently of any classification assumption.
    for v in range(6):
        es=[tuple(x for x in f if x!=v) for f in FACETS if v in f]
        assert len(es)==5 and all(sum(x in e for e in es)==2 for x in range(6) if x!=v)
    # K retracts onto D by sending the extra vertex to vertex zero; the
    # identity and the composite are contiguous because B is a cone.
    for f in K:
        r=tuple(sorted({0 if i==6 else i for i in f}))
        assert r in D and tuple(sorted(set(f)|set(r))) in K
    print('generators',G,'strand',J,S,'factorizations',sum(map(len,fs.values())))
    for p in (None,2,3,5):
        b=bettis(K,p);b0=bettis(D,p)
        expected=(0,0,1,1) if p==2 else (0,0,0,0)
        assert b0==expected and b[:4]==expected and not any(b[4:])
        print('field',p or 'Q','Betti strand',b)
    print('PASS exact witness')

def census():
    """Use the general proven cone cutoff and signed exact-level boundaries."""
    e=len(G);m=min(G);L=(m-1)*max(G)+sum(G[1:]);ord=[-1]*(L+1);ord[0]=0
    for n in range(1,L+1):
        ord[n]=max((ord[n-g]+1 for g in G if g<=n and ord[n-g]>=0),default=-1)
    faces=[f for i in range(e+1) for f in combinations(range(e),i)]
    total={p:[0]*(e+1) for p in (None,2,3,5)};drops=[]
    for s in range(L+1):
        by={}
        for f in faces:
            n=s-sum(G[i] for i in f)
            if n>=0 and ord[n]>=0:by.setdefault(ord[n]+len(f),[]).append(f)
        for j,fs in by.items():
            cells=[sorted(f for f in fs if len(f)==i) for i in range(e+1)]
            bmat=[boundary(cells,i) for i in range(1,e+1)]
            vals={}
            for p in total:
                r=[0]+[rank(b,p) for b in bmat]+[0]
                vals[p]=tuple(len(cells[i])-r[i]-r[i+1] for i in range(e+1))
                total[p]=[a+b for a,b in zip(total[p],vals[p])]
            if any(vals[p]!=vals[None] for p in (2,3,5)):drops.append((s,j,vals))
    print('cutoff',L,'total',total,'differing strands',drops)
    return total,drops

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--census',action='store_true');args=ap.parse_args()
    witness()
    if args.census:census()
