#!/usr/bin/env python3
"""Integer-only Lewis--Won Conj. 3.14 disproof; numpy/scipy required."""
import math
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching, connected_components, maximum_flow
NGRID,MULTIPLIER,K,SCALE,LOG_SCALE=601,137,10000,10**9,10**12

def word_graph(n,a):
    assert math.gcd(n,a)==1
    w=[a*i%n for i in range(n)]
    inv=[0]*n
    for i,j in enumerate(w): inv[j]=i
    H,V={},{}
    for i in range(n):
        for side in (-1,1):
            if (side==-1 and w[i]>0) or (side==1 and w[i]<n-1): H[i,side]=len(H)
            if (side==-1 and inv[i]>0) or (side==1 and inv[i]<n-1): V[i,side]=len(V)
    N=2*n-2
    assert len(H)==len(V)==N
    rows,cols=[],[]
    for i in range(n):
        for j in range(n):
            if w[i]==j: continue
            rows.append(H[i,1 if j>w[i] else -1])
            cols.append(V[j,1 if i>inv[j] else -1])
    A=csr_matrix((np.ones(len(rows),dtype=np.int64),(rows,cols)),shape=(N,N))
    assert A.nnz==n*(n-1) and np.all(A.data==1)
    return A

def allowed_graph(A):
    N=A.shape[0]
    p=maximum_bipartite_matching(A,perm_type='column')
    assert sorted(p.tolist())==list(range(N))
    assert np.all(np.asarray(A[np.arange(N),p]).ravel()==1)
    inv=np.argsort(p)
    _,lab=connected_components(A[:,p],directed=True,connection='strong')
    r,c=A.nonzero()
    keep=lab[r]==lab[inv[c]]
    return csr_matrix((np.ones(int(keep.sum()),dtype=np.int64),(r[keep],c[keep])),shape=A.shape)

def sums(indices,values,n):
    out=np.zeros(n,dtype=np.int64)
    np.add.at(out,indices,values)
    return out

def integer_witness(A,K=K):
    A0=A
    A=allowed_graph(A)
    N=A.shape[0]
    T=A.T.tocsr()
    M=SCALE*SCALE
    lim=np.iinfo(np.int64).max
    assert M<=lim and N*K<=lim
    b=np.full(N,SCALE,dtype=np.int64)
    for _ in range(500):
        assert int(b.max())*N<=lim and int(b.min())>0
        a=M//(A@b)
        assert int(a.max())*N<=lim and int(a.min())>0
        b=M//(T@a)
    assert int(b.max())*N<=lim and int(b.min())>0
    a=M//(A@b)
    assert int(a.min())>0
    r,c=A.nonzero()
    # a_i*b_j <= a_i*sum_j A_ij*b_j <= M on every edge.
    D=(M+(K-10)-1)//(K-10)
    z=(a[r]*b[c])//D
    assert int(z.min())>=0 and int(z.max())<=K
    R=K-sums(r,z,N); C=K-sums(c,z,N)
    assert int(R.min())>=0 and int(C.min())>=0 and int(R.sum())==int(C.sum())
    source,sink=2*N,2*N+1
    rows=np.concatenate((np.full(N,source),r,N+np.arange(N)))
    cols=np.concatenate((np.arange(N),N+c,np.full(N,sink)))
    cap=np.concatenate((R,np.full(len(r),K,dtype=np.int64),C))
    G=csr_matrix((cap,(rows,cols)),shape=(2*N+2,2*N+2),dtype=np.int64)
    f=maximum_flow(G,source,sink,method='dinic')
    assert int(f.flow_value)==int(R.sum())
    extra=np.asarray(f.flow[r,N+c]).ravel().astype(np.int64)
    assert int(extra.min())>=0 and int(extra.max())<=K
    z+=extra
    assert np.all(np.asarray(A0[r,c]).ravel()==1)
    assert int(z.min())>=0 and int(z.max())<=K
    assert np.all(sums(r,z,N)==K) and np.all(sums(c,z,N)==K)
    h=np.bincount(z,minlength=K+1)
    assert sum(i*int(h[i]) for i in range(K+1))==N*K
    return h,A.nnz,int(R.sum())

def layered_max(n):
    fac=[math.factorial(k) for k in range(n//2+1)]
    S=[1]
    best,best_m=0,0
    for m in range(1,n//2+1):
        prev=S
        S=[0]+[(prev[k-1] if k<=len(prev) else 0)+(k*prev[k] if k<len(prev) else 0) for k in range(1,m+1)]
        count=sum((S[k]*fac[k]*pow(k,n-2*m))**2 for k in range(1,m+1))
        if count>best: best,best_m=count,m
    return best,best_m

def ceildiv(a,b): return -(-a//b)

def log_unit(p,q):
    # Bounds on LOG_SCALE * ln(p/q), 1<=p/q<=2.
    assert q<=p<=2*q
    t,u=p-q,p+q
    lo=hi=0
    a,b=t,u
    for j in range(16):
        num=2*LOG_SCALE*a;den=(2*j+1)*b
        lo+=num//den;hi+=ceildiv(num,den)
        a*=t*t;b*=u*u
    hi+=ceildiv(2*LOG_SCALE*a*u*u,33*b*(u*u-t*t))
    return lo,hi
LN2=log_unit(2,1)

def log_int(x):
    assert x>0
    k=x.bit_length()-1
    lo,hi=log_unit(x,1<<k)
    return k*LN2[0]+lo,k*LN2[1]+hi

def compare(h,n=NGRID,K=K):
    N=2*n-2
    E,m=layered_max(n)
    lfac=sum(log_int(i)[0] for i in range(1,N+1))
    ufac=sum(log_int(i)[1] for i in range(1,N+1))
    lnN=log_int(N);lnK=log_int(K)
    slo=shi=0
    for i in range(1,len(h)):
        if h[i]:
            lo,hi=log_int(i);c=i*int(h[i]);slo+=c*lo;shi+=c*hi
    Hlo=K*N*lnK[0]-shi;Hhi=K*N*lnK[1]-slo
    Llo=Hlo+K*(lfac-N*lnN[1]);Lhi=Hhi+K*(ufac-N*lnN[0])
    elo,ehi=log_int(E)
    gap=Llo-K*ehi
    assert gap>0
    D=K*LOG_SCALE
    print('best layered m:',m,'decimal digits:',len(str(E)))
    print('1000*ln(best layered) in',1000*elo//LOG_SCALE,ceildiv(1000*ehi,LOG_SCALE))
    print('1000*H in',1000*Hlo//D,ceildiv(1000*Hhi,D))
    print('1000*ln(permanent lower bound) in',1000*Llo//D,ceildiv(1000*Lhi,D))
    print('1000*certified log gap >=',1000*gap//D)
    return m,1000*gap//D

if __name__=='__main__':
    A=word_graph(NGRID,MULTIPLIER)
    h,nnz,deficit=integer_witness(A)
    print('grid:',NGRID,'multiplier:',MULTIPLIER,'ports:',A.shape[0])
    print('word edges:',A.nnz,'retained:',nnz,'flow:',deficit,'denominator:',K)
    print('positive witness edges:',sum(int(i) for i in h[1:]))
    m,gap=compare(h)
    assert m==92 and gap>90000
    print('PASS: modular permutation beats every conjectured layered grid')
