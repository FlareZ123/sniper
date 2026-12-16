"""Exact small supporting checks for the all-size fixed-boundary theorem.
The path classification itself is proved analytically in the manuscript.
"""
import itertools as it
from functools import lru_cache, reduce
from math import gcd, factorial
from collections import Counter
import numpy as np
import sympy as sp
from sympy.polys.matrices import DomainMatrix

TYPES={p:i for i,p in enumerate(it.permutations(range(3)))}
PIV=[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
N=69

def typ(*w):return TYPES[tuple(sum(y<x for y in w) for x in w)]

def mak(w):
    return sum(1+sum(x<w[i+1] for x in w[:i])+sum(x<w[i] for x in w[i+2:])
               for i in range(len(w)-1) if w[i]>w[i+1])

def feature(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; f=[0]*50
    f[typ(*w[:3])]+=1; f[6+typ(*w[-3:])]+=1
    for i in range(1,n-3): f[12+typ(*w[i:i+3])]+=1
    for y in w[1:-1]: f[18+typ(a,y,d)]+=1
    for y in w[2:]: f[24+typ(a,b,y)]+=1
    for u,v in zip(w[1:],w[2:]): f[30+typ(a,u,v)]+=1
    for y in w[:-2]: f[36+typ(y,c,d)]+=1
    for u,v in zip(w[:-2],w[1:-1]): f[42+typ(u,v,d)]+=1
    f[48+(a>d)]+=1
    return tuple(f)

@lru_cache(None)
def arr(n):
    words=list(it.permutations(range(n)));loc={w:i for i,w in enumerate(words)}
    a=np.array([feature(w) for w in words],dtype=np.int64)[:,PIV]
    m=np.array([mak(w) for w in words],dtype=np.int64)
    return words,loc,a,m


def canon(rows):
    if len(rows)==0:return ()
    if isinstance(rows,np.ndarray):rows=rows.tolist()
    M=DomainMatrix.from_list(rows,sp.ZZ).to_sparse()
    R,d,pivots=M.rref_den()
    if pivots and pivots[-1]==N-1:return None
    ans=[]
    for r in R.to_list()[:len(pivots)]:
        r=list(map(int,r));g=reduce(gcd,r);p=next(x for x in r if x)
        if p<0:g=-g
        ans.append(tuple(x//g for x in r))
    return tuple(ans)

def edge_test(n):
    w=tuple(range(n));edges=set(zip(w,w[1:]));X={frozenset(t) for t in ((w[0],w[1]),(w[-2],w[-1]),(w[0],w[-1]))}
    survivors=[]
    for t in it.permutations(w):
        Y={frozenset(q) for q in ((t[0],t[1]),(t[-2],t[-1]),(t[0],t[-1]))}
        if all(frozenset(e) in X|Y for e in edges^set(zip(t,t[1:]))):survivors.append(t)
    expected={w[i:]+w[:i] for i in range(n)}|{(w[-1],)+w[1:-1]+(w[0],)}
    assert set(survivors)==expected
    print('path',n,len(survivors),flush=True)

def maps(n):
    w=tuple(range(n))
    return [w,w[1:]+w[:1],w[-1:]+w[:-1],(w[-1],)+w[1:-1]+(w[0],),w[2:]+w[:2],w[-2:]+w[:-2]]

def rows(n,j):
    words,loc,a,m=arr(n);t=maps(n)[j]
    ix=np.array([loc[tuple(w[i] for i in t)] for w in words]);return np.column_stack([a[ix],-a,m[ix]-m])

def check_tail():
    for j in range(6):
        ns=(6,7) if j<4 else (7,8)
        short=canon(np.vstack([rows(n,j) for n in (4,5,6)]));tail=canon(np.vstack([rows(n,j) for n in ns]));assert short==tail
        assert len(tail)==[34,47,47,52,57,57][j]
        print('tail',j,ns,len(tail),flush=True)

if __name__=='__main__':
    for n in (7,8):edge_test(n)
    check_tail()
    print('PASS fixed-boundary supporting checks')
