#!/usr/bin/env python3
"""Exact four-eigenvalue Seidel-switch exclusion. Python 3 + NumPy.
Generates all unlabeled base graphs through seven vertices; extends to eight.
No external graph catalog, floating-point, or switched-graph isomorphism needed.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product
from math import lcm
import numpy as np

SPEC = {(12,4):(4,2,0,-2),(18,7):(7,4,1,-2),(18,10):(10,4,1,-2),
        (24,10):(10,4,2,-2),(24,14):(14,4,2,-2)}
MULT = {(12,4):(1,3,3,5),(18,7):(1,2,5,10),(18,10):(1,2,4,11),
        (24,10):(1,4,3,16),(24,14):(1,4,2,17)}
ROOT = {12:[-32]*3+[-16]*3+[0]*2, 18:[-48]*2+[-24]*5+[0],
        24:[-48]*4+[-32]*3+[0]}
TRACE = {n:[sum(x**j for x in roots) for j in range(1,9)] for n,roots in ROOT.items()}

def canon(rows):
    """Canonical integer adjacency word, considering all orders inside stable color cells."""
    n=len(rows)
    cells=[tuple(range(n))]
    while True:
        masks=[sum(1<<j for j in c) for c in cells]
        new=[]
        for c in cells:
            buckets=defaultdict(list)
            for i in c:buckets[tuple((rows[i]&m).bit_count() for m in masks)].append(i)
            new.extend(tuple(buckets[k]) for k in sorted(buckets))
        if new==cells:break
        cells=new
    best=None
    for orders in product(*(permutations(c) for c in cells)):
        order=sum(orders,())
        word=0
        for i in range(n):
            for j in range(i):word=2*word+((rows[order[i]]>>order[j])&1)
        if best is None or word<best:best=word
    return best

def extend(rows,mask):
    n=len(rows)
    return tuple(x|(((mask>>i)&1)<<n) for i,x in enumerate(rows))+(mask,)

def bases7():
    graphs=[()]
    for n in range(1,8):
        out={}
        for rows in graphs:
            for mask in range(1<<(n-1)):
                r=extend(rows,mask);out.setdefault(canon(r),r)
        graphs=list(out.values())
        print('unlabeled',n,len(graphs),flush=True)
    assert len(graphs)==1044
    return graphs

def bases8():
    seen=defaultdict(set); raw=Counter(); passed=Counter(); unique=Counter()
    M=np.ones((8,8),dtype=np.int64)-8*np.eye(8,dtype=np.int64)
    for rows in bases7():
        m0=sum(x.bit_count() for x in rows)//2
        for mask in range(128):
            n=m0+mask.bit_count()
            if n not in ROOT:continue
            raw[n]+=1;r=extend(rows,mask)
            A=np.array([[(x>>j)&1 for j in range(8)] for x in r],dtype=np.int64)
            Q=A+np.diag(A.sum(axis=1));C=M@Q
            norm=int(np.max(np.sum(np.abs(C),axis=1)))
            assert 8*norm**8<2**63
            V=C.copy();ok=True
            for j,t in enumerate(TRACE[n]):
                if int(np.trace(V))!=t:ok=False;break
                if j<7:V=V@C
            if not ok:continue
            passed[n]+=1;key=canon(r)
            if key in seen[n]:continue
            seen[n].add(key);unique[n]+=1
            yield n,A,key
    print('base enumerated',dict(sorted(raw.items())),'spectral passes',dict(sorted(passed.items())),
          'distinct bases',dict(sorted(unique.items())),flush=True)

def rref(A):
    R=[[Fraction(int(x)) for x in row] for row in A];n=len(R);p=[]
    for j in range(n):
        i=len(p);k=next((k for k in range(i,n) if R[k][j]),None)
        if k is None:continue
        R[i],R[k]=R[k],R[i];q=R[i][j];R[i]=[x/q for x in R[i]]
        for k in range(n):
            if k!=i and R[k][j]:
                q=R[k][j];R[k]=[x-q*y for x,y in zip(R[k],R[i])]
        p.append(j)
    return R,p

def signs(S,sigma):
    n=len(S);R,p=rref(S-sigma*np.eye(n,dtype=np.int64));f=[j for j in range(n) if j not in p]
    if not f:return
    den=lcm(*(x.denominator for row in R for x in row))
    C=np.array([[-int(den*R[i][j]) for j in f] for i in range(len(p))],dtype=np.int64).reshape((len(p),len(f)))
    assert int(np.max(np.abs(C),initial=0))*len(f)<2**62 and den<2**62
    for start in range(0,1<<(len(f)-1),4096):
        masks=np.arange(start,min(start+4096,1<<(len(f)-1)),dtype=np.int64)
        X=np.ones((len(masks),len(f)),dtype=np.int64)
        for j in range(1,len(f)):X[:,j]=2*((masks>>(j-1))&1)-1
        Y=X@C.T;good=np.all(np.abs(Y)==den,axis=1)
        for x,y in zip(X[good],Y[good]):
            z=np.empty(n,dtype=np.int64);z[f]=x;z[p]=y//den
            assert np.all(S@z==sigma*z)
            yield z

def projection(A,e,spec):
    I=np.eye(len(A),dtype=np.int64);P=I.copy()
    for t in spec:
        if t!=e:P=P@(A-t*I)
    return P

def exclude(A,k):
    n=len(A);spec=SPEC[n,k];P=[projection(A,e,spec) for e in spec]
    for e,m,Q in zip(spec,MULT[n,k],P):
        d=1
        for t in spec:
            if t!=e:d*=e-t
        assert np.all(A@Q==e*Q) and int(np.trace(Q))==m*d
        assert np.max(np.abs(Q),initial=0)<2**16
    reasons=[]
    for i in range(1,4):
        U=P[i]
        if len(set(map(tuple,U)))<n:reasons.append('duplicate');continue
        other=[j for j in range(1,4) if j!=i]
        missing=set(other)
        # If both remaining spaces get a nonzero quadratic projection, no full ordering.
        for a in range(n):
            for b in range(a,n):
                x=U[:,a]*U[:,b]
                missing={j for j in missing if not np.any(P[j]@x)}
                if not missing:break
            if not missing:break
        if not missing:reasons.append('both');continue
        if len(missing)==2:reasons.append('neither');continue
        j=next(j for j in other if j not in missing)
        mi=MULT[n,k][i];mj=MULT[n,k][j]
        if 1+mi+mj>(mi+1)*(mi+2)//2:reasons.append('degree2-bound');continue
        raise AssertionError(('unexcluded',n,k,spec[i],missing,A.tolist()))
    return tuple(reasons)

def main():
    counts=Counter();why=Counter()
    for n,H,key in bases8():
        ed=[(i,j) for i in range(8) for j in range(i) if H[i,j]]
        B=np.zeros((8,n),dtype=np.int64)
        for a,(i,j) in enumerate(ed):B[i,a]=B[j,a]=1
        J=np.ones((n,n),dtype=np.int64);I=np.eye(n,dtype=np.int64);S=J+3*I-2*B.T@B
        for (n0,k),spec in SPEC.items():
            if n!=n0:continue
            c=0
            for z in signs(S,n-1-2*k):
                A=(J-I-S*z[:,None]*z[None,:])//2
                assert np.all(A.sum(axis=1)==k) and np.all((A==0)|(A==1)) and np.all(np.diag(A)==0)
                r=exclude(A,k);counts[n,k]+=1;why[n,k,r]+=1;c+=1
            print('base',n,key,'degree',k,'switches',c,flush=True)
    print('switches',dict(sorted(counts.items())),flush=True)
    print('reasons',dict(sorted(why.items())),flush=True)
    print('PASS: no full Q-ordering in any of the five spectra among all switches.',flush=True)
if __name__=='__main__':main()
