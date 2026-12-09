"""Deterministic floating corroboration; analytic proof in odd-conference-agent43.md."""
import numpy as np
from math import sqrt
from functools import reduce

def clifford(d):
    X=np.array([[0,1],[1,0]],complex)
    Y=np.array([[0,-1j],[1j,0]],complex)
    Z=np.diag([1,-1]).astype(complex)
    I=np.eye(2,dtype=complex)
    h=d//2
    if h==0: return np.ones((1,1,1),complex)
    out=[]
    for j in range(h):
        for A in [X,Y]:
            out.append(reduce(np.kron,[Z]*j+[A]+[I]*(h-j-1)))
    if d%2: out.append(reduce(np.kron,[Z]*h))
    return np.stack(out)

def simplex(r):
    H=np.zeros((r-1,r))
    for j in range(1,r):
        H[j-1,:j]=1/sqrt(j*(j+1))
        H[j-1,j]=-j/sqrt(j*(j+1))
    return sqrt(r/(r-1))*H.T

def conference(m):
    assert m>=5 and m%2
    r=(m-1)//2
    v=np.zeros((r+1,r))
    v[0,0]=1
    v[1:,0]=-1/(2*r)
    v[1:,1:]=sqrt(1-1/(4*r*r))*simplex(r)
    G=clifford(r)
    V=np.array([v[0]+2*np.cos(2*np.pi*a*np.arange(1,r+1)/m)@v[1:] for a in range(m)])/m
    blocks=np.einsum('ad,dij->aij',V,G)
    return np.block([[blocks[(j-i)%m] for j in range(m)] for i in range(m)]), G.shape[-1]

def check(m):
    Z,d=conference(m)
    I=np.eye(m*d)
    hermitian=np.max(np.abs(Z-Z.conj().T))
    involution=np.max(np.abs(Z@Z-I))
    diag=max(np.max(np.abs(Z[i*d:(i+1)*d,i*d:(i+1)*d])) for i in range(m))
    off=max(np.max(np.abs(A@A.conj().T-np.eye(d)/(m-1))) for j in range(1,m) for A in [Z[:d,j*d:(j+1)*d]])
    assert max(hermitian,involution,diag,off)<1e-10
    L,R=(I+Z)/sqrt(2),(I-Z)/sqrt(2)
    B=[L[:,i*d:(i+1)*d]@R[:,i*d:(i+1)*d].conj().T for i in range(m)]
    assert np.max(np.abs(sum(B)))<1e-10
    if m<=11:
        norm=lambda A: np.linalg.svd(A,compute_uv=False).sum()
        w=[norm(A) for A in B]
        W=sum(w); n=W-norm(sum(B))
        E=sum(w[i]+w[j]-norm(B[i]+B[j]) for i in range(m) for j in range(i+1,m))
        assert abs(n*n/(W*E)-(1+sqrt((m-2)/(m-1))))<1e-10
    print(f'm={m:2d}, block rank={d:2d}, max residual={max(hermitian,involution,diag,off):.3e}, R={1+sqrt((m-2)/(m-1)):.12f}')

if __name__=='__main__':
    for m in range(5,20,2): check(m)
