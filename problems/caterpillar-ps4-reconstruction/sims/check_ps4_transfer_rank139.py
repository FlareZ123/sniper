"""Exact polynomial-transfer and rank-at-most-two exclusion, Agent 139."""
import numpy as np
from itertools import combinations, combinations_with_replacement, product
import random

P = 1000003
assert all(P % i for i in range(2, 1001))

def rref(A):
    A = np.asarray(A, dtype=np.int64) % P
    r = 0
    piv = []
    for j in range(A.shape[1]):
        idx = np.flatnonzero(A[r:, j])
        if not len(idx):
            continue
        i = r + idx[0]
        A[[r, i]] = A[[i, r]]
        A[r] = A[r] * pow(int(A[r, j]), -1, P) % P
        fac = A[:, j].copy()
        fac[r] = 0
        A = (A - fac[:, None] * A[r]) % P
        piv.append(j)
        r += 1
        if r == len(A):
            break
    return A[:r], piv

def rank(A):
    return len(rref(A)[1])

def shifts(a):
    out = np.zeros(a.shape[:-1] + (a.shape[-1] + 3,), dtype=np.int64)
    for z in range(4):
        out[..., z, z:z + a.shape[-1]] = a[..., z, :]
    return out

def prefixes(m):
    pre = [np.eye(4, dtype=np.int64)]
    bridges = [np.eye(4, dtype=np.int64)[:, :, None]]
    for i in range(1, m):
        a = pre[-1]
        pre.append(shifts((a.sum(axis=-2, keepdims=True) - a) % P))
        a = bridges[-1]
        bridges.append(shifts((a.sum(axis=-2, keepdims=True) - a) % P))
    return pre, bridges

def conv(a, b):
    return np.convolve(a, b) % P

def matrices(m):
    pre, br = prefixes(m)
    k, s, D = m // 2, (m + 1) // 2, 3 * m + 1
    def cross(i, j, z, t):
        if i > j:
            return cross(j, i, t, z)
        a = pre[i][z]
        b = br[j-i][z, t]
        c = pre[m-1-j][t, t:t+3*(m-1-j)+1]
        v = conv(conv(a, b), c)
        return np.pad(v, (0, D-len(v)))
    A = np.empty((4*D, s), dtype=np.int64)
    B = np.empty((10*D, k*(k+1)//2), dtype=np.int64)
    for i in range(s):
        for z in range(4):
            A[z*D:(z+1)*D, i] = cross(i,i,z,z)*(1 if i==m-1-i else 2) % P
    for h,(i,j) in enumerate(combinations_with_replacement(range(k),2)):
        for l,(z,t) in enumerate(combinations_with_replacement(range(4),2)):
            v = cross(i,j,z,t)-cross(i,m-1-j,z,t)
            if i != j:
                v += cross(j,i,z,t)-cross(j,m-1-i,z,t)
            B[l*D:(l+1)*D,h] = 2*v % P
    return A,B

def brute(m):
    c = np.array([v for v in product(range(4),repeat=m)
                  if all(v[i]!=v[i+1] for i in range(m-1))],dtype=np.int64)
    X = c.sum(axis=1)
    k,s,D = m//2,(m+1)//2,3*m+1
    a = np.zeros((4*D,s),dtype=np.int64)
    b = np.zeros((10*D,k*(k+1)//2),dtype=np.int64)
    for x in range(D):
        C = c[X==x]
        anti=[]
        for z in range(4):
            v=(C==z).astype(np.int64)
            w=v[:,:k]+v[:,::-1][:,:k]
            if m%2:
                w=np.column_stack((w,v[:,k]))
            a[z*D+x]=w.sum(axis=0)
            anti.append(v[:,:k]-v[:,::-1][:,:k])
        for l,(z,t) in enumerate(combinations_with_replacement(range(4),2)):
            G=anti[z].T@anti[t]
            b[l*D+x]=[G[i,j]+(G[j,i] if i!=j else 0)
                      for i,j in combinations_with_replacement(range(k),2)]
    A,B=matrices(m)
    assert np.array_equal(A,a%P) and np.array_equal(B,b%P)
    print("literal cross-check",m,len(c),flush=True)

def blockrank(A,bs=32):
    # Integer-only panel elimination. Each dot product has <=32 terms.
    A=np.asarray(A,dtype=np.int64)%P
    r=0
    nr,nc=A.shape
    for start in range(0,nc,bs):
        end=min(nc,start+bs)
        r0=r
        F=np.zeros((nr,end-start),dtype=np.int64)
        for j in range(start,end):
            idx=np.flatnonzero(A[r:,j])
            if not len(idx):
                continue
            i=r+idx[0]
            A[[r,i]]=A[[i,r]]
            F[[r,i]]=F[[i,r]]
            b=r-r0
            if b:
                A[r,end:]=(A[r,end:]-F[r,:b]@A[r0:r,end:])%P
            A[r,j:]=A[r,j:]*pow(int(A[r,j]),-1,P)%P
            fac=A[r+1:,j].copy()
            F[r+1:,b]=fac
            A[r+1:,j:end]=(A[r+1:,j:end]-fac[:,None]*A[r,j:end])%P
            r+=1
            if r==nr:
                return r
        if r>r0:
            A[r:,end:]=(A[r:,end:]-F[r:,:r-r0]@A[r0:r,end:])%P
    return r

def cubic_certificate(m,B,piv,C):
    k=m//2
    pairs=list(combinations_with_replacement(range(k),2))
    free=sorted(set(range(len(pairs)))-set(piv))
    d=len(free)
    K=np.zeros((d,len(pairs)),dtype=np.int64)
    K[:,free]=np.eye(d,dtype=np.int64)
    K[:,piv]=-C[:,free].T%P
    assert not np.any(B@K.T%P)
    eye=np.eye(d,dtype=np.int64)
    pts=[*eye]
    for i,j in combinations(range(d),2):
        pts.extend([eye[i]+eye[j],eye[i]-eye[j]])
    for i,j,l in combinations(range(d),3):
        pts.append(eye[i]+eye[j]+eye[l])
    E=np.asarray(pts)
    n=len(E)
    assert n==d*(d+1)*(d+2)//6
    G=np.zeros((k,k,n),dtype=np.int64)
    V=K.T@E.T%P
    for h,(i,j) in enumerate(pairs):
        G[i,j]=G[j,i]=V[h]
    # Sample is deterministic; only a verified full rank counts as success.
    rng=random.Random(139+m)
    triples=list(combinations(range(k),3))
    R=np.empty((n+100,n),dtype=np.int64)
    for h in range(len(R)):
        i,j,l=rng.choice(triples)
        a,b,c=rng.choice(triples)
        R[h]=(G[i,a]*(G[j,b]*G[l,c]-G[j,c]*G[l,b])%P
              -G[i,b]*(G[j,a]*G[l,c]-G[j,c]*G[l,a])%P
              +G[i,c]*(G[j,a]*G[l,b]-G[j,b]*G[l,a])%P)%P
    rr=blockrank(R)
    print("cubic",m,d,n,rr,flush=True)
    assert rr==n

if __name__=="__main__":
    rng=np.random.default_rng(42)
    for sh in [(30,43),(90,110),(200,180)]:
        a=rng.integers(0,P,size=sh)
        assert blockrank(a)==rank(a)
    for m in range(2,9):
        brute(m)
    for m in range(2,46):
        A,B=matrices(m)
        a=rank(A)
        C,piv=rref(B)
        b=len(piv)
        print("moments",m,a,A.shape[1],b,B.shape[1],flush=True)
        assert a==A.shape[1]
        if m<=39:
            assert b==B.shape[1]
        else:
            assert b=={40:204,41:207,42:216,43:220,44:228,45:231}[m]
            cubic_certificate(m,B,piv,C)
