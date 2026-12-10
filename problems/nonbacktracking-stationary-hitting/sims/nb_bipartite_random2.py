#!/usr/bin/env python3
"""Exact small-matrix identities and optional dense bipartite diagnostics."""
from fractions import Fraction as F
from itertools import product
import argparse


def mat(a,b,bits):
    return [list(bits[i*b:(i+1)*b]) for i in range(a)]


def cubic_parts(A,p):
    a,b=len(A),len(A[0]); W=[[F(x)-p for x in row] for row in A]
    Q=[[F(0) for _ in range(b)] for _ in range(a)]
    for i,j in product(range(a),range(b)):
        Q[i][j]=sum(W[i][k]*W[l][k]*W[l][j] for k in range(b) for l in range(a) if k!=j and l!=i)
        full=sum(W[i][k]*W[l][k]*W[l][j] for k in range(b) for l in range(a))
        deg=W[i][j]*(sum(x*x for x in W[i])+sum(W[l][j]**2 for l in range(a))-W[i][j]**2)
        assert full==Q[i][j]+deg
    return W,Q


def exact_moment(a,b,p):
    ey=F(0); es=F(0)
    for bits in product((0,1),repeat=a*b):
        A=mat(a,b,bits); W,Q=cubic_parts(A,p); k=sum(bits); prob=p**k*(1-p)**(a*b-k)
        ey+=prob*sum(A[i][j]*Q[i][j]**2 for i,j in product(range(a),range(b)))
        es+=prob
    expected=p*(p*(1-p))**3*a*b*(a-1)*(b-1)
    assert es==1 and ey==expected
    print('exact moment',a,b,'p',p,'E Y',ey,'PASS')


def cycle_identity(A):
    a,b=len(A),len(A[0]); dl=list(map(sum,A)); dr=[sum(A[i][j] for i in range(a)) for j in range(b)]
    if min(dl+dr)<3:return False
    for i,j in product(range(a),range(b)):
        if not A[i][j]:continue
        full=sum(F(A[i][k]*A[l][k]*A[l][j],(dr[k]-1)*(dl[l]-1)) for k in range(b) for l in range(a))
        p1=sum(F(A[l][j],dl[l]-1) for l in range(a))/(dr[j]-1)
        p2=sum(F(A[i][k],dr[k]-1) for k in range(b))/(dl[i]-1)
        direct=sum(F(A[i][k]*A[l][k]*A[l][j],(dr[k]-1)*(dl[l]-1)) for k in range(b) for l in range(a) if k!=j and l!=i)
        assert full-p1-p2+F(1,(dr[j]-1)*(dl[i]-1))==direct
    return True


def exact_suite():
    for a,b in [(2,2),(2,3),(3,3)]:
        for p in (F(1,2),F(1,3),F(2,3)):
            exact_moment(a,b,p)
    count=0
    for bits in product((0,1),repeat=16):
        count+=cycle_identity(mat(4,4,bits))
    print('weighted four-cycle inclusion-exclusion:',count,'min-degree-three 4x4 graphs PASS')


def random_diagnostic():
    import numpy as np
    rng=np.random.default_rng(20261210)
    for m in (32,64,128,256,512):
        vals=[]; preds=[]; unweighted=[]
        for _ in range(8):
            p=.5
            B=(rng.random((m,m))<p).astype(float)
            dl=B.sum(1); dr=B.sum(0)
            d=np.r_[dl,dr]; n=2*m; N=d.sum(); h=np.sqrt(d); P0=np.outer(h,h)/N
            A=np.zeros((n,n)); A[:m,m:]=B; A[m:,:m]=B.T
            c=A/(1-1/d[:,None]-1/d[None,:]); K=(np.diag(c.sum(1))-c)/np.sqrt(d[:,None]*d[None,:]); X=np.linalg.inv(K+P0)-P0; F0=X/np.sqrt(d[:,None]*d[None,:]); currents=c*(np.diag(F0)[:,None]-F0); currents-=A*currents.sum(1)[:,None]/d[:,None]; vals.append(m**4*np.sum(currents**2))
            Dm=1/(dl-1); Em=1/(dr-1); edge=(B*Em)@B.T@(Dm[:,None]*B); edge-=B*((B*Em).sum(1)*Dm)[:,None]; edge-=B*((Dm[:,None]*B).sum(0)*Em)[None,:]; edge+=B*(Dm[:,None]*Em[None,:]); q=edge*c[:m,m:]/(dl[:,None]*dr[None,:]); ql=q-B*q.sum(1)[:,None]/dl[:,None]; qr=q-B*q.sum(0)[None,:]/dr[None,:]; preds.append(m**4*(np.sum(ql**2)+np.sum(qr**2)))
            W=B-p; Q=W@W.T@W - W*(np.sum(W**2,axis=1)[:,None]+np.sum(W**2,axis=0)[None,:]-W**2); Q*=B; Ql=Q-B*Q.sum(1)[:,None]/dl[:,None]; Qr=Q-B*Q.sum(0)[None,:]/dr[None,:]; unweighted.append((np.sum(Ql**2)+np.sum(Qr**2))/(p**8*m**4))
        print('p=1/2 m',m,'m^4 V, cycles, cubic:',*(round(np.mean(x),6) for x in (vals,preds,unweighted)),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--random',action='store_true');args=ap.parse_args()
    exact_suite()
    if args.random:random_diagnostic()
