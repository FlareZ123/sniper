#!/usr/bin/env python3
"""Exact small-base classification and continuum certificate driver.
Run from any directory: python3 smallbase8.py
C++17 compiler (g++) required, no Python third-party packages.
"""
from fractions import Fraction as F
import itertools as I
import subprocess as SP
from pathlib import Path
from tempfile import TemporaryDirectory
from functools import lru_cache

# Solve a square rational linear system by exact Gauss-Jordan elimination.
def solve(A,b):
    a=[list(map(F,row))+[F(x)] for row,x in zip(A,b)];n=len(a)
    for i in range(n):
        p=next((p for p in range(i,n) if a[p][i]),None)
        if p is None:return None
        a[i],a[p]=a[p],a[i];d=a[i][i];a[i]=[x/d for x in a[i]]
        for j in range(n):
            if j!=i and a[j][i]:d=a[j][i];a[j]=[x-d*y for x,y in zip(a[j],a[i])]
    return tuple(row[-1] for row in a)

def rank(A):
    if not A:return 0
    a=[list(map(F,row)) for row in A];n=len(a);m=len(a[0]);r=0
    for i in range(m):
        p=next((p for p in range(r,n) if a[p][i]),None)
        if p is None:continue
        a[r],a[p]=a[p],a[r];d=a[r][i];a[r]=[x/d for x in a[r]]
        for j in range(r+1,n):
            if a[j][i]:d=a[j][i];a[j]=[x-d*y for x,y in zip(a[j],a[r])]
        r+=1
        if r==n:break
    return r

def permute_mask(s,p):
    return sum(1<<p[i] for i in range(8) if s>>i&1)

def maximal(masks):
    return tuple(sorted(s for s in masks if not any(s!=t and s&t==s for t in masks)))

# Enumerate all safe (both sides triangle-free) masks and their one-flip components.
# If no balanced safe interpolation exists, choose the low-mass component in
# every complementary pair. Use actual graph automorphisms only, not mask
# complementation as an alleged symmetry of the weight inequalities.
def regions(edges,k):
    E={tuple(sorted(e)) for e in edges}
    triangles=[sum(1<<i for i in t) for t in I.combinations(range(8),3)
               if all(e in E for e in I.combinations(t,2))]
    valid={s for s in range(256) if all(s&t not in (0,t) for t in triangles)}
    remaining=set(valid);components=[]
    while remaining:
        C={min(remaining)};queue=list(C)
        while queue:
            s=queue.pop()
            for i in range(8):
                t=s^(1<<i)
                if t in valid and t not in C:C.add(t);queue.append(t)
        remaining-=C;components.append(C)
    pairs=[]
    for C in components:
        D={255^s for s in C};assert D in components and D!=C
        if not any(C==P or D==P for P in pairs):pairs.append(C)
    orientations=set()
    for bits in I.product((0,1),repeat=len(pairs)):
        low=set().union(*(C if b==0 else {255^s for s in C} for C,b in zip(pairs,bits)))
        orientations.add(maximal(low))
    auts=[p for p in I.permutations(range(8)) if {tuple(sorted((p[i],p[j]))) for i,j in E}==E]
    reps=([(23,107,117,121,124),(23,117,124,150,156,198)] if k==0 else
          [(27,53,77,121,122),(27,53,77,143,151),(53,77,121,122,228),(53,77,143,151,228)])
    seen=set()
    for rep in reps:
        assert rep in orientations
        orbit={tuple(sorted(permute_mask(s,p) for s in rep)) for p in auts}
        assert orbit<=orientations and not (orbit&seen)
        seen|=orbit
    assert seen==orientations
    print('template',k,'triangles',len(triangles),'safe masks',len(valid),'components',len(components),
          'orientations',len(orientations),'automorphisms',len(auts),'regions',len(reps),flush=True)
    return reps

# Vertex enumeration of P: sum w=1, w>=0, w(S)<=1/2 for every maximal low mask.
# At a vertex, seven independent inequalities must be tight in addition to sum w=1.
def triangulate(masks):
    A=[[-int(i==j) for j in range(8)] for i in range(8)]+[[s>>i&1 for i in range(8)] for s in masks]
    b=[0]*8+[F(1,2)]*len(masks);V=set()
    for inds in I.combinations(range(len(b)),7):
        w=solve([[1]*8]+[A[i] for i in inds],[1]+[b[i] for i in inds])
        if w is not None and all(sum(x*y for x,y in zip(a,w))<=c for a,c in zip(A,b)):V.add(w)
    V=sorted(V)
    facetsets=[frozenset(i for i,w in enumerate(V) if sum(x*y for x,y in zip(a,w))==c) for a,c in zip(A,b)]
    @lru_cache(None)
    def dim(S):
        s=min(S);return rank([[x-y for x,y in zip(V[i],V[s])] for i in S if i!=s])
    @lru_cache(None)
    def tr(S):
        d=dim(S);v=min(S)
        if d==0:return ((v,),)
        facets={S&F for F in facetsets if v not in F and S&F and dim(S&F)==d-1};assert facets
        return tuple((v,)+simplex for T in sorted(facets,key=lambda T:tuple(sorted(T))) for simplex in tr(T))
    simplices=tr(frozenset(range(len(V))));assert all(len(S)==8 for S in simplices)
    assert all((120*x).denominator==1 for v in V for x in v)
    data=[str(len(simplices))]+[' '.join(str(int(120*x)) for x in V[i]) for S in simplices for i in S]
    print('  masks',masks,'vertices',len(V),'simplices',len(simplices),flush=True)
    return '\n'.join(data)+'\n'

def main():
    with TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'smallbase8')
        SP.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('SmallBase8.cpp')),'-o',exe],check=True)
        SP.run([exe,'classify'],check=True)
        for k in (0,1):
            edges=[tuple(map(int,line.split())) for line in SP.check_output([exe,'template',str(k)],text=True).splitlines()]
            for masks in regions(edges,k):
                SP.run([exe,'cover',str(k)],input=triangulate(masks),text=True,check=True)
    print('PASS: all labeled maximal templates and all six real weight regions')

if __name__=='__main__':main()
