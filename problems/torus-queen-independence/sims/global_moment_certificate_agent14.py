"""Global occupied-moment constraints and repeated-group peeling.

Run: python global_moment_certificate_agent14.py
Exact integer/finite-field arithmetic; requires NumPy and Numba.
"""
import collections
import itertools
import numpy as np
from numba import njit
from four_fiber_moments_agent14 import orbits,mat,data,evaluate
from four_fiber_affine_agent14 import param
from coarse_modular_certificate_agent14 import D

@njit
def rref_fast(A,p):
    A=A.copy()%p; m,n=A.shape; k=0
    piv=np.full(min(m,n),-1,np.int64)
    for j in range(n):
        i=k
        while i<m and A[i,j]==0: i+=1
        if i==m: continue
        for l in range(n): A[k,l],A[i,l]=A[i,l],A[k,l]
        u=1
        while u*A[k,j]%p!=1: u+=1
        for l in range(j,n): A[k,l]=A[k,l]*u%p
        for i in range(m):
            if i==k: continue
            t=A[i,j]
            if t:
                for l in range(j,n): A[i,l]=(A[i,l]-t*A[k,l])%p
        piv[k]=j; k+=1
        if k==m: break
    return A[:k],piv[:k]

def null_fast(A,p):
    R,piv=rref_fast(A,p); n=A.shape[1]
    free=np.setdiff1d(np.arange(n),piv)
    B=np.zeros((n,len(free)),np.int64)
    B[free,np.arange(len(free))]=1
    B[piv]=-R[:,free]%p
    return B

def global_map(p):
    Ds,hn,hd,hcount,js,pivs=data()
    V=np.array(list(itertools.product(range(p),repeat=3)),np.int64)
    A=np.zeros((26*p*p,3*p**3),np.int64)
    for e,d in enumerate(D):
        Q=(V[:,js[e]]-V[:,pivs[e],None]*Ds[e,js[e]])%p
        L=Q@np.array([p,1])
        for a,z in enumerate(L):
            for j in range(2):
                r=2*(e*p*p+z)+j
                A[r,3*a+js[e,j]]=1
                A[r,3*a+pivs[e]]=-d[js[e,j]]%p
    return A

def extra(S,p,N):
    W,nums,ss,lab,reps,off,label_idx=param(S,p)
    k=len(S); g=W.shape[1]-3*k
    if g==0: return 0,0
    C=np.empty((N.shape[0],W.shape[0]),np.int64)
    for e in range(13):
        for z in range(nums[e]):
            q=lab[e,reps[e,z]]
            C[:,off[e]+2*z:off[e]+2*z+2]=N[:,2*(e*p*p+q):2*(e*p*p+q)+2]
    # The sparse point-lift subspace lies in the global image.
    assert not np.any(C@W[:,:3*k]%p)
    R=C@W[:,3*k:]%p
    return g,len(rref_fast(R,p)[1])

@njit
def peel(S,p,D,hn,hd,hcount,js,pivs):
    _,nums,ss,lab,reps,off=mat(S,p,D,hn,hd,hcount,js,pivs)
    k=len(S); active=ss>1; matched=nums==k
    while True:
        changed=False
        for e in range(13):
            if matched[e]: continue
            total=0; slopes=0; maxmass=0; groups=0
            for z in range(nums[e]):
                if active[e,z]:
                    total+=ss[e,z]; maxmass=max(maxmass,ss[e,z]); groups+=1
            clean=np.zeros(k,np.int64)
            for h in range(len(hn)):
                contains=False; good=False
                for j in range(hcount[h]):
                    d=hd[h,j]
                    if d==e: contains=True
                    if matched[d]: good=True
                if not contains or not good: continue
                slopes+=1
                ts=np.zeros(k,np.int64)
                for z in range(nums[e]):
                    if active[e,z]:
                        for j in range(3): ts[z]+=S[reps[e,z],j]*hn[h,j]
                        ts[z]%=p
                for z in range(nums[e]):
                    if not active[e,z]: continue
                    alone=True
                    for y in range(nums[e]):
                        if y!=z and active[e,y] and ts[z]==ts[y]:
                            alone=False; break
                    if alone: clean[z]+=1
            if slopes>min(total,maxmass+groups-1):
                active[e,:]=False; matched[e]=True; changed=True
                continue
            for z in range(nums[e]):
                if active[e,z] and clean[z]>ss[e,z]:
                    active[e,z]=False; changed=True
            if not np.any(active[e]): matched[e]=True; changed=True
        if not changed: break
    return matched,active,nums,ss

@njit
def peel_census(A,p,D,hn,hd,hcount,js,pivs):
    R=np.zeros((len(A),3),np.int64)
    for i,S in enumerate(A):
        m,a,nums,ss=peel(S,p,D,hn,hd,hcount,js,pivs)
        R[i,0]=13-np.sum(m); R[i,1]=np.sum(a)
        if R[i,0]==1:
            e=np.flatnonzero(~m)[0]; R[i,2]=np.sum(np.abs(D[e]))
    return R

if __name__=='__main__':
    expected={
        (5,4):(997,{(1,1):33,(2,2):2,(3,3):1}),
        (7,4):(12264,{(1,1):77,(2,2):2,(3,3):1}),
        (5,5):(20516,{(1,1):1993,(2,2):124,(3,3):20,(4,4):7}),
    }
    for p in (5,7):
        G=global_map(p); N=null_fast(G.T,p).T
        assert not np.any(N@G%p)
        print('GLOBAL',p,G.shape,N.shape,flush=True)
        for k in ([4,5] if p==5 else [4]):
            A=orbits(p,k); R=evaluate(A,p,*data())
            assert len(A)==expected[p,k][0]
            assert np.all(R[:,0]>=0)
            hist=collections.Counter()
            for S in A[R[:,0]>0]:
                g,r=extra(S,p,N); assert g==r,(p,S,g,r)
                hist[g,r]+=1
            print('MOMENT',p,k,len(A),hist,flush=True)
            assert dict(hist)==expected[p,k][1]
            P=peel_census(A,p,*data())
            assert np.all((P[:,0]==0)|((P[:,0]==1)&(P[:,1]==1)&(P[:,2]==1)))
            print('PEEL',p,k,collections.Counter(map(tuple,P)),flush=True)
            if (p,k)==(5,5):
                assert np.sum(P[:,0]==1)==9
    print('PASS: all tested first moments lift; only single-axis single-fiber residuals remain')
