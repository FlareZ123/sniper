#!/usr/bin/env python3
"""Verify the explicit pure-2 extreme-restriction certificates.
Uses integer arithmetic only; rooted equitable refinement is a sufficient,
not necessary, exact automorphism-group certificate. Requires numpy.
"""
from functools import lru_cache
from itertools import product
from pathlib import Path
import numpy as np

def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for i in range(lo,n+1):
            for p in partitions(n-i,i):
                yield (i,)+p

@lru_cache(None)
def tables(p):
    ds=tuple(2**i for i in p)
    pts=list(product(*(range(d) for d in ds)))
    idx={x:i for i,x in enumerate(pts)}
    n=len(pts)
    add=np.array([[idx[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in pts] for x in pts])
    neg=np.array([idx[tuple(-a%d for a,d in zip(x,ds))] for x in pts])
    vrep=[0]+[idx[tuple(int(j==p.index(e)) for j in range(len(p)))] for e in sorted(set(p))]
    c=[i for i in range(n) if add[i,i]==0]
    return n,add,neg,vrep,c

def mask(s,n):
    x=int(s,16)
    assert 0<=x<1<<n
    return {i for i in range(n) if x>>i&1}

def exact(A):
    """Distinguish both parts and row 0, then refine exact neighbor counts."""
    n=len(A)
    A=A.astype(np.int16)
    adj=np.block([[np.zeros_like(A),A],[A.T,np.zeros_like(A)]])
    c=np.array([2]+[0]*(n-1)+[1]*n)
    old=0
    while True:
        k=int(max(c))+1
        if k==2*n: return True
        if k<=old: return False
        old=k
        counts=adj @ np.eye(k,dtype=np.int16)[c]
        sig=np.concatenate([c[:,None],counts],axis=1)
        _,c=np.unique(sig,axis=0,return_inverse=True)

def connected(A):
    n=len(A)
    seen={0}; stack=[0]
    while stack:
        i=stack.pop()
        ns=(np.flatnonzero(A[i])+n if i<n else np.flatnonzero(A[:,i-n]))
        for j in ns:
            j=int(j)
            if j not in seen:
                seen.add(j);stack.append(j)
    return len(seen)==2*n

def allowed(n,add,neg,v):
    D=set(map(int,np.diag(add)))
    L=D|{int(add[v,x]) for x in D}
    return L

def expected():
    R=set(); minus=set(); plus=set()
    for t in range(3,8):
        for p in partitions(t):
            if len(p)<2 or p[-1]==1:continue
            n,A,N,vs,cs=tables(p)
            for v in vs:
                L=allowed(n,A,N,v)
                if p==(1,2) and v!=0:continue
                if t>=5 and n>2*len(L):
                    R.add((p,v))
                else:
                    minus.update((p,v,c) for c in cs)
            if p in [(1,2),(1,1,2)]:
                plus.update((p,c,c) for c in cs)
    return {"R":R,"-":minus,"+":plus}

def main():
    exp=expected();done={k:set() for k in exp}
    data=Path(__file__).with_name("pure2-extreme-agent43.txt")
    for line in data.read_text().splitlines():
        if not line or line.startswith("#"):continue
        if line.startswith("["):
            mode=line[1:-1];continue
        p,v,*rest=line.split();p=tuple(map(int,p));v=int(v)
        n,A,N,vs,cs=tables(p)
        D=A[N[:,None],np.arange(n)[None,:]]
        if mode=="R":
            R=mask(rest[0],n);key=(p,v)
            assert R.isdisjoint(allowed(n,A,N,v))
            assert n-8>2*len(R)
            M=np.isin(D,list(R))
            assert exact(M) and connected(M)
        else:
            c=int(rest[0]);R=mask(rest[1],n);W=mask(rest[2],n)
            key=(p,v,c)
            beta=N if mode=="-" else np.arange(n)
            DD={int(A[beta[x],N[x]]) for x in range(n)}
            forbidden=DD|{int(A[v,x]) for x in DD}
            assert R.isdisjoint(forbidden)
            assert {int(N[beta[x]]) for x in R}==R
            assert {int(A[beta[x],A[v,c]]) for x in W}==W
            M=np.block([[np.isin(D,list(R)),~np.isin(A,list(W))],
                        [~np.isin(A[A,c],list(W)),np.isin(D,list(R))]])
            sig=np.concatenate([beta,n+A[beta,v]])
            assert np.array_equal(sig[sig],np.arange(2*n))
            G=M[:,sig]
            assert np.array_equal(G,G.T) and not G.diagonal().any()
            assert exact(M) and connected(M)
        assert key in exp[mode] and key not in done[mode], (mode,key)
        done[mode].add(key)
    assert done==exp
    assert {k:len(v) for k,v in done.items()}=={"R":67,"-":108,"+":12}
    print("PASS: 67 constrained Haar sets, 108 inversion realizations, 12 identity realizations.")

if __name__=="__main__":main()
