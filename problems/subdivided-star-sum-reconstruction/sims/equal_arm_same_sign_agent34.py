#!/usr/bin/env python3
"""Exact diagnostics for same-sign two-swaps and periodic cumulative reduction.
No finite tests are used as premises of the theorem.
"""
from math import gcd
from random import Random
import numpy as np

MOD = 65521

def rank_mod(a, p=MOD):
    a=np.asarray(a,dtype=np.int64).copy()%p
    m,n=a.shape; r=0
    for j in range(n):
        rows=np.flatnonzero(a[r:,j])
        if not len(rows): continue
        s=r+int(rows[0]); a[[r,s]]=a[[s,r]]
        a[r,j:]=a[r,j:]*pow(int(a[r,j]),-1,p)%p
        if r+1<m:
            a[r+1:,j:]=(a[r+1:,j:]-a[r+1:,j,None]*a[r,j:])%p
        r+=1
        if r==m: break
    return r

def weights(M):
    k=M-1; W=np.zeros((M,M,2*M+1),dtype=np.int64)
    for i in range(1,M):
        for j in range(i+1,M):
            # Exact coefficient list of (1-t)^2 W_ij / t.
            for e,c in [(j-i,1),(j+1,1),(i+j,-1),(i+j+1,-1),
                        (M-i,-1),(M+1,-1),(M+i,1),(M+i+1,1)]:
                W[i,j,e]+=c
            W[j,i]=W[i,j]
    return W

def periodic_basis(M,g):
    """Basis of reciprocal cumulative g-periods b_0=b_(g-1)=0."""
    ans=[]
    for j in range(1,(g+1)//2):
        z=[0]*g;z[j]=z[g-1-j]=1
        ans.append(np.array([z[i%g]-z[(i-1)%g] for i in range(1,M)],dtype=np.int64))
    assert len(ans)==(g-1)//2
    return ans

def direct_equation(p,b):
    M=len(b);a=np.cumsum(p,dtype=np.int64)
    R=np.zeros(2*M+1,dtype=np.int64);K=np.zeros(2*M+1,dtype=np.int64)
    for i in range(M):
        for j in range(i+1,M):
            v=int((a[j]-a[i])*(b[j]-b[i]));R[j-i]+=v;K[i+j]+=v
    R[1:]+=K[:-1];R[2:]+=K[:-2]
    return R

def periodic_checks():
    rng=Random(3443990); cases=bases=0
    for M in range(3,34):
        for g in range(1,M):
            ids=[i for i in range(1,M) if (M-i)%g==0]
            if not ids:continue
            for signed in (False,True):
                p=np.zeros(M,dtype=np.int64)
                for i in ids:p[i]=rng.choice((-3,-2,-1,0,1,2,3) if signed else (0,1,2,3))
                if sum(p)==0 or sum((M-i)*p[i] for i in ids)==0:continue
                # Allow nonzero q at p positions here: theorem on the formal R/K equation.
                mat=[]
                for j in range(1,g):
                    b=np.array([int(n%g==j) for n in range(M)],dtype=np.int64)
                    mat.append(direct_equation(p,b))
                g0=gcd(g,M);expected=(g0-1)//2
                rank=rank_mod(np.array(mat).T) if mat else 0
                assert rank==g-1-expected,(M,g,p,rank,expected)
                for q in periodic_basis(M,g0):
                    b=np.r_[0,np.cumsum(q)]
                    assert not np.any(direct_equation(p,b))
                    bases+=1
                cases+=1
    return cases,bases

def same_sign_checks(limit=43):
    cases=bases=near=divis=coprime=0
    for M in range(3,limit+1):
        W=weights(M)
        for i in range(1,M):
            for j in range(i+1,M):
                a,b=M-j,M-i;g=gcd(a,b)
                typ='div' if b%a==0 else 'near' if M>=b+2*a-g else 'coprime' if g==1 and M>=a+b else None
                if typ is None:continue
                inds=[x for x in range(1,M) if x not in (i,j)]
                A=(W[i,inds]+W[j,inds]).T
                g0=gcd(g,M); expected=(g0-1)//2
                assert rank_mod(A)==len(inds)-expected,(M,i,j,g0)
                for q in periodic_basis(M,g0):
                    assert q[i-1]==q[j-1]==0
                    assert not np.any(A@q[np.array(inds,dtype=int)-1])
                    bases+=1
                cases+=1
                if typ=='div':divis+=1
                elif typ=='near':near+=1
                else:coprime+=1
    return cases,bases,divis,near,coprime

if __name__=='__main__':
    print('periodic reduction (including signed profiles):',periodic_checks(),flush=True)
    print('same-sign two-swap (cases, exact basis vectors, divisible, near-terminal, coprime):',same_sign_checks(),flush=True)
