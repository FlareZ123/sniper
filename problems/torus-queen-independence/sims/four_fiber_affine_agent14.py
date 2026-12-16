"""Affine first-moment parametrization and exhaustive singleton matchings.

The first twelve columns parameterize lifts of four coarse points; the
remaining columns form a complement in the first-moment nullspace.
"""
import itertools
import numpy as np
from four_fiber_moments_agent14 import mat,data
from coarse_modular_certificate_agent14 import D,H

def rref(A,p):
    A=np.asarray(A,dtype=np.int64).copy()%p
    m,n=A.shape; k=0; piv=[]
    for j in range(n):
        ii=np.flatnonzero(A[k:,j])
        if not len(ii): continue
        i=k+ii[0]; A[[i,k]]=A[[k,i]]
        A[k]=A[k]*pow(int(A[k,j]),-1,p)%p
        t=A[:,j].copy(); t[k]=0
        A=(A-t[:,None]*A[k])%p
        piv.append(j); k+=1
        if k==m: break
    return A[:k],piv

def nullspace(A,p):
    R,piv=rref(A,p); n=A.shape[1]
    free=[j for j in range(n) if j not in piv]
    B=np.zeros((n,len(free)),np.int64)
    for i,f in enumerate(free): B[f,i]=1
    B[piv]=-R[:,free]%p
    return B

def param(S,p):
    Ds,hn,hd,hcount,js,pivs=data()
    M,nums,ss,lab,reps,off=mat(S,p,Ds,hn,hd,hcount,js,pivs)
    n=M.shape[1]; k=len(S)
    V=np.zeros((n,3*k),np.int64); label_idx=np.zeros((13,k),np.int64)
    for e,d in enumerate(D):
        for a in range(k):
            z=next(z for z in range(nums[e]) if lab[e,reps[e,z]]==lab[e,a])
            label_idx[e,a]=off[e]+2*z
            for j in range(2):
                V[off[e]+2*z+j,3*a+js[e,j]]=1
                V[off[e]+2*z+j,3*a+pivs[e]]=-d[js[e,j]]%p
    assert not np.any(M@V%p)
    B=nullspace(M,p); _,pi=rref(np.c_[V,B],p)
    assert pi[:3*k]==list(range(3*k))
    W=np.c_[V,B][:,pi]; assert W.shape[1]==B.shape[1]
    return W,nums,ss,lab,reps,off,label_idx

def constraints(S,p,W,nums,ss,lab,reps,off,label_idx):
    n=W.shape[1]; result={}; Ds,hn,hd,hcount,js,pivs=data()
    for h,ds in H.items():
        h=np.array(h); base=S@h
        groups=[np.flatnonzero(base%p==t) for t in np.unique(base%p)]
        for inds in groups:
            if len(inds)<2: continue
            all_singles=[e for e in ds if len({lab[e,a] for a in inds})==len(inds)]
            for e,f in itertools.combinations(all_singles,2):
                l=len(inds); left=np.empty((l,n+1),np.int64); right=left.copy()
                for i,a in enumerate(inds):
                    for d,M in [(e,left),(f,right)]:
                        idx=label_idx[d,a]
                        M[i,:n]=h[js[d]]@W[idx:idx+2]
                        M[i,-1]=base[a]//p
                left%=p; right%=p
                if sorted(map(tuple,left))==sorted(map(tuple,right)): continue
                key=tuple(sorted(map(tuple,left)))+tuple(sorted(map(tuple,right)))
                if key in result: continue
                branches=[]; seen=set()
                for perm in itertools.permutations(range(l)):
                    M=(left-right[list(perm)])%p
                    R,pi=rref(M,p)
                    if pi and pi[-1]==n: continue
                    t=tuple(map(tuple,R))
                    if t not in seen: seen.add(t); branches.append(R)
                result[key]=branches
    return list(result.values())

def advance(S,p):
    W,*xs=param(S,p); n=W.shape[1]; k=len(S); g=n-3*k
    cs=constraints(S,p,W,*xs)
    def zdead(R,pi):
        for j in range(3*k,n):
            if j not in pi: return False
            row=R[pi.index(j)]
            if row[j]!=1 or np.count_nonzero(row)!=1: return False
        return True
    states=[np.empty((0,n+1),np.int64)]; step=0
    cs.sort(key=lambda x:(len(x),-sum(np.count_nonzero(t[:,3*k:n]) for t in x)))
    for branches in cs:
        out={}
        for R in states:
            for M in branches:
                Q,pi=rref(np.vstack([R,M]),p)
                if pi and pi[-1]==n: continue
                if zdead(Q,pi): continue
                key=tuple(map(tuple,Q)); out[key]=Q
        step+=1; states=list(out.values())
        if not states: return g,len(cs),step,0,[]
    return g,len(cs),step,len(states),states

def gauge_states(states,n,p):
    G=np.zeros((3,n+1),np.int64); G[:,:3]=np.eye(3,dtype=np.int64)
    out=[]
    for R in states:
        R,pi=rref(np.vstack([R,G]),p)
        if pi and pi[-1]==n: continue
        free=[j for j in range(n) if j not in pi]
        b=np.zeros(n,np.int64); B=np.zeros((len(free),n),np.int64)
        for i,j in enumerate(free): B[i,j]=1
        for i,j in enumerate(pi):
            b[j]=-R[i,-1]%p; B[:,j]=-R[i,free]%p
        V=np.array(list(itertools.product(range(p),repeat=len(free))),np.int64)
        X=(V@B+b)%p
        out.append(X)
    return np.unique(np.vstack(out),axis=0) if out else np.zeros((0,n),np.int64)
