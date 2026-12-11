#!/usr/bin/env python3
"""Sparse exact tangent-cone Betti computation, Agent33.
DP over multiplicity and length, not generator magnitude. No external dependencies.
Run --test for independent dense Koszul checks. All dimensions over Q or F_p.
"""
from bisect import bisect_right
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from math import gcd, isqrt
import argparse
import random


def breakpoints(gs):
    m=gs[0]
    row=[None]*m;row[0]=0
    rows=[row]
    for _ in range(1,m):
        nxt=[None]*m
        for r,v in enumerate(row):
            if v is not None:
                for g in gs[1:]:
                    s=(r+g)%m;w=v+g
                    if nxt[s] is None or w<nxt[s]:nxt[s]=w
        rows.append(nxt);row=nxt
    out=[]
    for r in range(m):
        # For a fixed nonminimum count l, only its least feasible weight matters.
        opts=sorted((row[r],row[r]-m*l) for l,row in enumerate(rows) if row[r] is not None)
        starts=[];cost=[]
        for n,c in opts:
            if not cost or c<cost[-1]:
                starts.append(n);cost.append(c)
        out.append((starts,cost))
    return out


def order(n,pts):
    if n<0:return None
    m=len(pts);starts,cost=pts[n%m]
    i=bisect_right(starts,n)-1
    return None if i<0 else (n-cost[i])//m


def subsets(gs):
    sums=[0]*(1<<len(gs))
    for mask in range(1,len(sums)):
        bit=mask&-mask;sums[mask]=sums[mask^bit]+gs[bit.bit_length()-1]
    return sums


def possible_strands(gs,pts):
    """Returns strand -> possible homological degrees from unmatched x1 faces."""
    m=gs[0];candidate=defaultdict(set)
    for mask,w in enumerate(subsets(gs[1:])):
        i=mask.bit_count()
        for starts,cost in pts:
            for n,c in zip(starts,cost):
                candidate[(n+w,(n-c)//m+i)].add(i)
                prev=order(n-m,pts)
                if prev is not None:
                    candidate[(n+w,prev+i+1)].add(i+1)
    return candidate


def levels(s,ss,ord_fn):
    out={}
    for mask,g in enumerate(ss):
        v=ord_fn(s-g)
        if v is not None:out[mask]=v+mask.bit_count()
    return out


def rank(mat,p):
    if not mat or not mat[0]:return 0
    a=[[Fraction(x) if p is None else x%p for x in row] for row in mat]
    r=0
    for col in range(len(a[0])):
        pivot=next((k for k in range(r,len(a)) if a[k][col]),None)
        if pivot is None:continue
        a[r],a[pivot]=a[pivot],a[r]
        inv=1/a[r][col] if p is None else pow(a[r][col],-1,p)
        a[r]=[(v*inv if p is None else v*inv%p) for v in a[r]]
        for k in range(r+1,len(a)):
            fac=a[k][col]
            if fac:a[k]=[(x-fac*y if p is None else (x-fac*y)%p) for x,y in zip(a[k],a[r])]
        r+=1
        if r==len(a):break
    return r


def strand_betti(level,j,e,p):
    faces=[[] for _ in range(e+1)]
    for f,ell in level.items():
        if ell==j:faces[f.bit_count()].append(f)
    ranks=[0]*(e+2)
    for i in range(1,e+1):
        index={f:k for k,f in enumerate(faces[i-1])}
        mat=[[0]*len(faces[i]) for _ in faces[i-1]]
        for col,f in enumerate(faces[i]):
            bit=f;pos=0
            while bit:
                b=bit&-bit;bit^=b
                row=index.get(f^b)
                if row is not None:mat[row][col]=(-1)**pos
                pos+=1
        ranks[i]=rank(mat,p)
    return tuple(len(faces[i])-ranks[i]-ranks[i+1] for i in range(e+1))


def sparse_betti(gs,p):
    pts=breakpoints(gs);ss=subsets(gs);e=len(gs)
    candidates=possible_strands(gs,pts);by_s=defaultdict(list)
    for s,j in candidates:by_s[s].append(j)
    result={}
    for s,js in by_s.items():
        lev=levels(s,ss,lambda n:order(n,pts))
        for j in js:
            b=strand_betti(lev,j,e,p)
            if any(b):
                assert all(not v or i in candidates[s,j] for i,v in enumerate(b))
                result[s,j]=b
    return result


def dense_order(gs,L):
    d=[None]*(L+1);d[0]=0
    for n in range(1,L+1):
        choices=[d[n-g]+1 for g in gs if n>=g and d[n-g] is not None]
        if choices:d[n]=max(choices)
    return d


def dense_betti(gs,p):
    m=gs[0];e=len(gs);L=(m-1)*gs[-1]+sum(gs[1:]);d=dense_order(gs,L)
    ss=subsets(gs);out={}
    for s in range(L+1):
        lev=levels(s,ss,lambda n:d[n] if n>=0 else None)
        for j in set(lev.values()):
            b=strand_betti(lev,j,e,p)
            if any(b):out[s,j]=b
    return out


def minimal(gs):
    return bool(gs) and gs[0]>0 and len(set(gs))==len(gs) and gcd(*gs)==1 and all(order(g,breakpoints(gs[:i])) is None for i,g in enumerate(gs) if i)


def test():
    cases=[]
    for e in range(1,6):
        for gs in combinations(range(1,13),e):
            if minimal(gs):cases.append(gs)
    rng=random.Random(33)
    while len(cases)<450:
        e=rng.randint(2,5);gs=tuple(sorted(rng.sample(range(3,34),e)))
        if minimal(gs) and gs not in cases:cases.append(gs)
    order_checks=strands=0
    for gs in cases:
        L=(gs[0]-1)*gs[-1]+sum(gs[1:]);d=dense_order(gs,L+gs[0]+5);pts=breakpoints(gs)
        for n,ord0 in enumerate(d):
            assert order(n,pts)==ord0,(gs,n,ord0,order(n,pts));order_checks+=1
        sp2=sparse_betti(gs,2);dp2=dense_betti(gs,2);assert sp2==dp2,(gs,sp2,dp2)
        sp3=sparse_betti(gs,3);dp3=dense_betti(gs,3);assert sp3==dp3,(gs,sp3,dp3)
        assert sp2==sp3,(gs,sp2,sp3)
        if gs in cases[::17]:assert sparse_betti(gs,None)==sp2
        strands+=len(sp2)+len(sp3)
    print(f'{len(cases)} semigroups; {order_checks} exact order comparisons; {strands} nonzero sparse/dense strand matches over F2,F3; rational checks every 17th case')
    huge=(13,10**12+1,10**12+2,10**12+3,10**12+4)
    pts=breakpoints(huge);bs=sparse_betti(huge,None)
    print('large generators',huge,'dense cutoff',(huge[0]-1)*huge[-1]+sum(huge[1:]),'breakpoints',sum(len(x[0]) for x in pts),'candidate strands',len(possible_strands(huge,pts)),'nonzero strands',len(bs),'total Betti',tuple(sum(v[i] for v in bs.values()) for i in range(len(huge)+1)))


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');ap.add_argument('generators',type=int,nargs='*');ap.add_argument('--prime',type=int,default=0);a=ap.parse_args()
    if a.test:test()
    else:
        gs=tuple(sorted(a.generators));assert minimal(gs)
        p=a.prime;assert p==0 or p>=2 and all(p%d for d in range(2,isqrt(p)+1))
        result=sparse_betti(gs,p or None)
        print('total Betti',tuple(sum(v[i] for v in result.values()) for i in range(len(gs)+1)))
        for (s,j),v in sorted(result.items()):print(s,j,v)
