"""Exact global second-moment sparsity certificates, for p=5,7 and supports 3,4.
Run python global_second_moment_agent14.py. Requires numpy, numba.
"""
import itertools, numpy as np, collections
from numba import njit
from four_fiber_moments_agent14 import mat,data,rank,orbits
from global_moment_certificate_agent14 import global_map,null_fast
from coarse_modular_certificate_agent14 import D

PAIRS3=list(itertools.combinations_with_replacement(range(3),2))
PAIRS2=list(itertools.combinations_with_replacement(range(2),2))
def quotient_matrix(e):
    i=next(i for i,x in enumerate(e) if x); js=[j for j in range(3) if j!=i]
    P=np.zeros((2,3),np.int64)
    for k,j in enumerate(js):
        P[k,j]=1; P[k,i]=-e[j]
    return P

def tensor_projection(P):
    R=np.zeros((3,6),np.int64)
    for i,(a,b) in enumerate(PAIRS2):
        for j,(c,d) in enumerate(PAIRS3):
            R[i,j]=P[a,c]*P[b,d]+(P[a,d]*P[b,c] if c!=d else 0)
    return R

def global_map2(p):
    V=np.array(list(itertools.product(range(p),repeat=3)),np.int64)
    rows=39*p*p
    A=np.zeros((rows,6*p**3),np.int64)
    B=np.zeros((rows,3*p**3),np.int64)
    for e,d in enumerate(D):
        P=quotient_matrix(d); R=tensor_projection(P)
        Q=V@P.T; L=(Q%p)@np.array([p,1]); C=Q//p
        for a,z in enumerate(L):
            off=3*(e*p*p+z)
            A[off:off+3,6*a:6*a+6]=R
            for j,(u,v) in enumerate(PAIRS2):
                B[off+j,3*a:3*a+3]=C[a,u]*P[v]+C[a,v]*P[u]
    G=global_map(p); K=null_fast(G,p)
    assert not np.any(G@K%p)
    return np.c_[A,B@K%p]%p

@njit
def mat2(S,p,D,hn,hd,hcount,js,pivs):
    _,nums,ss,lab,reps,off1=mat(S,p,D,hn,hd,hcount,js,pivs)
    k=len(S); off=off1//2*3
    A=np.zeros((47*k,off[-1]),np.int64); r=0
    for h in range(len(hn)):
        ds=hd[h]; n=hcount[h]; v=hn[h]; ts=np.zeros(k,np.int64)
        for a in range(k):
            for j in range(3): ts[a]+=S[a,j]*v[j]
            ts[a]%=p
        for a in range(k):
            seen=False
            for i in range(a):
                if ts[i]==ts[a]: seen=True; break
            if seen: continue
            for u in range(1,n):
                for d,sign in ((ds[0],1),(ds[u],-1)):
                    for z in range(nums[d]):
                        if ts[reps[d,z]]==ts[a]:
                            x,y=v[js[d,0]],v[js[d,1]]
                            A[r,off[d]+3*z]=sign*x*x%p
                            A[r,off[d]+3*z+1]=sign*2*x*y%p
                            A[r,off[d]+3*z+2]=sign*y*y%p
                r+=1
    return A[:r],nums,ss,lab,reps,off

def extra2(S,p,N):
    M,nums,ss,lab,reps,off=mat2(S,p,*data())
    k=len(S); n=M.shape[1]; r0=rank(M.copy(),p); g=n-r0-6*k
    C=np.empty((N.shape[0],n),np.int64)
    for e in range(13):
        for z in range(nums[e]):
            q=lab[e,reps[e,z]]
            C[:,off[e]+3*z:off[e]+3*z+3]=N[:,3*(e*p*p+q):3*(e*p*p+q)+3]
    r1=rank(np.vstack([M,C]),p)
    return g,n-r1-6*k

if __name__=='__main__':
    expected={(5,3):49,(5,4):997,(7,3):188,(7,4):12264}
    for p in (5,7):
        G=global_map2(p); N=null_fast(G.T,p).T
        assert not np.any(N@G%p)
        print('GLOBAL SECOND MOMENT',p,G.shape,N.shape,flush=True)
        for k in (3,4):
            A=orbits(p,k); assert len(A)==expected[p,k]
            hist=collections.Counter()
            for S in A:
                a,b=extra2(S,p,N)
                assert a>=0 and b==0,(p,S,a,b)
                hist[a,b]+=1
            print('SUPPORT',p,k,len(A),hist,flush=True)
    print('PASS: every tested residual second moment lifts sparsely')
