#!/usr/bin/env python3
"""Exact counts of all minimum k-limited dominating sets of S(n,m)."""
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement
from math import comb, prod
import argparse

def sierp(n,m):
    words=list(product(range(m),repeat=n)); masks=[0]*len(words)
    for i,u in enumerate(words):
        for j in range(i):
            v=words[j]; h=next(t for t in range(n) if u[t]!=v[t])
            if all(u[t]==v[h] and v[t]==u[h] for t in range(h+1,n)):
                masks[i]|=1<<j; masks[j]|=1<<i
    return masks

def direct(n,m,k):
    masks=sierp(n,m); N=len(masks)
    for r in range(N+1):
        c=0
        for ss in combinations(range(N),r):
            D=sum(1<<i for i in ss)
            if all(((D>>i)&1 and (adj&~D).bit_count()<=k) or
                   (not ((D>>i)&1) and adj&D) for i,adj in enumerate(masks)):
                c+=1
        if c: return r,c
    raise AssertionError('no dominating set')

def matching_number(s):
    return 0 if s<0 or s%2 else prod(range(1,s,2))

def factor_count(n,m,r):
    assert n>=1 and m>=2 and 0<=r<=m
    if n==1: return comb(m,r)
    edges=list(combinations(range(m),2)); degrees=[]
    for flags in product((0,1),repeat=len(edges)):
        d=[0]*m
        for (i,j),f in zip(edges,flags): d[i]+=f; d[j]+=f
        degrees.append(tuple(d))
    a=[sum(all(d[i]+(i<b)==r for i in range(m)) for d in degrees)
       for b in range(m+1)]
    for _ in range(2,n):
        a=[sum(prod(a[d[i]+(i<b)] for i in range(m)) for d in degrees)
           for b in range(m+1)]
    return sum(comb(m,b)*a[b] for b in range(m+1))

A0,A1,BF,BE=range(4)
ALLOWED=((A0,A0),(A1,A1),(A0,BF),(BF,A0),(A1,BF),(BF,A1),
         (BF,BF),(BF,BE),(BE,BF))

def local_weight(labels):
    if all(x in (A0,A1) for x in labels):
        return matching_number(len(labels)-labels.count(A1))
    if all(x in (BF,BE) for x in labels) and labels.count(BE)==1:
        return 1
    return 0

@lru_cache(maxsize=None)
def edge_patterns(m):
    edges=list(combinations(range(m),2)); pats=[]
    for vals in product(ALLOWED,repeat=len(edges)):
        rows=[[] for _ in range(m)]
        for (i,j),(x,y) in zip(edges,vals): rows[i].append(x);rows[j].append(y)
        pats.append(tuple(tuple(sorted(row)) for row in rows))
    return pats

def one_limited_count(n,m):
    if n==1: return m
    if n==2: return sum(comb(m,j)*matching_number(m-j) for j in range(m+1))
    states=list(combinations_with_replacement(range(4),m))
    a={x:local_weight(x) for x in states}
    patterns=edge_patterns(m)
    for _ in range(n-2):
        a={x:sum(prod(a[tuple(sorted(rows[i]+(x[i],)))] for i in range(m))
                 for rows in patterns) for x in states}
    return sum(a[tuple(sorted(x))] for x in product((A0,A1,BF),repeat=m))

def count(n,m,k):
    assert 1<=k<=m-1
    if k==1:
        if m==2 or n<=2: return factor_count(n,m,1)
        return one_limited_count(n,m)
    return factor_count(n,m,m-k)

def check():
    tests=0
    for n,m in [(1,m) for m in range(2,8)]+[(2,m) for m in range(2,5)]+[(3,2),(4,2)]:
        for k in range(1,m):
            val,c=direct(n,m,k); expect=(m-k)*m**(n-1); got=count(n,m,k)
            assert (val,c)==(expect,got),(n,m,k,val,c,expect,got)
            tests+=1;print(n,m,k,'minimum',val,'count',c)
    print('PASS literal tests',tests)
    for step in (1,2):
        words=list(product(range(3),repeat=3))
        D=sum(1<<i for i,(a,b,c) in enumerate(words) if b!=(a+step)%3)
        assert D.bit_count()==18
        assert all(((D>>i)&1 and (adj&~D).bit_count()<=1) or
                   (not ((D>>i)&1) and adj&D) for i,adj in enumerate(sierp(3,3)))
    print('PASS two explicit empty-clique optima')
    for n in range(2,9):
        assert count(n,3,2)==2**((3**(n-2)+3)//2)
        assert count(n,2,1)==2
    print('PASS closed-form identities')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--check',action='store_true');args=ap.parse_args()
    if args.check:check()
    for n in range(1,6):
        print('n,m,k,count',n,3,1,count(n,3,1));print('n,m,k,count',n,3,2,count(n,3,2))
