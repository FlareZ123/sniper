#!/usr/bin/env python3
"""Exact unrestricted planar p=14 certificate. Run without python -O.
OPENBLAS_NUM_THREADS=1 python planar_fourteenth_sos_agent15.py --write cert.json
OPENBLAS_NUM_THREADS=1 python planar_fourteenth_sos_agent15.py --read cert.json
Only candidate generation uses floating point. Verification is exact rational.
"""
import argparse
import itertools as it
import json
from collections import defaultdict
from fractions import Fraction as F
from math import comb
import numpy as np
from scipy.linalg import eigh,cholesky
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import factorized


def build():
    m=7;n=8;hc=6;nv=12
    d=[F(comb(m,i),2**m) for i in range(n)];c=sum(x*x for x in d)
    assert c==F(429,2048) and sum(d)==1
    t={(0,1):F(5),(0,2):F(164021,71516),(0,3):F(163592,142963),
       (0,4):F(5239,6499),(0,5):F(1430,1857),(0,6):F(1),(0,7):F(1),
       (1,2):F(917,500),(1,3):F(181753,143032),(1,4):F(146289,142963),
       (1,5):F(6799,6499),(1,6):F(741,619),(2,3):F(91,100),
       (2,4):F(124839,143032),(2,5):F(135993,142963),(3,4):F(703,1000)}
    T=[[F(0)]*n for _ in range(n)]
    for i in range(n):
        T[i][i]=c/d[i]
        for j in range(i+1,n):T[i][j]=T[j][i]=t[min((i,j),(n-1-j,n-1-i))]
    for h in range(2,n):assert sum(d[i]*d[i+h]*(T[i][i+h]-1) for i in range(n-h))==0
    assert sum(d[i]**2*T[i][i] for i in range(n))==c
    G=[row[:] for row in T]
    for k in range(n):
        assert G[k][k]>0
        for i in range(k+1,n):
            for j in range(k+1,n):G[i][j]-=G[i][k]*G[k][j]/G[k][k]
    terms=defaultdict(F)
    for p in it.permutations(range(n)):
        if any(abs(i-j)==1 for i,j in enumerate(p)):continue
        v=F((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)))
        delta=F(0);k=[0]*nv
        for i,j in enumerate(p):
            if i==j:continue
            v*=T[i][j]*d[i]/c;delta+=1/T[i][j]-(d[i]+d[j])/(2*c)
            k[i-j-2 if i>j else j-i-2+hc]+=1
        terms[tuple(k)]-=v*delta
    terms={k:v for k,v in terms.items() if v}
    def cj(k):return k[hc:]+k[:hc]
    def canon(k):return min(k,cj(k))
    assert len(terms)==1340 and all(terms.get(cj(k))==v for k,v in terms.items())
    coef=defaultdict(F)
    for k,v in terms.items():coef[canon(k)]+=v
    byfreq=defaultdict(list)
    for deg in range(1,5):
        for seq in it.combinations_with_replacement(range(nv),deg):
            k=[0]*nv
            for i in seq:k[i]+=1
            w=sum((h+2)*(k[h]-k[h+hc]) for h in range(hc))
            byfreq[w].append(tuple(k))
    blocks=[];keys=[];ids={};idkeys=[];neg=[]
    def get(k):
        k=canon(k)
        if k not in ids:ids[k]=len(ids);idkeys.append(k)
        return ids[k]
    for w in range(-3,22):
        B=[(i,k) for i in range(n) for k in byfreq[w+i] if sum(k)<=3]
        if not B:continue
        M=np.full((len(B),len(B)),-1,dtype=np.int32)
        for a,(i,k) in enumerate(B):
            for b,(j,l) in enumerate(B):
                h=i-j
                if abs(h)==1:continue
                v=[x+y for x,y in zip(cj(k),l)]
                if h>0:v[h-2]+=1
                elif h<0:v[-h-2+hc]+=1
                M[a,b]=get(tuple(v))
        assert np.array_equal(M,M.T)
        blocks.append(M);keys.append(B);neg.append(np.full(M.shape,-1,dtype=np.int32))
    for h in range(2,n):
        mon=tuple(int(i==h-2) for i in range(nv));assert any(any(k==mon for i,k in B) for B in keys)
    for w in range(0,29):
        B=byfreq[w]
        if not B:continue
        M=np.empty((len(B),len(B)),np.int32)
        for a,k in enumerate(B):
            for b,l in enumerate(B):M[a,b]=get(tuple(x+y for x,y in zip(cj(k),l)))
        assert np.array_equal(M,M.T)
        blocks.append(M);neg.append(np.full(M.shape,-1,dtype=np.int32))
    baseN=len(blocks)
    for h in range(2,n):
        for w in range(0,22):
            B=[k for k in byfreq[w] if sum(k)<=3]
            if not B:continue
            M=np.empty((len(B),len(B)),np.int32);Neg=np.empty_like(M)
            for a,k in enumerate(B):
                for b,l in enumerate(B):
                    p=[x+y for x,y in zip(cj(k),l)];M[a,b]=get(tuple(p))
                    p[h-2]+=1;p[h-2+hc]+=1;Neg[a,b]=get(tuple(p))
            assert np.array_equal(M,M.T) and np.array_equal(Neg,Neg.T)
            blocks.append(M);neg.append(Neg)
    assert all(k in ids for k in coef)
    R=len(ids);sizes=[len(M) for M in blocks];offsets=np.cumsum([0]+[s*s for s in sizes])
    idx=np.concatenate([M.ravel() for M in blocks]);nidx=np.concatenate([M.ravel() for M in neg])
    baseLen=offsets[baseN];baseMask=idx[:baseLen]>=0
    baseCnt=np.bincount(idx[:baseLen][baseMask],minlength=R);assert np.all(baseCnt>0)
    assert len(blocks)==186 and baseN==54 and sum(sizes)==4176 and len(idx)==270832 and R==1615
    print('metric exact LDL and harmonic identities PASS; blocks',len(blocks))
    return sizes,offsets,idx,nidx,baseN,baseLen,baseCnt,[coef[k] for k in idkeys]


def propose(data):
    sizes,offsets,idx,nidx,baseN,baseLen,baseCnt,coef=data
    b=np.array([float(v) for v in coef]);R=len(coef);mask=idx>=0;nm=nidx>=0
    col=np.arange(len(idx));rows=np.r_[idx[mask],nidx[nm]];cols=np.r_[col[mask],col[nm]]
    vals=np.r_[np.ones(mask.sum()),-np.ones(nm.sum())]
    A=coo_matrix((vals,(rows,cols)),shape=(R,len(idx))).tocsr();AT=A.T.tocsr()
    solve=factorized((A@AT).tocsc())
    def aff(v):return v+AT@solve(b-A@v)
    v=aff(np.zeros(len(idx)))
    for k in range(3000):
        x=np.empty_like(v)
        for i,s in enumerate(sizes):
            l,r=offsets[i:i+2];M=v[l:r].reshape(s,s);M=(M+M.T)/2
            w,Q=eigh(M,check_finite=False,driver='evd')
            x[l:r]=((Q*np.maximum(w,1e-7))@Q.T).ravel()
        y=aff(2*x-v);v+=y-x
        if k%100==0 or k==2999:
            y=aff(x)
            # Affine projection of the PSD proposal can already lie in the interior.
            # These Cholesky calls only screen a numerical candidate.
            try:
                for i,s in enumerate(sizes):
                    l,r=offsets[i:i+2];M=y[l:r].reshape(s,s);M=(M+M.T)/2
                    cholesky(M-5e-8*np.eye(s),lower=True)
                    y[l:r]=M.ravel()
            except np.linalg.LinAlgError:continue
            print('numerical proposal found at iteration',k);return [int(q) for q in np.rint(y*10**14).astype(np.int64)]
    raise RuntimeError('No numerical proposal found; no proof.')


def verify(data,Q,Ls=None):
    sizes,offsets,idx,nidx,baseN,baseLen,baseCnt,coef=data
    assert len(Q)==len(idx) and all(type(v) is int for v in Q)
    B=10**14;LD=10**12;eta=F(1,2*10**8);R=len(coef)
    ints=[0]*R
    for i,j,v in zip(idx,nidx,Q):
        if i>=0:ints[i]+=v
        if j>=0:ints[j]-=v
    cor=[(c-F(s,B))/int(n) for c,s,n in zip(coef,ints,baseCnt)]
    assert max(map(abs,cor))<F(1,10**10)
    sums=[F(0)]*R
    for k,(i,j,v) in enumerate(zip(idx,nidx,Q)):
        if i>=0:sums[i]+=F(v,B)+(cor[i] if k<baseLen else 0)
        if j>=0:sums[j]-=F(v,B)
    assert sums==coef
    print('exact polynomial identity PASS:',R,'canonical coefficients')
    factors=[];minimum=None;count=0
    if Ls is not None:assert len(Ls)==len(sizes)
    for k,n in enumerate(sizes):
        l,r=map(int,offsets[k:k+2]);I=idx[l:r].reshape(n,n)
        M=[[F(Q[l+i*n+j],B)+(cor[I[i,j]] if k<baseN and I[i,j]>=0 else 0)
            for j in range(n)] for i in range(n)]
        assert all(M[i][j]==M[j][i] for i in range(n) for j in range(n))
        if Ls is None:
            L=cholesky(np.array(M,dtype=float)-float(eta)*np.eye(n),lower=True)
            Li=np.rint(L*LD).astype(np.int64).tolist()
        else:Li=Ls[k]
        assert len(Li)==n and all(len(row)==n and all(type(v) is int for v in row) for row in Li)
        LX=np.array(Li,dtype=object);LL=LX@LX.T
        for i in range(n):
            row=[M[i][j]-F(int(LL[i,j]),LD**2) for j in range(n)]
            gap=row[i]-sum(abs(v) for j,v in enumerate(row) if j!=i)
            assert gap>0,(k,i,gap)
            minimum=gap if minimum is None else min(minimum,gap);count+=1
        factors.append(Li)
    assert count==4176
    print('exact strict positivity PASS:',count,'rows; min gap',float(minimum))
    print('UNRESTRICTED PLANAR p=14 CERTIFICATE PASS')
    return factors


def main():
    p=argparse.ArgumentParser();p.add_argument('--read');p.add_argument('--write');a=p.parse_args()
    data=build()
    if a.read:
        with open(a.read) as f:obj=json.load(f)
        Q,Ls=obj['Q'],obj['L']
    else:Q=propose(data);Ls=None
    Ls=verify(data,Q,Ls)
    if a.write:
        with open(a.write,'w') as f:json.dump({'Q':Q,'L':Ls},f,separators=(',',':'))

if __name__=='__main__':main()
