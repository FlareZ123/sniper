"""Exact coarse-support orbit enumeration and first-moment reconstruction.

Python 3 + NumPy + Numba. No input data files needed.
Imported by four_fiber_residual_agent14.py.
"""
import itertools
import numpy as np
from numba import njit
from coarse_modular_certificate_agent14 import D, H

@njit
def canonical(S,diff,lin,maps,counts,q):
    k=len(S); best=q**(k-1); vals=np.empty(k-1,np.int64)
    for i in range(k):
        a=S[i]
        for j in range(k):
            if i==j: continue
            v=diff[S[j],a]
            for mi in range(counts[v]):
                g=maps[v,mi]; t=0
                for z in range(k):
                    if z!=i:
                        vals[t]=lin[g,diff[S[z],a]]; t+=1
                for t in range(1,k-1):
                    x=vals[t]; s=t
                    while s>0 and vals[s-1]>x:
                        vals[s]=vals[s-1]; s-=1
                    vals[s]=x
                code=0
                for t in range(k-1): code=code*q+vals[t]
                if code<best: best=code
    return best

@njit
def enumerate_codes(k,reps,diff,lin,maps,counts,q):
    seen=np.zeros(q**(k-1),np.uint8); S=np.zeros(k,np.int64)
    for v in reps:
        S[1]=v
        if k==3:
            for j in range(1,q):
                if j==v: continue
                S[2]=j; seen[canonical(S,diff,lin,maps,counts,q)]=1
        elif k==4:
            for j in range(1,q):
                if j==v: continue
                S[2]=j
                for m in range(j+1,q):
                    if m==v: continue
                    S[3]=m
                    seen[canonical(S,diff,lin,maps,counts,q)]=1
        elif k==5:
            for j in range(1,q):
                if j==v: continue
                S[2]=j
                for m in range(j+1,q):
                    if m==v: continue
                    S[3]=m
                    for l in range(m+1,q):
                        if l==v: continue
                        S[4]=l
                        seen[canonical(S,diff,lin,maps,counts,q)]=1
        else:
            raise ValueError('unsupported support size')
    return np.flatnonzero(seen)

def orbits(p,k=4):
    q=p**3
    V=np.array(list(itertools.product(range(p),repeat=3)),dtype=np.int64)
    weights=np.array([p*p,p,1])
    diff=((V[:,None,:]-V[None,:,:])%p)@weights
    transforms=[]
    for perm in itertools.permutations(range(3)):
        for signs in itertools.product([-1,1],repeat=3):
            for c in range(1,(p+1)//2):
                transforms.append(((V[:,perm]*np.array(signs)*c)%p)@weights)
    lin=np.array(transforms,dtype=np.int64)
    assert len(np.unique(lin,axis=0))==len(lin)
    mv=lin.min(axis=0); reps=np.unique(mv[1:])
    maps=np.zeros((q,len(lin)),np.int64); counts=np.zeros(q,np.int64)
    for i in range(1,q):
        a=np.flatnonzero(lin[:,i]==mv[i])
        maps[i,:len(a)]=a; counts[i]=len(a)
    codes=enumerate_codes(k,reps,diff,lin,maps,counts,q)
    S=np.zeros((len(codes),k),dtype=np.int64)
    for j in range(k-1,0,-1):
        S[:,j]=codes%q; codes=codes//q
    return V[S]

@njit
def rank(A,p):
    m,n=A.shape; k=0
    for j in range(n):
        i=k
        while i<m and A[i,j]%p==0: i+=1
        if i==m: continue
        for l in range(j,n): A[k,l],A[i,l]=A[i,l],A[k,l]
        u=1
        while u*A[k,j]%p!=1: u+=1
        for l in range(j,n): A[k,l]=A[k,l]*u%p
        for i in range(k+1,m):
            t=A[i,j]%p
            if t:
                for l in range(j,n): A[i,l]=(A[i,l]-t*A[k,l])%p
        k+=1
        if k==m: break
    return k

@njit
def mat(S,p,D,hn,hd,hcount,js,pivs):
    k=len(S)
    lab=np.zeros((13,k),np.int64); reps=np.zeros((13,k),np.int64)
    nums=np.zeros(13,np.int64); offset=np.zeros(14,np.int64)
    ss=np.zeros((13,k),np.int64)
    for e in range(13):
        for a in range(k):
            q=0
            for j in range(2):
                q=q*p+(S[a,js[e,j]]-D[e,js[e,j]]*S[a,pivs[e]])%p
            lab[e,a]=q
            z=0
            while z<nums[e] and lab[e,reps[e,z]]!=q: z+=1
            if z==nums[e]:
                reps[e,z]=a; nums[e]+=1
            ss[e,z]+=1
        offset[e+1]=offset[e]+2*nums[e]
    A=np.zeros((47*k,offset[-1]),np.int64); r=0
    for h in range(len(hn)):
        ds=hd[h]; n=hcount[h]; v=hn[h]
        ts=np.zeros(k,np.int64)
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
                            for j in range(2):
                                A[r,offset[d]+2*z+j]=sign*v[js[d,j]]%p
                r+=1
    return A[:r],nums,ss,lab,reps,offset

@njit
def evaluate(A,p,D,hn,hd,hcount,js,pivs):
    out=np.zeros((len(A),3),np.int64)
    for i in range(len(A)):
        S=A[i]; M,nums,ss,lab,reps,off=mat(S,p,D,hn,hd,hcount,js,pivs)
        out[i,0]=M.shape[1]-rank(M,p)-3*len(S)
        matched=nums==len(S)
        while True:
            anynew=False
            for e in range(13):
                if matched[e]: continue
                slopes=0
                for h in range(len(hn)):
                    contains=False; good=False
                    for j in range(hcount[h]):
                        d=hd[h,j]
                        if d==e: contains=True
                        if matched[d]: good=True
                    if contains and good: slopes+=1
                mass=0; maxmass=0; groups=0
                for s in ss[e]:
                    if s>1:
                        mass+=s; maxmass=max(maxmass,s); groups+=1
                if slopes>min(mass,maxmass+groups-1):
                    matched[e]=True; anynew=True
            if not anynew: break
        out[i,1]=13-np.sum(matched)
        if out[i,1]==1:
            e=np.flatnonzero(~matched)[0]
            if nums[e]==1 and np.sum(np.abs(D[e]))==1: out[i,2]=1
    return out

def data():
    Ds=np.array(D,dtype=np.int64); hn=np.array(list(H),np.int64)
    hd=np.full((len(H),4),-1,np.int64); hcount=np.zeros(len(H),np.int64)
    for h,ds in enumerate(H.values()):
        hd[h,:len(ds)]=ds; hcount[h]=len(ds)
    pivs=np.array([next(i for i,x in enumerate(e) if x) for e in D])
    js=np.array([[j for j in range(3) if j!=i] for i in pivs])
    return Ds,hn,hd,hcount,js,pivs
