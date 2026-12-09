#!/usr/bin/env python3
"""Exact certificate for the unrestricted planar twelfth-moment bound.
Run: OPENBLAS_NUM_THREADS=1 python planar_twelfth_sos_agent15.py
Optional: --write cert.json; later --read cert.json (no numerical search).
NumPy/SciPy propose a Gram matrix and Cholesky factors; all proof checks
are exact rational arithmetic. A failed numerical search proves nothing.
"""
import argparse
import itertools as it
import json
from collections import defaultdict
from fractions import Fraction as F
from math import comb
import numpy as np
from scipy.linalg import eigh, cholesky


def build():
    n = 7
    d = [F(comb(6, i), 64) for i in range(n)]
    c = F(231, 1024)
    assert sum(d) == 1 and sum(x*x for x in d) == c
    t = {(0,1):F(53,50),(0,2):F(57,50),(0,3):F(69,100),
         (0,4):F(1199,1835),(0,5):F(1),(0,6):F(1),
         (1,2):F(107,100),(1,3):F(132,125),(1,4):F(481,450),
         (1,5):F(473,367),(2,3):F(71,100),(2,4):F(576,625)}
    T = [[F(0)]*n for _ in range(n)]
    for i in range(n):
        T[i][i] = c/d[i]
        for j in range(i+1,n):
            T[i][j] = T[j][i] = t[min((i,j),(n-1-j,n-1-i))]
    for h in range(2,n):
        assert sum(d[i]*d[i+h]*(T[i][i+h]-1) for i in range(n-h)) == 0
    assert sum(d[i]**2*T[i][i] for i in range(n)) == c
    G = [r[:] for r in T]
    for k in range(n):
        assert G[k][k] > 0
        for i in range(k+1,n):
            for j in range(k+1,n): G[i][j] -= G[i][k]*G[k][j]/G[k][k]
    terms = defaultdict(F)
    for p in it.permutations(range(n)):
        if any(abs(i-j)==1 for i,j in enumerate(p)): continue
        v = F((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)))
        delta = F(0); k = [0]*10
        for i,j in enumerate(p):
            if i==j: continue
            v *= T[i][j]*d[i]/c
            delta += 1/T[i][j]-(d[i]+d[j])/(2*c)
            k[i-j-2 if i>j else j-i+3] += 1
        terms[tuple(k)] -= v*delta
    terms = {k:v for k,v in terms.items() if v}
    def cj(k): return k[5:]+k[:5]
    def canon(k): return min(k,cj(k))
    assert len(terms)==280
    assert all(terms.get(cj(k))==v for k,v in terms.items())
    coef = defaultdict(F)
    for k,v in terms.items(): coef[canon(k)] += v
    byfreq = defaultdict(list)
    for deg in range(1,4):
        for seq in it.combinations_with_replacement(range(10),deg):
            k = [0]*10
            for i in seq: k[i]+=1
            w = sum((h+2)*(k[h]-k[h+5]) for h in range(5))
            byfreq[w].append(tuple(k))
    blocks=[]; keys=[]; ids={}; idkeys=[]
    def get(k):
        k=canon(k)
        if k not in ids: ids[k]=len(ids); idkeys.append(k)
        return ids[k]
    for w in range(-3,19):
        B=[(i,k) for i in range(n) for k in byfreq[w+i]]
        if not B: continue
        M=np.full((len(B),len(B)),-1,dtype=np.int32)
        for a,(i,k) in enumerate(B):
            for b,(j,l) in enumerate(B):
                h=i-j
                if abs(h)==1: continue
                v=[x+y for x,y in zip(cj(k),l)]
                if h>0: v[h-2]+=1
                elif h<0: v[-h+3]+=1
                M[a,b]=get(tuple(v))
        assert np.array_equal(M,M.T)
        blocks.append(M);keys.append(B)
    assert all(k in ids for k in coef)
    for h in range(2,7):
        mon=tuple(int(i==h-2) for i in range(10))
        assert any(any(k==mon for i,k in B) for B in keys)
    sizes=[len(M) for M in blocks]
    offsets=np.cumsum([0]+[s*s for s in sizes])
    idx=np.concatenate([M.ravel() for M in blocks]);mask=idx>=0
    R=len(ids); cnt=np.bincount(idx[mask],minlength=R)
    assert np.all(cnt>0) and R==313 and len(idx)==73413 and sum(sizes)==1043
    print('metric exact LDL and harmonic identities PASS; blocks',sizes)
    return sizes,offsets,idx,mask,cnt,[coef[k] for k in idkeys]


def propose(sizes, offsets, idx, mask, cnt, coef):
    b=np.array([float(v) for v in coef]);R=len(coef)
    def aff(v):
        r=(b-np.bincount(idx[mask],weights=v[mask],minlength=R))/cnt
        out=v.copy();out[mask]+=r[idx[mask]];return out
    v=aff(np.zeros(len(idx)))
    for k in range(2000):
        x=np.empty_like(v)
        for i,s in enumerate(sizes):
            l,r=offsets[i:i+2];M=v[l:r].reshape(s,s);M=(M+M.T)/2
            w,Q=eigh(M,check_finite=False,driver='evd')
            x[l:r]=((Q*np.maximum(w,1e-5))@Q.T).ravel()
        y=aff(2*x-v);err=np.linalg.norm(x-y);v+=y-x
        if err<1e-10:
            print('numerical proposal converged at',k);break
    else: raise RuntimeError('No numerical proposal found; no proof.')
    Q=np.rint(x*10**11).astype(np.int64)
    return [int(v) for v in Q]


def verify(data,Q,Ls=None):
    sizes,offsets,idx,mask,cnt,coef=data
    assert len(Q)==len(idx) and all(type(v) is int for v in Q)
    B=10**11;LD=10**10;eta=F(1,2*10**6)
    ints=[0]*len(coef)
    for i,v in zip(idx,Q):
        if i>=0: ints[i]+=v
    cor=[(c-F(s,B))/int(n) for c,s,n in zip(coef,ints,cnt)]
    assert max(map(abs,cor))<F(1,10**9)
    # Re-expand each full matrix entry (not just the correction formula).
    sums=[F(0)]*len(coef)
    for i,v in zip(idx,Q):
        if i>=0: sums[i]+=F(v,B)+cor[i]
    assert sums==coef
    print('exact polynomial identity PASS:',len(coef),'canonical coefficients')
    factors=[];minimum=None;count=0
    if Ls is not None: assert len(Ls)==len(sizes)
    for k,n in enumerate(sizes):
        l,r=map(int,offsets[k:k+2]);I=idx[l:r].reshape(n,n)
        M=[[F(Q[l+i*n+j],B)+(cor[I[i,j]] if I[i,j]>=0 else 0)
            for j in range(n)] for i in range(n)]
        assert all(M[i][j]==M[j][i] for i in range(n) for j in range(n))
        if Ls is None:
            A=np.array(M,dtype=float)
            L=cholesky(A-float(eta)*np.eye(n),lower=True)
            Li=np.rint(L*LD).astype(np.int64).tolist()
        else: Li=Ls[k]
        assert len(Li)==n and all(len(row)==n and all(type(v) is int for v in row) for row in Li)
        LX=np.array(Li,dtype=object);LL=LX@LX.T
        for i in range(n):
            row=[M[i][j]-F(int(LL[i,j]),LD**2) for j in range(n)]
            gap=row[i]-sum(abs(v) for j,v in enumerate(row) if j!=i)
            assert gap>0,(k,i,gap)
            minimum=gap if minimum is None else min(minimum,gap);count+=1
        factors.append(Li)
    assert count==1043
    print('exact strict positivity PASS:',count,'rows; min gap',float(minimum))
    print('UNRESTRICTED PLANAR p=12 CERTIFICATE PASS')
    return factors


def main():
    p=argparse.ArgumentParser();p.add_argument('--read');p.add_argument('--write');a=p.parse_args()
    data=build()
    if a.read:
        with open(a.read) as f: obj=json.load(f)
        Q,Ls=obj['Q'],obj['L']
    else: Q=propose(*data);Ls=None
    Ls=verify(data,Q,Ls)
    if a.write:
        with open(a.write,'w') as f: json.dump({'Q':Q,'L':Ls},f,separators=(',',':'))

if __name__=='__main__': main()
