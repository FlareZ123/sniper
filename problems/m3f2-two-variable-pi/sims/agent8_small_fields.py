"""Deterministic exact lower rank certificates over the six fields of size <9."""
import random
import numpy as np

for q, degree in [(2,6),(3,7),(4,8),(5,8),(7,8),(8,8)]:
    rng=random.Random(20261130+q)
    N=256
    samples=np.array([rng.randrange(q) for _ in range(N*18)],dtype=np.int64).reshape(N,2,3,3)
    A,B=samples[:,0],samples[:,1]
    extension=q in (4,8)
    if extension:
        modulus={4:0b111,8:0b1011}[q]
        def field_mul(a,b):
            z=0
            while b:
                if b&1:z^=a
                b>>=1;a<<=1
                if a&q:a^=modulus
            return z
        T=np.array([[field_mul(a,b) for b in range(q)] for a in range(q)],dtype=np.int64)
        inv=np.zeros(q,dtype=np.int64)
        for a in range(1,q):
            v=np.flatnonzero(T[a]==1);assert len(v)==1;inv[a]=v[0]
        def mm(a,b):
            return T[a[..., :,0,None],b[...,None,0,:]] ^ T[a[..., :,1,None],b[...,None,1,:]] ^ T[a[..., :,2,None],b[...,None,2,:]]
    else:
        def mm(a,b):return (a@b)%q
    P=np.broadcast_to(np.eye(3,dtype=np.int64),(N,1,3,3)).copy();cols=[]
    for d in range(degree+1):
        cols.append(P.transpose(1,0,2,3).reshape(1<<d,-1))
        if d<degree:P=np.stack([mm(P,A[:,None]),mm(P,B[:,None])],axis=2).reshape(N,1<<(d+1),3,3)
    M=np.concatenate(cols).T.copy();r=0
    for i in range(M.shape[1]):
        idx=np.flatnonzero(M[r:,i])
        if len(idx)==0:continue
        j=r+idx[0];M[[r,j]]=M[[j,r]]
        if extension:
            M[r,i:]=T[M[r,i:],inv[M[r,i]]]
            M[r+1:,i:]^=T[M[r+1:,i,None],M[r,i:]]
        else:
            M[r,i:]=(M[r,i:]*pow(int(M[r,i]),-1,q))%q
            M[r+1:,i:]=(M[r+1:,i:]-M[r+1:,i,None]*M[r,i:])%q
        r+=1
    print(q,degree,r,M.shape[1],flush=True)
    assert r==M.shape[1]
