"""Pooled three-palette signature, exact joint moments and cubic ranks."""
from check_ps4_transfer_rank139 import (
    P, shifts, conv, matrices, rank, rref, cubic_certificate,
)
from itertools import combinations_with_replacement, product
import numpy as np

FEATURES = {
    (0,1,2): [[1,0,0,0],[1,0,1,0],[0,1,0,0],[0,0,0,0]],
    (0,1,3): [[1,0,0,0],[0,1,0,1],[1,0,0,0],[0,1,0,0]],
    (0,2,3): [[2,0,0,0],[1,0,1,0],[0,0,0,1],[0,0,1,0]],
    (1,2,3): [[0,2,1,1],[0,1,0,1],[0,0,1,0],[0,0,0,0]],
}
PAIRS = list(combinations_with_replacement(range(4),2))

def pref_palette(m,pal):
    mask=np.array([i in pal for i in range(4)],dtype=np.int64)
    pre=[np.eye(4,dtype=np.int64)*mask[:,None]]
    bridges=[np.eye(4,dtype=np.int64)[:,:,None]*mask[:,None,None]]
    for i in range(1,m):
        a=pre[-1]
        pre.append(shifts((a.sum(axis=-2,keepdims=True)-a)%P)*mask[:,None])
        a=bridges[-1]
        bridges.append(shifts((a.sum(axis=-2,keepdims=True)-a)%P)*mask[None,:,None])
    return pre,bridges

def palette_mat(m,pal,features):
    pre,br=pref_palette(m,pal)
    k,s,D=m//2,(m+1)//2,3*m+1
    def cross(i,j,z,t):
        if i>j:return cross(j,i,t,z)
        a=pre[i][z]; b=br[j-i][z,t]
        c=pre[m-1-j][t,t:t+3*(m-1-j)+1]
        v=conv(conv(a,b),c)
        return np.pad(v,(0,D-len(v)))
    A=np.zeros((4,D,s),dtype=np.int64)
    B=np.zeros((10,D,k*(k+1)//2),dtype=np.int64)
    for i in range(s):
        for z in pal:
            A[z,:,i]=cross(i,i,z,z)*(1 if i==m-1-i else 2)%P
    for h,(i,j) in enumerate(combinations_with_replacement(range(k),2)):
        for l,(z,t) in enumerate(PAIRS):
            if z not in pal or t not in pal:continue
            v=cross(i,j,z,t)-cross(i,m-1-j,z,t)
            if i!=j:v+=cross(j,i,z,t)-cross(j,m-1-i,z,t)
            B[l,:,h]=2*v%P
    F=np.asarray(features,dtype=np.int64)
    Q=np.array([[F[a,z]*F[b,t]+(F[a,t]*F[b,z] if z!=t else 0)
                 for z,t in PAIRS] for a,b in PAIRS],dtype=np.int64)
    return (F@A.reshape(4,-1)).reshape(-1,s)%P,(Q@B.reshape(10,-1)).reshape(-1,k*(k+1)//2)%P

def pooled(m):
    k,s,D=m//2,(m+1)//2,3*m+1
    a=np.zeros((4*D,s),dtype=np.int64)
    b=np.zeros((10*D,k*(k+1)//2),dtype=np.int64)
    for pal,F in FEATURES.items():
        x,y=palette_mat(m,pal,F)
        a=(a+x)%P;b=(b+y)%P
    return a,b

def joint(m):
    A,B=matrices(m)
    a,b=pooled(m)
    return np.vstack([A,a]),np.vstack([B,b])

def brute(m):
    k,s,D=m//2,(m+1)//2,3*m+1
    a=np.zeros((4,D,s),dtype=np.int64)
    b=np.zeros((10,D,k*(k+1)//2),dtype=np.int64)
    n=0
    for pal,F in FEATURES.items():
        F=np.asarray(F,dtype=np.int64)
        for c in product(pal,repeat=m):
            if any(c[i]==c[i+1] for i in range(m-1)):continue
            n+=1
            X=sum(c)
            g=F[:,list(c)]
            sym=g[:,:k]+g[:,::-1][:,:k]
            if m%2:sym=np.column_stack([sym,g[:,k]])
            a[:,X]+=sym
            anti=g[:,:k]-g[:,::-1][:,:k]
            for l,(z,t) in enumerate(PAIRS):
                G=np.outer(anti[z],anti[t])
                b[l,X]+=[G[i,j]+(G[j,i] if i!=j else 0)
                         for i,j in combinations_with_replacement(range(k),2)]
    A,B=pooled(m)
    assert np.array_equal(A,a.reshape(A.shape)%P)
    assert np.array_equal(B,b.reshape(B.shape)%P)
    print("literal pooled cross-check",m,n,flush=True)

if __name__=="__main__":
    for m in range(2,8):brute(m)
    for m,expected in [(46,269),(47,273),(48,284),(49,285),(50,298),(51,301)]:
        A,B=joint(m)
        a=rank(A);C,piv=rref(B)
        print("joint",m,a,A.shape[1],len(piv),B.shape[1],flush=True)
        assert a==A.shape[1] and len(piv)==expected
        cubic_certificate(m,B,piv,C)
