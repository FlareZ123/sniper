#!/usr/bin/env python3
"""Independent exact planar p=12,14 certificate reconstruction.
Floating point generates proposals only; all coefficient and PD checks exact.
"""
import argparse, itertools as it, json, math
from collections import Counter, defaultdict
from fractions import Fraction as F
import numpy as np
from scipy.linalg import eigh, cholesky
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import factorized

METRICS={6:'53/50 57/50 69/100 1199/1835 1 1 107/100 132/125 481/450 473/367 71/100 576/625',7:'5 164021/71516 163592/142963 5239/6499 1430/1857 1 1 917/500 181753/143032 146289/142963 6799/6499 741/619 91/100 124839/143032 135993/142963 703/1000'}

def metric(m):
    n=m+1;d=[F(math.comb(m,i),2**m) for i in range(n)];c=sum(x*x for x in d)
    reps=sorted({min((i,j),(m-j,m-i)) for i in range(n) for j in range(i+1,n)})
    vals=list(map(F,METRICS[m].split()));assert len(reps)==len(vals)
    t=dict(zip(reps,vals));T=[[c/d[i] if i==j else t[min((min(i,j),max(i,j)),(m-max(i,j),m-min(i,j)))] for j in range(n)] for i in range(n)]
    assert all(sum(d[i]*d[i+h]*(T[i][i+h]-1) for i in range(n-h))==0 for h in range(2,n))
    assert sum(d[i]**2*T[i][i] for i in range(n))==c
    # Sylvester via exact symmetric Schur complements.
    R=[row[:] for row in T]
    for i in range(n):
        p=R[i][i];assert p>0
        for j in range(i+1,n):
            for k in range(i+1,n):R[j][k]-=R[j][i]*R[i][k]/p
    return d,c,T

def construct(m):
    d,c,T=metric(m);n=m+1;lags=tuple(range(2,n))+tuple(range(-2,-n,-1));nv=len(lags);hcount=m-1
    def conj(mon):return mon[hcount:]+mon[:hcount]
    def canon(mon):return min(mon,conj(mon))
    def add(a,b):return tuple(x+y for x,y in zip(a,b))
    def one(h):return tuple(int(x==h) for x in lags)
    zero=(0,)*nv
    # Direct derivative of det(A/c + t*(delta hadamard A/c)).
    pol=defaultdict(F)
    for perm in it.permutations(range(n)):
        if any(abs(i-j)==1 for i,j in enumerate(perm)):continue
        sign=(-1)**sum(x>y for i,x in enumerate(perm) for y in perm[i+1:]);mon=zero;prod=F(sign);der=F(0)
        for i,j in enumerate(perm):
            if i==j:continue
            mon=add(mon,one(i-j));prod*=T[i][j]*d[i]/c
            der+=1/T[i][j]-(d[i]+d[j])/(2*c)
        pol[mon]-=prod*der
    pol={a:b for a,b in pol.items() if b};assert all(pol.get(conj(a))==b for a,b in pol.items())
    rhs=defaultdict(F)
    for a,b in pol.items():rhs[canon(a)]+=b
    # Basis organized by total circle frequency; no coefficient identities omitted.
    group=defaultdict(list)
    maxdeg=3 if m==6 else 4
    for k in range(1,maxdeg+1):
        for seq in it.combinations_with_replacement(range(nv),k):
            counts=Counter(seq);mon=tuple(counts[i] for i in range(nv));freq=sum(x*y for x,y in zip(lags,mon));group[freq].append(mon)
    ids={};keys=[]
    def idx(mon):
        mon=canon(mon)
        if mon not in ids:ids[mon]=len(keys);keys.append(mon)
        return ids[mon]
    blocks=[];negative=[];covered=set()
    for w in range(-3,3*m+1):
        basis=[(i,u) for i in range(n) for u in group[w+i] if sum(u)<=3]
        if not basis:continue
        B=np.full((len(basis),len(basis)),-1,np.int32)
        for r,(i,u) in enumerate(basis):
            covered.add(u)
            for s,(j,v) in enumerate(basis):
                if abs(i-j)==1:continue
                B[r,s]=idx(add(add(conj(u),v),one(i-j)))
        blocks.append(B);negative.append(np.full(B.shape,-1,np.int32))
    assert all(one(h) in covered for h in range(2,n))
    if m==7:
        for w in range(0,4*m+1):
            basis=group[w]
            if not basis:continue
            B=np.array([[idx(add(conj(u),v)) for v in basis] for u in basis],np.int32)
            blocks.append(B);negative.append(np.full(B.shape,-1,np.int32))
    base=len(blocks)
    if m==7:
        for h in range(2,n):
            for w in range(0,3*m+1):
                basis=[u for u in group[w] if sum(u)<=3]
                if not basis:continue
                B=np.array([[idx(add(conj(u),v)) for v in basis] for u in basis],np.int32)
                N=np.array([[idx(add(add(add(conj(u),v),one(h)),one(-h))) for v in basis] for u in basis],np.int32)
                blocks.append(B);negative.append(N)
    assert all(np.array_equal(B,B.T) for B in blocks+negative)
    assert set(rhs)<=set(ids)
    sizes=[len(B) for B in blocks];off=np.cumsum([0]+[s*s for s in sizes]);P=np.concatenate([B.ravel() for B in blocks]);N=np.concatenate([B.ravel() for B in negative]);baseend=off[base]
    r=len(keys);count=np.bincount(P[:baseend][P[:baseend]>=0],minlength=r);assert min(count)>0
    b=[rhs[k] for k in keys]
    print('m',m,'exact metric identities and positivity; monomials',len(pol),'coefficients',r,'blocks',len(blocks),'rows',sum(sizes),'entries',len(P),flush=True)
    return sizes,off,P,N,baseend,count,b

def propose(data,m):
    sizes,off,P,N,baseend,count,b=data;r=len(b);cols=np.arange(len(P));p=P>=0;q=N>=0
    A=coo_matrix((np.r_[np.ones(p.sum()),-np.ones(q.sum())],(np.r_[P[p],N[q]],np.r_[cols[p],cols[q]])),shape=(r,len(P))).tocsr();AT=A.T.tocsr();solve=factorized((A@AT).tocsc());target=np.array(list(map(float,b)))
    def aff(v):return v+AT@solve(target-A@v)
    v=aff(np.zeros(len(P)));margin=1e-5 if m==6 else 1e-7
    for step in range(3000):
        x=np.empty_like(v)
        for s,l,u in zip(sizes,off,off[1:]):
            a=v[l:u].reshape(s,s);w,Q=eigh((a+a.T)/2,check_finite=False,driver='evd');x[l:u]=((Q*np.maximum(w,margin))@Q.T).ravel()
        v+=aff(2*x-v)-x
        if step%100==0 or step==2999:
            y=aff(x)
            try:
                for s,l,u in zip(sizes,off,off[1:]):
                    a=y[l:u].reshape(s,s);a=(a+a.T)/2;cholesky(a-margin*.5*np.eye(s),lower=True);y[l:u]=a.ravel()
            except np.linalg.LinAlgError:continue
            print('proposal',step,flush=True);B=10**11 if m==6 else 10**14;return [int(x) for x in np.rint(y*B).astype(np.int64)]
    raise RuntimeError('No certificate proposal')

def verify(data,Q,m,Ls=None):
    sizes,off,P,N,baseend,count,b=data;B=10**11 if m==6 else 10**14;LD=10**10 if m==6 else 10**12;eta=F(1,2*10**6 if m==6 else 2*10**8)
    assert len(Q)==len(P) and all(type(x) is int for x in Q)
    out=[0]*len(b)
    for i,j,x in zip(P,N,Q):
        if i>=0:out[i]+=x
        if j>=0:out[j]-=x
    corr=[(rhs-F(x,B))/int(k) for rhs,x,k in zip(b,out,count)];actual=[F(0)]*len(b);factors=[];mingap=None;rows=0
    if Ls is not None:assert len(Ls)==len(sizes)
    for k,(s,l,u) in enumerate(zip(sizes,off,off[1:])):
        matrix=[]
        for i in range(s):
            row=[]
            for j in range(s):
                pos=l+i*s+j;p,q=P[pos],N[pos];a=F(Q[pos],B)+(corr[p] if pos<baseend and p>=0 else 0);row.append(a)
                if p>=0:actual[p]+=a
                if q>=0:actual[q]-=a
            matrix.append(row)
        assert all(matrix[i][j]==matrix[j][i] for i in range(s) for j in range(s))
        if Ls is None:L=np.rint(cholesky(np.array(matrix,float)-float(eta)*np.eye(s),lower=True)*LD).astype(np.int64).tolist()
        else:L=Ls[k]
        assert len(L)==s and all(len(row)==s and all(type(x) is int for x in row) for row in L)
        LL=np.array(L,dtype=object);LL=LL@LL.T
        for i in range(s):
            r=[matrix[i][j]-F(int(LL[i,j]),LD**2) for j in range(s)];gap=r[i]-sum(abs(v) for j,v in enumerate(r) if j!=i);assert gap>0,(k,i,gap);mingap=gap if mingap is None else min(mingap,gap);rows+=1
        factors.append(L)
    assert actual==b
    print('exact rational polynomial coefficients',len(b),'and positive rows',rows,'PASS; min gap',float(mingap),flush=True)
    return factors

def main():
    p=argparse.ArgumentParser();p.add_argument('m',type=int,choices=[6,7]);p.add_argument('--read');p.add_argument('--write');a=p.parse_args();data=construct(a.m)
    if a.read:
        with open(a.read) as f:obj=json.load(f);Q,Ls=obj['Q'],obj['L']
    else:Q=propose(data,a.m);Ls=None
    Ls=verify(data,Q,a.m,Ls)
    if a.write:
        with open(a.write,'w') as f:json.dump({'Q':Q,'L':Ls},f,separators=(',',':'))
    print('INDEPENDENT p=',2*a.m,'PASS',flush=True)
if __name__=='__main__':main()
