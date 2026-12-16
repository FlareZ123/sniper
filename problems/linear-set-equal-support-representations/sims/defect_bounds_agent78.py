#!/usr/bin/env python3
"""Exact and seeded diagnostics for sparse-defect / core-SCC bounds.
Uses projection_spectrum_agent78.py and NumPy. Run from the same directory.
"""
from collections import Counter
from itertools import product
from math import gcd
import numpy as np
from projection_spectrum_agent78 import Field,adjoint


def partitions(n):
    def rec(a,m):
        if len(a)==n:
            yield tuple(a);return
        for x in range(m+2):yield from rec(a+[x],max(m,x))
    yield from rec([0],0)


def sccs(a):
    n=len(a)
    reach=[sum(1<<j for j in range(1,n) if j==i or a[(j-i)%n]!=a[-i%n])
           for i in range(1,n)]
    for k in range(1,n):
        for i in range(1,n):
            if reach[i-1]>>k&1:reach[i-1]|=reach[k-1]
    seen=set(); comps=[]
    for i in range(1,n):
        if i in seen:continue
        c={j for j in range(1,n) if reach[i-1]>>j&1 and reach[j-1]>>i&1}
        seen.update(c);comps.append(c)
    return comps,reach


def flat(a):
    n=len(a)
    return len(set(a[1:]))==1 or any(
        all(len({a[r+k*d] for k in range(n//d)})==1 for r in range(1,d))
        for d in range(2,n) if n%d==0)


def partition_checks():
    total=0
    for n in range(3,11):
        count=0
        for a in partitions(n):
            comps,reach=sccs(a)
            assert (len(comps)>1)==flat(a)
            for i in range(1,n):
                if gcd(i,n)==1:
                    c=next(c for c in comps if i in c)
                    assert reach[i-1]==sum(1<<j for j in c)
            count+=1
        total+=count
        print(f'coefficient partitions b={n}: {count} SCC/flatness and primitive-sink PASS')
    print('TOTAL partitions',total)


def proper_module(F,Q,b,a):
    A=[[F.power(a[(j-i)%b],Q**i) for j in range(b)] for i in range(b)]
    for m in range(1,1<<b):
        X=[i for i in range(b) if m>>i&1];Y=[i for i in range(b) if not m>>i&1]
        if len(X)<2 or not Y:continue
        if all(len({A[i][j] for i in X})==1 and len({A[j][i] for i in X})==1 for j in Y):return True
    return False


def scan(p,mod,Q,b,limit=None,seed=787):
    f=Field(p,mod);R=f.R;E=[x for x in range(R) if f.power(x,Q)==x]
    trace=[f.sum(f.power(x,Q**i) for i in range(b)) for x in range(R)]
    reps=[];seen=set()
    for x in range(1,R):
        if trace[x] or x in seen:continue
        reps.append(x);seen.update(f.mul[e][x] for e in E if e)
    M=len(reps);assert M==(Q**(b-1)-1)//(Q-1)
    add=np.array(f.add,dtype=np.int32);mul=np.array(f.mul,dtype=np.int32)
    pw=np.array([[f.power(x,Q**i) for x in range(R)] for i in range(b)],dtype=np.int32)
    slopes=np.array([[f.mul[f.power(x,Q**i)][f.inv[x]] for x in reps] for i in range(b)],dtype=np.int32)
    n=R**(b-1);N=n if limit is None else min(n,limit)
    rg=np.random.default_rng(seed);freq=Counter();examples={};low=0;sharp_primitive=None
    threshold=Q**(b-2)-(Q**(b-2)-1)//(Q-1)
    for start in range(0,N,8192):
        count=min(N-start,8192)
        if N==n:
            idx=np.arange(start,start+count,dtype=np.int64)
            a=np.array([np.zeros(count,dtype=np.int64)]+[idx//(R**i)%R for i in range(b-1)],dtype=np.int32).T
        else:
            a=rg.integers(0,R,size=(count,b),dtype=np.int32);a[:,0]=0
        ad=np.array([pw[i][a[:,(-i)%b]] for i in range(b)],dtype=np.int32).T
        v=np.zeros((count,M),dtype=np.int32);w=v.copy()
        for i in range(1,b):
            v=add[v,mul[a[:,i,None],slopes[i,None,:]]];w=add[w,mul[ad[:,i,None],slopes[i,None,:]]]
        matched=np.zeros(count,dtype=np.int32)
        for i in range(M):
            left=np.sum(v[:,:i+1]==v[:,i,None],axis=1);right=np.sum(w==v[:,i,None],axis=1)
            matched+=left<=right
        D=M-matched
        assert np.all((D==0)==np.all(a==ad,axis=1))
        if Q>=3:
            if b%2==0:assert np.all((D==0)|(D>=Q**(b//2-1)))
            ids=np.flatnonzero((D>0)&(D<threshold));low+=len(ids)
            for i in ids:assert proper_module(f,Q,b,a[i].tolist())
            if sharp_primitive is None:
                for i in np.flatnonzero(D==threshold):
                    if not proper_module(f,Q,b,a[i].tolist()):
                        sharp_primitive=a[i].tolist();break
        for d,c in zip(*np.unique(D,return_counts=True)):
            freq[int(d)]+=int(c)
            if d not in examples:examples[int(d)]=a[np.where(D==d)[0][0]].tolist()
    dmin=min(i for i in freq if i>0)
    print(f'Q={Q}, b={b}, tested={N} ({"exhaustive a0=0" if N==n else "seeded sample"}), min+ D={dmin}, example={examples[dmin]}, low positive D with module={low}, primitive threshold={threshold}, sharp primitive example={sharp_primitive} PASS',flush=True)


if __name__=='__main__':
    partition_checks()
    scan(2,[1,1,0,0],2,4)
    scan(2,[1,0,1,0,0],2,5)
    scan(3,[2,1,0,0],3,4)
    scan(2,[1,1,0,1,1,0,0,0],4,4,500000)
    scan(3,[1,0,0,0,2],3,5,500000)
