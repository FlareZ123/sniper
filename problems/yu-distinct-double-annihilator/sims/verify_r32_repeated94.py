#!/usr/bin/env python3
"""Modular exact regression for the R3.2 repeated-coefficient dimension formula.

Uses the actual degree-k -> degree-(k+3) multiplication matrices, not the
Lefschetz-string proof. Characteristic zero proof is separate. Modular
regressions are not a proof of the complex theorem.
"""
from collections import Counter
from itertools import combinations
from math import comb, prod
import random
import numpy as np

P = 1009  # large prime, 1 modulo 3
W = next(w for w in range(2, P) if (w*w+w+1)%P == 0)

def C(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def prediction(t):
    n=len(t); k=(n-3)//2; counts=Counter(t); z=counts.get(0,0)
    s=n-z
    ker=sum(C(z,j)*max(0,C(s,k-j)-C(s,k-j+1)) for j in range(z+1))
    odd=[x for x,c in counts.items() if c%2]
    exceptional=(len(odd)==3 and all(odd) and
                 sum(odd)%P==0 and sum(x*x for x in odd)%P==0)
    extra=prod(C(c,c//2)-C(c,c//2-1) for c in counts.values()) if exceptional else 0
    return ker+extra,exceptional

def rank_mod(a):
    a=a.copy(); rank=0
    for col in range(a.shape[1]):
        rows=np.flatnonzero(a[rank:,col]);
        if not len(rows): continue
        j=rank+rows[0]; a[[rank,j]]=a[[j,rank]]
        a[rank]=(a[rank]*pow(int(a[rank,col]),-1,P))%P
        if rank+1<len(a):
            a[rank+1:]=(a[rank+1:]-a[rank+1:,col,None]*a[rank])%P
        rank+=1
        if rank==len(a): break
    return rank

def matrices(t):
    n=len(t); k=(n-3)//2
    cols=list(combinations(range(n),k)); rows=list(combinations(range(n),k+3))
    idx={v:i for i,v in enumerate(rows)}
    a=np.zeros((2*len(rows),len(cols)),dtype=np.int64)
    for j,S in enumerate(cols):
        rest=sorted(set(range(n))-set(S))
        for T in combinations(rest,3):
            i=idx[tuple(sorted(S+T))]; x,y,z=(t[v] for v in T)
            a[i,j]=2*(x*y+y*z+z*x)%P
            a[i+len(rows),j]=2*(x+y+z)%P
    return a

def check(t):
    a=matrices(t); actual=a.shape[1]-rank_mod(a); expect,exc=prediction(t)
    assert actual==expect,(t,actual,expect)
    return exc

if __name__=='__main__':
    rng=random.Random(94032); tested=exceptional=0
    for n in (3,5,7,9,11):
        cases=[[0]*n,[1]*n,list(range(n)),[0]*(n-1)+[1],
               [1,W,W*W%P]+[2]*(n-3),
               [1,W,W*W%P]+[0]*(n-3),
               [1]*(n-2)+[W,W*W%P]]
        if n>=5: cases.extend([[1,W,W*W%P]+[3,3]+[0]*(n-5),
                               [1,W,W*W%P]+[3,4]+[0]*(n-5)])
        for _ in range(25 if n<=9 else 8):
            choices=rng.sample([0,1,2,3,4,5,W,W*W%P],rng.randrange(1,min(n,8)+1))
            cases.append([rng.choice(choices) for _ in range(n)])
        for t in cases:
            exceptional+=check(t);tested+=1
        print('n',n,'passed',len(cases),flush=True)
    print('passed',tested,'profiles,',exceptional,'cube-root parity cases, p=',P)
