#!/usr/bin/env python3
"""Exact coefficient check for the integral monogenic Jucys--Murphy Smith theorem.
Uses the literal marked split/join recurrence, not the star-factorization theorem.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import factorial
import argparse

@lru_cache(None)
def partitions(n, lo=1):
    if n == 0:
        return ((),)
    return tuple((i,) + p for i in range(lo, n + 1) for p in partitions(n - i, i))

def mul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out

def poly(L,n):
    if L<n: return [0]*L+[1],1
    j=L//2
    f=[0,1] if L%2 else [0,0,1]
    for r in range(1,j+1 if L%2 else j): f=mul(f,[-r*r,0,1])
    assert len(f)==L+1 and f[-1]==1
    return f,(1+(L%2))*factorial(L)//factorial(n)

def matrix(n):
    types=[(t,p) for t in range(1,n+1) for p in partitions(n-t)]
    idx={v:i for i,v in enumerate(types)}
    edges=[]
    for t,p in types:
        adj=Counter()
        for a in range(1,t): adj[idx[a,tuple(sorted(p+(t-a,)))]]+=1
        for s,m in Counter(p).items():
            a=list(p);a.remove(s)
            adj[idx[t+s,tuple(a)]]+=s*m
        edges.append(tuple(adj.items()))
    rank=2*n-1 if n>=4 else (1 if n==1 else 2 if n==2 else 4)
    v=[int(x==(1,(1,)*(n-1))) for x in types]; rows=[[x] for x in v]
    for k in range(1,rank):
        v=[sum(v[j]*w for j,w in adj) for adj in edges]
        for row,x in zip(rows,v):row.append(x)
    polys=[poly(L,n) for L in range(rank)]
    A=[]
    for row in rows:
        b=[]
        for f,q in polys:
            x=sum(x*y for x,y in zip(row,f)); assert x%q==0,(n,row,f,q,x)
            b.append(x//q)
        A.append(b)
    q=[q for _,q in polys]
    assert all(b%a==0 for a,b in zip(q,q[1:]))
    return types,A,q

def det(A):
    A=[list(row) for row in A]; n=len(A);prev=1;sign=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if A[i][k]),None)
        if i is None:return 0
        if i!=k:A[i],A[k]=A[k],A[i];sign=-sign
        p=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=p*A[i][j]-A[i][k]*A[k][j]; assert x%prev==0
                A[i][j]=x//prev
            A[i][k]=0
        prev=p
    return sign*A[-1][-1]

def marked(lam):
    lam=tuple(sorted(lam));return (lam[0],lam[1:])

def minor_types(n):
    low=[(t,(1,)*(n-t)) for t in range(1,n+1)]
    m=n//2; d=m-1 if n%2 else m-2
    high=[marked((b,n-b)) for b in range(1,m+1)]
    high += [marked((1,b,n-1-b)) for b in range(2,d+2)]
    high += [marked((2,2,n-4))]
    return low+high

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=24);a=ap.parse_args()
    count=0
    for n in range(1,a.max_n+1):
        types,A,q=matrix(n);idx={t:i for i,t in enumerate(types)};rank=len(q)
        if n>=6:
            M=minor_types(n); assert len(M)==rank and len(set(M))==rank
            D=det([A[idx[t]] for t in M]);assert abs(D)==1,(n,D)
        else:
            M=None
            for I in combinations(range(len(A)),rank):
                D=det([A[i] for i in I])
                if abs(D)==1:M=[types[i] for i in I];break
            assert M is not None,(n,q)
            print('small minor',n,M)
        count+=len(A)*rank
        print(n,len(A),rank,'minor',D,'Smith',q,flush=True)
    print('PASS',count,'literal normalized coefficient checks')
if __name__=='__main__':main()
