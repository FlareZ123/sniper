#!/usr/bin/env python3
"""Exact replay of a full binary-plane moment certificate.
Run from sims/: c++ -O3 -std=c++17 exact_full_pair16.cpp -lgmpxx -lgmp -o /tmp/full_pair16
                  python verify_full_pair16.py /tmp/full_pair16
Requires NumPy for bounded modular rank arithmetic; no numerical SDP solver.
"""
import base64, gzip, json, subprocess, sys
from pathlib import Path
from itertools import combinations
from fractions import Fraction as F
from math import comb, factorial, prod
from functools import lru_cache
import numpy as np

@lru_cache(None)
def mons(d,k):
    if d==1: return ((k,),)
    return tuple((a,)+b for a in range(k+1) for b in mons(d-1,k-a))

def power(v,k):
    return {a:factorial(k)//prod(factorial(e) for e in a)*prod(x**e for x,e in zip(v,a)) for a in mons(len(v),k)}

def matrix(v):
    n,d=len(v),len(v[0]); pairs=list(combinations(range(n),2)); m=len(pairs)
    idx={a:i for i,a in enumerate(mons(d,6))}; powers=[[power(u,k) for k in range(7)] for u in v]
    C=np.zeros((len(idx),7*m+n),dtype=np.int64)
    for h,(i,j) in enumerate(pairs):
        for k in range(7):
            for a,x in powers[i][6-k].items():
                if not x: continue
                for b,y in powers[j][k].items():
                    if y: C[idx[tuple(s+t for s,t in zip(a,b))],7*h+k]+=comb(6,k)*x*y
    for i in range(n):
        for a,x in powers[i][6].items(): C[idx[a],7*m+i]=x
    # 15 times (sum l_i^4)(sum l_i^2).
    rhs=15*C[:,7*m:].sum(axis=1)+C[:,2:7*m:7].sum(axis=1)+C[:,4:7*m:7].sum(axis=1)
    return C,rhs,m

def rank_mod(a,p=1009):
    a=np.asarray(a,dtype=np.int64).copy()%p; m,n=a.shape; r=0
    for c in range(n):
        q=np.flatnonzero(a[r:,c])
        if not len(q): continue
        j=r+int(q[0]);a[[r,j]]=a[[j,r]]
        a[r,c:]=a[r,c:]*pow(int(a[r,c]),-1,p)%p
        if r+1<m:
            j=np.flatnonzero(a[r+1:,c])+r+1
            a[j,c:]=(a[j,c:]-a[j,c,None]*a[r,None,c:])%p
        r+=1
        if r==m: break
    return r

def positive_definite(a):
    a=[list(r) for r in a]
    for i in range(len(a)):
        q=a[i][i];assert q>0
        for j in range(i+1,len(a)):
            for k in range(i+1,len(a)): a[j][k]-=a[j][i]*a[i][k]/q

def check(cert,solver):
    # The explicit limits below also bound all NumPy int64 polynomial arithmetic.
    V=cert['V'];d,n=len(V),len(V[0]);assert 1<=d<=7 and 2<=n<=28
    assert all(len(row)==n and all(type(x)==int and abs(x)<=2 for x in row) for row in V)
    v=list(zip(*V));assert all(any(u) for u in v)
    C,rhs,m=matrix(v);D=cert['den'];z=cert['vals'];cols=cert['cols'];rows=cert['rows']
    assert type(D)==int and D>0 and len(z)==C.shape[1] and all(type(x)==int for x in z)
    r=len(rhs); assert rows==list(range(r)) and len(cols)==r and len(set(cols))==r and all(0<=c<C.shape[1] for c in cols)
    # Prove full coefficient rank independently of the numerical proposal.
    assert rank_mod(C)==r
    residual=np.asarray(rhs,dtype=object)*D-C.astype(object)@np.asarray(z,dtype=object)
    M=C[:,cols]
    inp=str(r)+'\n'+'\n'.join(' '.join(map(str,row.tolist()+[int(t)])) for row,t in zip(M,residual))+'\n'
    out=subprocess.run([solver],input=inp,text=True,capture_output=True,check=True).stdout.split()
    den=int(out[0]);num=list(map(int,out[1:]));assert den>0 and len(num)==r
    # Treat the solver as untrusted: verify every original coefficient exactly.
    assert all(int(x)==int(y)*den for x,y in zip(M.astype(object)@np.asarray(num,dtype=object),residual))
    Y=[F(x,D) for x in z]
    for k,c in enumerate(cols): Y[c]+=F(num[k],D*den)
    rho=F(cert['rho']);lam=F(cert['lam']);eps=F(cert['eps']);cost=F(cert['target_cost'])
    assert rho>0 and 0<eps<1 and 0<cost<16 and lam>2*eps
    for k in range(m):
        h=Y[7*k:7*k+7];positive_definite([[h[a+b]-lam*(a==b) for b in range(4)] for a in range(4)])
    reserve=min(Y[7*m:]);assert reserve>rho
    assert rho-15*eps>=F(n)*(16-cost)/cost/(1-eps)*(1+eps)**2
    qrank=rank_mod([[u[i]*u[j] for u in v] for i in range(d) for j in range(i,d)]);assert qrank==n
    print(f'PASS d={d} N={n} quadratic rank={qrank} full sextic rank={r} PD blocks={m} reserve>{rho} margin>{lam} weight box={eps} cost<={cost}')

if __name__=='__main__':
    path=Path(sys.argv[2]) if len(sys.argv)>2 else Path(__file__).with_name('full_pair16_data.b64')
    for cert in json.loads(gzip.decompress(base64.b64decode(path.read_bytes()))): check(cert,sys.argv[1])
