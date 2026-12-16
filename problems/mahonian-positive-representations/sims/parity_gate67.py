#!/usr/bin/env python3
"""Necessary exact 2-adic tests, using existing exact A7/A14 matrices."""
from pathlib import Path
import numpy as np
import sympy as sp
from math import gcd
from functools import reduce
from mak_macro_bound_agent7 import build

def matrices():
    N,As,bs,G,b=build()
    Q=[*As[:4],As[4]-As[3],G];B=[*bs[:4],bs[4]-bs[3],b]
    return np.array(N.tolist(),dtype=np.int64),np.array([np.array(a.tolist(),dtype=np.int64) for a in Q]),np.array([np.array(a,dtype=np.int64).ravel() for a in B])
K=32;inds=np.triu_indices(K,1)
def coeff(q,b):return np.r_[np.diag(q),2*b,2*q[inds]].astype(np.int64)
def sat(rows):
    rows=rows.copy();rounds=0;rows=rows[list(sp.Matrix(rows.tolist()).T.rref()[1])];n=len(rows)
    while True:
        basis={};bad=None
        for i,row in enumerate(rows):
            v=sum(int(t&1)<<j for j,t in enumerate(row));c=1<<i
            while v:
                k=v.bit_length()-1
                if k in basis:v^=basis[k][0];c^=basis[k][1]
                else:basis[k]=(v,c);break
            if not v:bad=(i,c);break
        if bad is None:return rows,rounds
        i,c=bad;s=np.sum(rows[[j for j in range(n) if c>>j&1]],axis=0);assert np.all(s%2==0)
        rows[i]=s//2;rounds+=1;assert rounds<100

def evalforms(Y,forms):
    for f in forms:
        d,b,c=f[:K],f[K:2*K],f[2*K:];A=np.zeros((K,K),dtype=np.int64);A[inds]=c
        v=Y@(d+b)+np.sum((Y@A)*Y,axis=1)
        yield v,A,d,b
def packed(Y):return (Y.astype(np.uint64)@(1<<np.arange(K,dtype=np.uint64)))
def checksys(rows):
    a=np.stack(rows,axis=1).copy();count=len(a);ranks=np.zeros(count,dtype=np.int8)
    for i in range(K):
        mask=np.uint64(1)<<np.uint64(i)
        for k in range(a.shape[1]):
            ids=np.flatnonzero((ranks<=k)&((a[:,k]&mask)!=0))
            if not len(ids):continue
            j=ranks[ids].astype(np.int64);pivot=a[ids,k].copy();a[ids,k]=a[ids,j];a[ids,j]=pivot
            for l in range(a.shape[1]):
                change=(j!=l)&((a[ids,l]&mask)!=0);a[ids[change],l]^=pivot[change]
            ranks[ids]+=1
    return np.all(a!=np.uint64(1<<32),axis=1),ranks

def main():
    N,Q,B=matrices()
    x=np.fromfile('parity_survivors67.bin',dtype='<u4');Y=((x[:,None]>>np.arange(K,dtype=np.uint32))&1).astype(np.int64)
    print('parity start',len(x),flush=True)
    orig=np.array([coeff(q,b) for q,b in zip(Q,B)]);primitive=np.array([f//reduce(gcd,map(int,f)) for f in orig]);saturated,rounds=sat(primitive)
    print('saturated rounds',rounds,'odd cross counts',[int(np.count_nonzero(f[2*K:]%2)) for f in saturated],flush=True)
    forms=np.unique(np.vstack([primitive,saturated]),axis=0)
    keep=np.ones(len(x),dtype=bool)
    for v,A,d,b in evalforms(Y,forms):
        keep&=v%2==0
        if np.all(A%2==0) and np.all(b%2==0):keep&=v%4==0
    x=x[keep];Y=Y[keep];print('saturated parity/independent mod4',len(x),flush=True)
    rows=[]
    for v,A,d,b in evalforms(Y,forms):
        grad=(Y@(A+A.T)+2*Y*d+b)
        if np.all(A%2==0) and np.all(b%2==0):
            assert np.all(v%4==0);row=packed((grad//2+d)%2);rhs=(-v//4)%2
        else:
            assert np.all(v%2==0);row=packed(grad%2);rhs=(-v//2)%2
        rows.append(row|(rhs.astype(np.uint64)<<np.uint64(32)))
    ok,ranks=checksys(rows);x=x[ok];Y=Y[ok];print('mod4 lift compatibility',len(x),'ranks',np.unique(ranks[ok],return_counts=True),flush=True)
    G=sp.Matrix(Q[-1].tolist());R,p=G.rref();assert len(p)==15 and all(v.q==1 for v in R);R=np.array(R[:len(p),:].tolist(),dtype=np.int64)
    macro=Y@R.T%2;keys=macro@np.array([1<<j for j in range(len(p))]);print('macro parity',len(np.unique(keys)),flush=True)
    lifts=np.stack(rows,axis=1)[ok]
    np.savez('parity_gate67.npz',x=x,macro=np.unique(keys),R=R,forms=forms,rows=lifts);x.astype('<u4').tofile('parity_gate67.bin')
    with open('parity_gate_lifts67.bin','wb') as f:
        np.array([len(x),lifts.shape[1]],dtype='<u4').tofile(f)
        rec=np.empty(len(x),dtype=[('r','<u4'),('rows','<u8',(lifts.shape[1],))]);rec['r']=x;rec['rows']=lifts;rec.tofile(f)
    if Path('seeds.txt').exists():
        seeds=[tuple(int(c,36)-12 for c in s) for s in Path('seeds.txt').read_text().split()];free=[i for i in range(34) if i not in (0,8)];known=set(sum((a[i]&1)<<j for j,i in enumerate(free)) for a in seeds)
        assert known<=set(map(int,x));print('known seed parity classes',len(known),'all retained',flush=True)
if __name__=='__main__':main()
