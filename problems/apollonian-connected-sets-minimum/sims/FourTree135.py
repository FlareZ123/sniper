#!/usr/bin/env python3
"""Finite exact scalar 4-tree comparison certificate; see FourTree135.md."""
import numpy as np
from itertools import permutations, product
from functools import lru_cache
K=4;M=16;P=list(permutations(range(K)))
# All upper subsets of the nonempty subset poset.
U=[]
for m in range(1,1<<(M-1)):
    if all(not(m>>(s-1)&1) or all(m>>(t-1)&1 for t in range(1,M) if s&t==s) for s in range(1,M)):
        U.append([int(bool(m>>(s-1)&1)) for s in range(1,M)])
U=np.array(U,dtype=np.int64).T;assert U.shape==(15,166)
ranks=np.array([[max((p[i] for i in range(K) if s>>i&1),default=-1) for s in range(M)] for p in P])
@lru_cache(None)
def abc(n):
    if n==0:return (1,)*K
    a=abc(n-1);return (1+a[-1],)+tuple(x+a[-1] for x in a[:-1])
@lru_cache(None)
def sig(n):
    v=np.array((1,)+abc(n));return v[ranks+1]
R=np.array([[sum((s>>i&1)<<j for j,i in enumerate(t for t in range(K) if t!=d)) for s in range(1,M)] for d in range(K)])
@lru_cache(None)
def basis(start):return np.stack([sig(start)]+[sig(i+1)-sig(i) for i in range(start,start+4)],axis=1)
@lru_cache(None)
def targ(d,start):
    shape=(5,)*d
    x=np.array([sig(sum(t)+start)[:,1:]@U for t in product(range(5),repeat=d)]).reshape(shape+(24,166))
    for ax in range(d):x=np.concatenate([np.take(x,[0],axis=ax),np.diff(x,axis=ax)],axis=ax)
    return x.reshape(-1,24,166)
import time
PI={p:i for i,p in enumerate(P)}
T={}
for perm in P:
    rows=[]
    for d in range(4):
        old=[i for i in range(4) if i!=d];new=sorted(perm[i] for i in old)
        loc=[new.index(perm[i]) for i in old]+[3]
        row=[]
        for p in P:
            q=[None]*4
            for i,j in enumerate(loc):q[j]=p[i]
            row.append(PI[tuple(q)])
        rows.append(row)
    T[perm]=rows

def orbit(bs):
    for perm in P:
        q=[-1]*4
        for d,p in enumerate(bs):
            if p>=0:q[perm[d]]=T[perm][d][p]
        yield tuple(q)

def check_fast(bs,regions,parallel=False):
    d=sum(r<0 for r in regions);shape=(5,)*d+(15,);a=np.ones(shape,dtype=np.int64);b=np.ones(shape,dtype=np.int64);ax=0
    for i,(p,r) in enumerate(zip(bs,regions)):
        if r==0:continue
        ss=basis(-r)[p] if r<0 else sig(r)[p][None,:]
        view=[1]*d+[15]
        if r<0:view[ax]=5;ax+=1
        if parallel:a*=ss[:,1:].reshape(view)
        else:
            a*=ss[:,R[i]].reshape(view);b*=ss[:,R[i]+8].reshape(view)
    x=((a if parallel else a+b).reshape(-1,15)@U);y=targ(d,sum(map(abs,regions))+(not parallel))
    if sum(r!=0 for r in regions)>=2:
        assert x[0,-1]>y[0,0,-1],(bs,regions,'strict')
    cand=np.flatnonzero(np.all(x[0,None,:]>=y[0],axis=1))
    return any(np.all(x>=y[:,p,:]) for p in cand)

def split_fast(bs,t,parallel=False):
    ranges=[(0,) if p<0 else (*range(1,t),-t) for p in bs]
    return all(check_fast(bs,r,parallel) for r in product(*ranges))
if __name__=='__main__':
 t=time.monotonic();counts={};bad=[]
 for bs in product(range(-1,24),repeat=2):
    for threshold in (1,2):
        if split_fast(bs,threshold,True):counts[threshold]=counts.get(threshold,0)+1;break
    else:bad.append(bs)
 print('PAR',counts,'bad',bad,'secs',time.monotonic()-t,flush=True)
 for active in range(5):
    seen=set();counts={};bad=[];t=time.monotonic();rep=0
    for ps in product(range(24),repeat=active):
        bs=ps+(-1,)*(4-active)
        if bs in seen:continue
        orb=set(orbit(bs));seen.update(orb);rep+=1
        for threshold in (1,2):
            if split_fast(bs,threshold):counts[threshold]=counts.get(threshold,0)+1;break
        else:bad.append(bs); print('FAIL',active,bs,flush=True);break
        if rep%1000==0:print('active',active,'reps',rep,'seen',len(seen),'counts',counts,'secs',time.monotonic()-t,flush=True)
    print('TET',active,'reps',rep,'seen',len(seen),'expected',__import__('math').comb(4,active)*24**active,'counts',counts,'bad',bad,'secs',time.monotonic()-t,flush=True)
