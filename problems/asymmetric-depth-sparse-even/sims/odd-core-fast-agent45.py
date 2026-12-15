#!/usr/bin/env python3
"""All-odd weighted-degree excess graphs, small degree surplus over matching."""
import importlib.util
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
from functools import lru_cache
from math import lcm
import sympy as sp
import sys
spec=importlib.util.spec_from_file_location('same',Path(__file__).with_name('same-parity-agent45.py'))
Q=importlib.util.module_from_spec(spec);spec.loader.exec_module(Q)
P=Q.P

def cores(n,s):
    # all vertices of degree >=3 have odd weighted degree 2t+1;
    # sum t=s. Other vertices have a single unit edge.
    for pp in Q.parts(s):
        d=[2*t+1 for t in pp];h=len(d); A=[[0]*h for _ in range(h)];rem=d[:]
        def rec(i,j):
            if i>=h:
                v=h+sum(rem)
                if v<=n and (n-v)%2==0:
                    Z=[row+[0]*(n-h) for row in A]+[[0]*n for _ in range(n-h)]
                    k=h
                    for u,z in enumerate(rem):
                        for _ in range(z):Z[u][k]=Z[k][u]=1;k+=1
                    for u in range(k,n,2):Z[u][u+1]=Z[u+1][u]=1
                    yield Z
                return
            if j>=h:
                yield from rec(i+1,i+2);return
            for w in range(min(rem[i],rem[j])+1):
                A[i][j]=A[j][i]=w;rem[i]-=w;rem[j]-=w
                yield from rec(i,j+1)
                rem[i]+=w;rem[j]+=w
            A[i][j]=A[j][i]=0
        yield from rec(0,1)

@lru_cache(None)
def canonical(A):
    n=len(A)
    def rec(labels):
        while True:
            sig=[(labels[i],tuple(sorted((labels[j],A[i][j]) for j in range(n) if A[i][j]))) for i in range(n)]
            rank={s:k for k,s in enumerate(sorted(set(sig)))}
            nl=[rank[s] for s in sig]
            if len(set(nl))==len(set(labels)):
                labels=nl;break
            labels=nl
        groups=[[i for i in range(n) if labels[i]==k] for k in sorted(set(labels))]
        # A twin cell can be ordered arbitrarily; otherwise individualize.
        for g in groups:
            if len(g)>1 and not all(all(A[i][k]==A[j][k] for k in range(n) if k!=i and k!=j) for i in g for j in g):
                out=[]
                for i in g:
                    nl=[(labels[j],int(j==i)) for j in range(n)]
                    ranks={s:k for k,s in enumerate(sorted(set(nl)))}
                    out.append(rec([ranks[s] for s in nl]))
                return min(out)
        p=sum(groups,[])
        return ((0,)*n,tuple(A[i][j] for k,i in enumerate(p) for j in p[k+1:]))
    return rec([0]*n)


def components(Z):
    n=len(Z);seen=set();out=[]
    for i in range(n):
        if i in seen:continue
        q=[i];seen.add(i)
        for u in q:
            for v,w in enumerate(Z[u]):
                if w and v not in seen:seen.add(v);q.append(v)
        out.append(canonical(tuple(tuple(Z[u][v] for v in q) for u in q)))
    return tuple(sorted(out))

@lru_cache(None)
def factors(g):
    A=P.matrix(g);return tuple((sp.Poly(p,P.x),e) for p,e in sp.factor_list(sp.Matrix(A).charpoly(P.x).as_expr(),P.x)[1])

def support_bound(gs,n):
    dims=defaultdict(int);sizes=defaultdict(int)
    for g in gs:
        for p,e in factors(g):dims[p]+=e;sizes[p]+=len(g[0])
    for p,e in dims.items():
        l=sizes[p];deg=p.degree();tr=e*(deg*(n-1)+4*int(p.nth(deg-1)))
        if tr>l*(l-1):return False
    return True

@lru_cache(None)
def matching_compatible(g):
    A=P.matrix(g);n=len(A)
    for rest in product([-1,1],repeat=n-1):
        x=(1,)+rest;y=[sum(a*b for a,b in zip(r,x)) for r in A]
        if all(abs(z)==1 for z in y) and all(sum(a*b for a,b in zip(r,y))==x[i] for i,r in enumerate(A)):return True
    return False

def sign_linear(M,k,maxfree=18):
    if not M:return True
    R,piv=sp.Matrix(M).rref();free=[j for j in range(k) if j not in piv]
    if not free:return False
    if len(free)>maxfree:return True # conservative skip, not a certificate
    # homogeneous: negate all variables to fix first free coordinate.
    rows=[]
    for i in range(len(piv)):
        row=[-R[i,j] for j in free];d=lcm(*(int(x.q) for x in row));rows.append((d,tuple(int(x*d) for x in row)))
    for bits in product([-1,1],repeat=len(free)-1):
        b=(1,)+bits
        if all(abs(sum(x*y for x,y in zip(row,b)))==d for d,row in rows):return True
    return False

@lru_cache(None)
def internal_compatible(g):
    A=P.matrix(g);l=len(A);es=[(i,j) for i in range(l) for j in range(i+1,l)];k=len(es)
    if not k:return True
    ix={e:i for i,e in enumerate(es)}
    M=[]
    for i,j in es:
        row=[0]*k
        for z in range(l):
            if z!=j:row[ix[tuple(sorted((z,j)))]]+=A[i][z]
            if z!=i:row[ix[tuple(sorted((i,z)))]]-=A[z][j]
        if any(row):M.append(row)
    return sign_linear(M,k)

@lru_cache(None)
def external_compatible(g,h):
    A=P.matrix(g);B=P.matrix(h);l=len(A);m=len(B)
    if l==2 and A[0][1]==1:return matching_compatible(h)
    if m==2 and B[0][1]==1:return matching_compatible(g)
    if not set(p for p,e in factors(g))&set(p for p,e in factors(h)):return False
    if l*m>100:return True # conservative skip
    M=[]
    for i in range(l):
        for j in range(m):
            row=[0]*(l*m)
            for z in range(l):row[z*m+j]+=A[i][z]
            for z in range(m):row[i*m+z]-=B[z][j]
            if any(row):M.append(row)
    return sign_linear(M,l*m)

def check(n,s):
    seen=set();stats=Counter();survivors=[]
    for Z in cores(n,s):
        stats['labeled_cores']+=1;assert sum(map(sum,Z))==n+2*s and all(sum(row)%2 for row in Z)
        gs=components(Z)
        if gs in seen:continue
        seen.add(gs);stats['unique']+=1
        if not support_bound(gs,n):stats['support_bound']+=1;continue
        if not Q.check_z(n,Z,stats,False):continue
        if not all(internal_compatible(g) for g in set(gs)):stats['internal_commutation']+=1;continue
        if not all(external_compatible(g,h) for i,g in enumerate(gs) for h in gs[i+1:]):stats['external_commutation']+=1;continue
        survivors.append(gs)
    print('odd-core',n,s,dict(stats),'survivors',len(survivors),flush=True)
    for g in survivors:print('SURVIVOR',g,flush=True)
    return survivors

if __name__=='__main__':
    if len(sys.argv)>1:check(int(sys.argv[1]),int(sys.argv[2]))
    else:
        for s in range(7):
            for n in (18,22,26):check(n,s)
