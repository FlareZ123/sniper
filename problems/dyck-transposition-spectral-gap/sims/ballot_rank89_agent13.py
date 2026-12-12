#!/usr/bin/env python3
"""Exact dyadic SPD witnesses for uniform ballot ranks 8 and 9.
Usage: OPENBLAS_NUM_THREADS=4 python3 ballot_rank89_agent13.py [--integer]
NumPy/SciPy generate candidate Cholesky witnesses only. All verdicts are
integer inequalities. --integer uses integer matrix products rather than
exact-range binary64 DGEMM acceleration (much slower).
"""
import argparse
import itertools as it
from math import comb,isqrt
from time import monotonic
import numpy as np
import scipy.linalg as la
import scipy.sparse as sp

INTLIM=2**63-1
FLIM=2**53-1
PURE_INTEGER=False

def maxabs(A):
    return int(np.max(np.abs(A),initial=0))

def max_squares(A,axis):
    if maxabs(A)**2*A.shape[axis]<=INTLIM:
        return int(np.max(np.sum(A*A,axis=axis),initial=0))
    B=A if axis==1 else A.T
    return max(sum(int(x)**2 for x in row) for row in B)

def exact_product(A,B):
    assert A.dtype==B.dtype==np.int64 and A.shape[1]==B.shape[0]
    assert max(maxabs(A),maxabs(B))<=FLIM
    # Cauchy bounds the sum of absolute products for every dot product.
    assert max_squares(A,1)*max_squares(B,0)<=FLIM**2
    if PURE_INTEGER:
        return A@B
    C=A.astype(np.float64)@B.astype(np.float64)
    assert np.isfinite(C).all() and np.max(np.abs(C),initial=0)<=FLIM
    D=C.astype(np.int64)
    assert np.array_equal(C,D.astype(np.float64))
    return D

def rowsum(A,axis):
    assert maxabs(A)*A.shape[axis]<=INTLIM
    return int(np.max(np.sum(np.abs(A),axis=axis),initial=0))

def ceil_sqrt(x):
    a=isqrt(x)
    return a+(a*a<x)

def certify_spd(S,Q=1,err=0):
    """Exact target T satisfies ||T-S/Q||_2 <= err/Q."""
    assert S.dtype==np.int64 and np.array_equal(S,S.T)
    n=len(S); assert Q>0 and Q&(Q-1)==0 and err>=0
    C0=la.cholesky(S.astype(np.float64)/Q,lower=True,check_finite=False)
    K0=la.solve_triangular(C0,np.eye(n),lower=True,check_finite=False)
    for bits in range(23,14,-1):
        sc=2**bits; s2=sc*sc
        if s2<Q:continue
        cf=C0*sc; kf=K0*sc
        if max(float(np.max(np.abs(cf))),float(np.max(np.abs(kf))))>FLIM:continue
        C=np.rint(cf).astype(np.int64);K=np.rint(kf).astype(np.int64)
        if max_squares(C,1)**2>FLIM**2:continue
        if max_squares(K,1)*max_squares(C,0)>FLIM**2:continue
        if maxabs(S)*(s2//Q)+FLIM>INTLIM:continue
        E=S*(s2//Q)-exact_product(C,C.T)
        R=-exact_product(K,C)
        R[np.diag_indices(n)]+=s2
        e=rowsum(E,1)+err*(s2//Q)
        rr=ceil_sqrt(rowsum(R,0)*rowsum(R,1))
        kk=rowsum(K,0)*rowsum(K,1)
        if rr<s2 and e*kk<(s2-rr)**2:
            return bits,e,rr,kk
    raise AssertionError(('SPD certificate failed',n,Q,err))

def states(r,a):
    def rec(i,left,arr):
        if i==r:
            if left==0:yield tuple(arr)
            return
        cap=a if i==0 else 2
        for x in range(min(cap,left)+1):
            if r-left+x>=i+1:
                yield from rec(i+1,left-x,arr+[x])
    return sorted(rec(0,r,[]),key=lambda c:(r-c[0],c[1:]))

def generator(r,a):
    ss=states(r,a);ix={x:i for i,x in enumerate(ss)};n=len(ss)
    rows=[];cols=[];vals=[];caps=[a]+[2]*(r-1)
    w=[comb(a,x[0])*2**x[1:].count(1) for x in ss]
    for i,x in enumerate(ss):
        d=0
        for p,q in it.permutations(range(r),2):
            if x[p]==0 or x[q]>=caps[q]:continue
            y=list(x);y[p]-=1;y[q]+=1;j=ix.get(tuple(y))
            if j is not None:
                v=x[p]*(caps[q]-x[q]);d+=v
                rows.append(i);cols.append(j);vals.append(-v)
        rows.append(i);cols.append(i);vals.append(d)
    L=sp.csr_matrix((vals,(rows,cols)),shape=(n,n),dtype=np.int64)
    assert np.all(np.asarray(L.sum(axis=1)).ravel()==0)
    return ss,w,L

def finite_bulk(r,a):
    ss,w,L=generator(r,a);n=len(ss);tau=a+r-1
    k=[(v.bit_length()-1)//2 for v in w];W=sum(w)
    Q=2**30;U=2**26
    v=np.array([isqrt((U*U*wi*wi)//(W*2**(2*ki))) for wi,ki in zip(w,k)],dtype=np.int64)
    assert maxabs(v)<2*U and (tau+1)*maxabs(v)**2<=INTLIM
    S=((tau+1)*(v[:,None]*v[None,:]))//(U*U//Q)
    for i in range(n):
        for p in range(L.indptr[i],L.indptr[i+1]):
            j=int(L.indices[p]);vij=int(L.data[p])
            assert w[i]*vij==w[j]*int(L[j,i])
            x=(vij-(tau if i==j else 0))*w[i]*Q//2**(k[i]+k[j])
            assert abs(x)+abs(int(S[i,j]))<=INTLIM
            S[i,j]+=x
    assert np.all(L.diagonal()>0)
    err=n*(4*(tau+1)*(Q//U)+2)
    return n,certify_spd(S,Q,err)

def binomial_matrices(ss):
    n=len(ss);suffix=[c[1:] for c in ss];ix={c:i for i,c in enumerate(suffix)}
    assert suffix[0]==(0,)*len(suffix[0])
    rows=[];cols=[];vals=[];iv=[]
    for i,u in enumerate(suffix):
        for v in it.product(*(range(c+1) for c in u)):
            j=ix[v];x=1
            for c,d in zip(u,v):x*=comb(c,d)
            rows.append(i);cols.append(j);vals.append(x);iv.append((-1)**(sum(u)-sum(v))*x)
    F=sp.csr_matrix((vals,(rows,cols)),shape=(n,n),dtype=np.int64)
    Fi=sp.csr_matrix((iv,(rows,cols)),shape=(n,n),dtype=np.int64)
    assert (Fi@F-sp.eye(n,dtype=np.int64)).nnz==0
    return F,Fi

def monomial_matrix(r,a):
    assert a>=r
    ss,w,L=generator(r,a);n=len(ss)
    F,Fi=binomial_matrices(ss)
    assert maxabs(Fi.data)*maxabs(L.data)*maxabs(F.data)*n*n<=INTLIM
    M=(Fi@L@F)[1:,1:].toarray()
    M[np.diag_indices(n-1)]-=a+r-1
    return M

def integer_gram(r):
    ss,w,L=generator(r,r);n=len(ss);W=sum(w);w=np.asarray(w,dtype=np.int64)
    F,_=binomial_matrices(ss);F=F[:,1:]
    assert W**2*maxabs(F.data)**2<=INTLIM
    v=F.T@w;G=(F.T@sp.diags(w,dtype=np.int64)@F).toarray()
    P=W*G-v[:,None]*v[None,:]
    d=np.array([r-c[0] for c in ss[1:]],dtype=np.int64)
    P[d[:,None]!=d[None,:]]=0
    return P,d

def split_product(A,B):
    a2=max_squares(A,1);b2=max_squares(B,0)
    assert a2*b2<=INTLIM**2
    if a2*b2<=FLIM**2:return exact_product(A,B)
    n=A.shape[1];b=maxabs(B);bits=1
    while bits<50 and (2**(bits+1)-1)*b*n<=FLIM:bits+=1
    assert (2**bits-1)*b*n<=FLIM
    base=2**bits;U=np.abs(A);sign=np.sign(A)
    result=np.zeros((A.shape[0],B.shape[1]),np.int64);factor=1
    while np.any(U):
        digit=(U%base)*sign
        part=exact_product(digit,B)
        assert maxabs(part)*factor<=INTLIM
        result+=part*factor
        U//=base;factor*=base
    return result

def covariance_sym(r,a):
    P,d=integer_gram(r);M=monomial_matrix(r,a)
    X=split_product(P,M);assert maxabs(X)<=INTLIM//2
    S=X+X.T
    k=np.array([(int(x).bit_length()-1)//2 for x in P.diagonal()])
    Q=2**30;out=np.empty_like(S)
    for i,ki in enumerate(k):
        for kj in set(k):
            idx=np.where(k==kj)[0];b=30-int(ki)-int(kj)
            if b>=0:
                assert maxabs(S[i,idx])<=INTLIM//(2**b)
                out[i,idx]=S[i,idx]*2**b
            else:out[i,idx]=S[i,idx]//2**(-b)
    assert np.array_equal(out,out.T)
    return len(P)+1,certify_spd(out,Q,len(P))

def report(kind,r,a,n,cert):
    bits,e,rr,kk=cert
    assert rr<2**(2*bits) and e*kk<(2**(2*bits)-rr)**2
    print(kind,r,a,'states',n,'certificate',cert,flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--integer',action='store_true')
    p.add_argument('--rank',type=int,choices=[8,9])
    args=p.parse_args();PURE_INTEGER=args.integer;t=monotonic()
    for r,A in [(8,15),(9,20)]:
        if args.rank and args.rank!=r:continue
        n,c=covariance_sym(r,A);report('ALL_BULK_AT_LEAST',r,A,n,c)
        for a in range(2,A):
            n,c=finite_bulk(r,a);report('FINITE',r,a,n,c)
    print('ALL EXACT INTEGER INEQUALITIES PASSED',round(monotonic()-t,2),'seconds')
