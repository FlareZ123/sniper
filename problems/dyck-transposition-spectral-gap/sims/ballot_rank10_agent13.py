#!/usr/bin/env python3
"""Rank ten: reproduce the dyadic SPD witnesses with rigorous product enclosures.
Requires NumPy/SciPy and ballot_rank89_agent13.py in this directory.
OPENBLAS_NUM_THREADS=4 python3 ballot_rank10_agent13.py
Use --integer to avoid floating-point product enclosures (much slower).
No optimizer/eigensolver verdict is accepted: every witness passes integer inequalities.
"""
import argparse,gc
from time import monotonic
import numpy as np
import scipy.linalg as la
import scipy.sparse as sp
import ballot_rank89_agent13 as b

INTLIM=b.INTLIM
FLIM=b.FLIM
PURE_INTEGER=False

def maxabs(A):
    lo=int(A.min(initial=0));hi=int(A.max(initial=0))
    assert lo>=-INTLIM
    return max(-lo,hi)

def rowsum(A,axis):
    assert maxabs(A)*A.shape[axis]<=INTLIM
    return int(np.max(np.sum(np.abs(A),axis=axis),initial=0))

def sqbound(A,axis):
    m=maxabs(A);n=A.shape[axis]
    if m==0:return 0
    assert m*m<=INTLIM
    if m*m*n<=INTLIM:
        return int(np.max(np.sum(A*A,axis=axis),initial=0))
    k=INTLIM//(m*m)
    B=A if axis==1 else A.T
    return sum(int(np.max(np.sum(B[:,j:j+k]**2,axis=1),initial=0))
               for j in range(0,n,k))

def product_enclosure(A,B):
    assert A.dtype==B.dtype==np.int64 and A.shape[1]==B.shape[0]
    n=A.shape[1];assert max(maxabs(A),maxabs(B))<=FLIM and 2*n<2**53
    H=b.ceil_sqrt(sqbound(A,1)*sqbound(B,0))
    if PURE_INTEGER:
        assert H<=INTLIM
        return A@B,0
    # Standard binary64 dot-product error: absolute sum bounded by H.
    # Allow up to 2n rounded operations per summand, including multiplications.
    err=(2*n*H+(2**53-2*n)-1)//(2**53-2*n)
    assert H+err<INTLIM
    F=A.astype(np.float64)@B.astype(np.float64)
    assert np.isfinite(F).all() and np.max(np.abs(F),initial=0)<2**63
    C=F.astype(np.int64)
    assert np.array_equal(F,C.astype(np.float64))
    return C,err

def certify_spd(S,Q=1,err=0):
    """Exact target T satisfies ||T-S/Q||_2 <= err/Q."""
    assert S.dtype==np.int64 and np.array_equal(S,S.T)
    n=len(S);assert Q>0 and Q&(Q-1)==0 and err>=0
    C0=la.cholesky(S.astype(np.float64)/Q,lower=True,check_finite=False)
    K0=la.solve_triangular(C0,np.eye(n),lower=True,check_finite=False)
    for bits in range(23,14,-1):
        sc=2**bits;s2=sc*sc
        if s2<Q:continue
        cf=C0*sc;kf=K0*sc
        if max(float(np.max(np.abs(cf))),float(np.max(np.abs(kf))))>FLIM:continue
        C=np.rint(cf).astype(np.int64);K=np.rint(kf).astype(np.int64);del cf,kf
        c2=sqbound(C,1);k2=sqbound(K,1)
        if c2>INTLIM//2 or k2>INTLIM//2 or maxabs(S)*(s2//Q)+c2*2>INTLIM:continue
        E,ee=product_enclosure(C,C.T)
        assert maxabs(S)*(s2//Q)+maxabs(E)<=INTLIM
        E=S*(s2//Q)-E
        e=rowsum(E,1)+n*ee+err*(s2//Q);del E
        R,re=product_enclosure(K,C)
        assert maxabs(R)+s2<=INTLIM
        R=-R;R[np.diag_indices(n)]+=s2
        rr=b.ceil_sqrt((rowsum(R,0)+n*re)*(rowsum(R,1)+n*re));del R
        kk0=rowsum(K,0)*rowsum(K,1)
        if rr<s2 and e*kk0<(s2-rr)**2:return bits,e,rr,kk0
        P,pe=product_enclosure(K,K.T)
        kk=min(kk0,rowsum(P,1)+n*pe);del P
        if rr<s2 and e*kk<(s2-rr)**2:return bits,e,rr,kk
        del C,K;gc.collect()
    raise AssertionError('no certificate')

def covariance_sym_blocks(r,a):
    ss,w,L=b.generator(r,r);n=len(ss);W=sum(w);w=np.asarray(w,dtype=np.int64)
    F,Fi=b.binomial_matrices(ss);F=F[:,1:]
    del L,Fi;gc.collect()
    assert W**2*maxabs(F.data)**2<=INTLIM
    d=np.array([r-c[0] for c in ss[1:]],dtype=np.int64)
    M=b.monomial_matrix(r,a);X=np.empty_like(M);k=np.empty(n-1,np.int64)
    for deg in range(1,r):
        idx=np.where(d==deg)[0];first,last=idx[0],idx[-1]+1
        assert len(idx)==last-first
        B=F[:,first:last];v=B.T@w
        G=(B.T@sp.diags(w,dtype=np.int64)@B).toarray()
        P=W*G-v[:,None]*v[None,:];del G
        k[first:last]=[(int(x).bit_length()-1)//2 for x in P.diagonal()]
        X[first:last]=b.split_product(P,M[first:last,:]);del P,B,v;gc.collect()
    del M,F;gc.collect();assert maxabs(X)<=INTLIM//2
    S=X+X.T;del X;gc.collect()
    Q=2**30
    ix=[(int(ki),np.where(k==ki)[0]) for ki in set(k)]
    for i,ki in enumerate(k):
        for kj,idx in ix:
            t=30-int(ki)-kj
            if t>=0:
                assert maxabs(S[i,idx])<=INTLIM//(2**t)
                S[i,idx]*=2**t
            else:S[i,idx]//=2**(-t)
    assert np.array_equal(S,S.T)
    return n,certify_spd(S,Q,n-1)

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--integer',action='store_true')
    p.add_argument('--only',type=int,help='check only this bulk (28 means infinite-range certificate)')
    args=p.parse_args()
    PURE_INTEGER=args.integer;b.PURE_INTEGER=args.integer;b.certify_spd=certify_spd
    t=monotonic()
    if args.only is None or args.only==28:
        n,c=covariance_sym_blocks(10,28);b.report('ALL_BULK_AT_LEAST',10,28,n,c)
    for a in range(2,28):
        if args.only is not None and args.only!=a:continue
        n,c=b.finite_bulk(10,a);b.report('FINITE',10,a,n,c);gc.collect()
    print('ALL REQUESTED CERTIFICATES PASSED',round(monotonic()-t,2),'seconds')
