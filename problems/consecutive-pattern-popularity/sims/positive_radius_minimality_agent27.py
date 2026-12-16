#!/usr/bin/env python3
"""Exact certificates for no positive-radius nonconvergence at m<=4.
NumPy floating iteration only proposes integer vectors; acceptance uses exact inequalities.
"""
from fractions import Fraction as F
from itertools import permutations, combinations, product
import numpy as np
from positive_radius_automaton_agent27 import rank, decision
A=[tuple(map(int,p)) for p in ('1432','2431','3214','4213','2143','3142','1324','4321')]
BELOW=[0x5f,0x77,0x7b,0x7d,0x7e,0xbb,0xbe,0xdb,0xde,0xef,0xf6,0xf9,0xfa]
ABOVE=[0x7f,0x95,0xfb,0xfe]
def revcomp(m):
    p=[2,3,0,1,4,5,6,7]
    return sum(1<<p[i] for i in range(8) if m>>i&1)
def atan_bounds(q,n):
    s=sum(((-1)**k*F(1,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0))
    t=s+(-1)**n*F(1,(2*n+1)*q**(2*n+1))
    return min(s,t),max(s,t)
def finite_checks():
    p5,p5u=atan_bounds(5,10);p239,p239u=atan_bounds(239,4)
    lo=16*p5-4*p239u;hi=16*p5u-4*p239
    assert F(4661,10000)**3*hi**2<1<F(4663,10000)**3*lo**2
    vertices=list(permutations(range(1,4)));pats=list(permutations(range(1,5)))
    positive=[];cases=0
    for k in (1,2,3):
        for ss in combinations(vertices,k):
            S=set(ss); allowed={p for p in pats if rank(p[:-1]) in S and rank(p[1:]) in S}
            if decision(allowed,3)[0]: positive.append(ss)
            cases+=1
    assert positive==[((1,2,3),(2,3,1),(3,1,2)),((1,3,2),(2,1,3),(3,2,1))]
    assert {p for p in pats if rank(p[:-1]) in set(positive[1]) and rank(p[1:]) in set(positive[1])}==set(A)
    for a,b,c in product((1,2,3),repeat=3):
        m=a|(b<<2)|(c<<4)
        assert decision({p for i,p in enumerate(A) if m>>i&1},3)[0]==(m==63)
    for m in (0x5f,0x77,0xbb):
        ok,states,_=decision({p for i,p in enumerate(A) if m>>i&1},3)
        assert not ok;print('zero',hex(m),states,flush=True)
    for m in range(256):
        assert revcomp(m)==sum(1<<A.index(tuple(5-x for x in A[i][::-1])) for i in range(8) if m>>i&1)
    counts=[0,0]
    for a,b,c,e in product((1,2,3),repeat=4):
        m=a|(b<<2)|(c<<4)|(e<<6)
        l=any(m&s==m for s in BELOW);u=any(m&s==s for s in ABOVE)
        assert l!=u,hex(m);counts[0]+=l;counts[1]+=u
    assert counts==[62,19]
    assert set(BELOW)=={0x5f,0xef,0xfa}|{m for s in (0x77,0xbb,0x7b,0xdb,0xf6) for m in (s,revcomp(s))}
    assert set(ABOVE)=={0x7f,0x95,0xfb,revcomp(0xfb)}
    print('finite checks: ',cases,'vertex sets, 27 period-three supports, 81 masks',counts,flush=True)
def builder(M,m,upper):
    i,j,k=np.indices((M,M,M),dtype=np.int32);arr=[i,j,k];v=np.sort(np.stack(arr),axis=0);es=[]
    for t,p in enumerate(A):
        if not (m>>t&1):continue
        o=np.argsort(p[:3]);x,y,z=(arr[s] for s in o)
        ok=(x<=y)&(y<=z) if upper else (x<y)&(y<z)
        r=p[-1]-1
        lo=v[r-1]+(not upper) if r else np.zeros_like(i)
        hi=v[r]+upper if r<3 else np.full_like(i,M)
        idx=np.flatnonzero(ok&(lo<hi));es.append((idx,j.ravel()[idx],k.ravel()[idx],lo.ravel()[idx],hi.ravel()[idx]))
    def S(x):
        a=x.reshape((M,M,M));pr=np.concatenate((np.zeros((M,M,1),dtype=a.dtype),a.cumsum(axis=2)),axis=2)
        y=np.zeros(M**3,dtype=a.dtype)
        for idx,jj,kk,l,h in es:y[idx]+=pr[jj,kk,h]-pr[jj,kk,l]
        return y
    return S
def cert(M,m,upper):
    a,b=(4661,10000) if upper else (4663,10000)
    S=builder(M,m,upper);x=np.ones(M**3);x/=np.linalg.norm(x)
    for _ in range(140):
        y=S(x)/M+x*.5;x=y/np.linalg.norm(y)
    x=np.rint(x/x.max()*10**9).astype(np.int64)+(1 if upper else 0)
    assert x.min()>=int(upper) and x.max()>0 and x.max()<=10**9+1
    assert max(8*M*b,a*M)*int(x.max())<2**63
    y=b*S(x);z=a*M*x
    assert np.all(y<=z) if upper else np.all(y>=z)
    print('integer cert',hex(m),M,'upper' if upper else 'lower','min slack',int(np.min(z-y) if upper else np.min((y-z)[x>0])),flush=True)
def ef_cert(M=800):
    a,b=4661,10000;q=a/b
    mask=np.tri(M,dtype=bool);diag=np.arange(M);g=mask.astype(float)
    def AB(x):
        A=x.cumsum(axis=1)[diag,diag]
        S=x[::-1].cumsum(axis=0)[::-1].cumsum(axis=1)
        B=S[diag,diag][:,None]-np.concatenate((np.zeros((M,1),dtype=x.dtype),S[:,:-1]),axis=1)
        return A,B
    for _ in range(60):
        A,B=AB(g);z=(A[None,:]/(q*M)+B/(q*q*M*M))*mask;g=z/z.max()
    g=(np.rint(g*10**8).astype(np.int64)+1)*mask
    assert g[mask].min()>0 and M*M*int(g.max())<2**63
    A,B=AB(g);slack=None
    for i in range(M):
        for j in range(i+1):
            s=a*a*M*M*int(g[i,j])-a*b*M*int(A[j])-b*b*int(B[i,j]);assert s>=0
            slack=s if slack is None else min(s,slack)
    print('integer cert ef',M,'rows',M*(M+1)//2,'min slack',slack,flush=True)
if __name__=='__main__':
    finite_checks()
    for m,M in [(0x7b,80),(0xdb,60),(0xf6,80),(0xfa,100)]:cert(M,m,True)
    for m,M in [(0x7f,80),(0x95,100),(0xfb,80)]:cert(M,m,False)
    ef_cert()
    print('ALL EXACT CERTIFICATES PASS')
