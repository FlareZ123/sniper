"""Exact finite certificates for Agent 51's Mare MO 502047 manuscript.
Python 3 + numpy, sympy, scipy. Run:
    python certify.py
    g++ -O3 -std=c++17 posets7.cpp -o posets7
    ./posets7 > posets7.txt
    python certify.py --seven posets7.txt
No stochastic step. The only modular rank claims are lower bounds.
"""
import argparse
from collections import Counter, deque
import numpy as np
import sympy as sp
from scipy.sparse import lil_matrix

def br(X,Y):
    return X@Y-Y@X

def lie_dim(A,p=65521,stop=None):
    assert sp.isprime(p)
    n=len(A)
    U=np.asarray(A,dtype=np.int64)%p
    D=U.T.copy()
    pivots={}
    Q=deque()
    # With all entries reduced, n*(p-1)**2 < 2**63 in these uses.
    assert n*(p-1)**2 < 2**63
    def add(X):
        x=X.ravel().copy()%p
        while np.any(x):
            i=int(np.flatnonzero(x)[0])
            b=pivots.get(i)
            if b is None:
                x=x*pow(int(x[i]),-1,p)%p
                pivots[i]=x
                Q.append(x.reshape(n,n))
                return
            x=(x-x[i]*b)%p
    add(U)
    add(D)
    while Q:
        X=Q.popleft()
        for Y in (U,D):
            add(br(X,Y))
        if stop and len(pivots)>=stop:
            return len(pivots)
    return len(pivots)

def lie_dim_exact(A,stop=None):
    n=len(A)
    U=sp.Matrix(A.tolist())
    D=U.T
    pivots={}
    Q=deque()
    def add(X):
        x=list(X)
        for i,b in sorted(pivots.items()):
            if x[i]:
                k=x[i]
                x=[a-k*c for a,c in zip(x,b)]
        j=next((i for i,v in enumerate(x) if v),None)
        if j is None:
            return
        x=[v/x[j] for v in x]
        pivots[j]=x
        Q.append(sp.Matrix(n,n,x))
    add(U)
    add(D)
    while Q:
        X=Q.popleft()
        for Y in (U,D):
            add(X*Y-Y*X)
        if stop and len(pivots)>=stop:
            return len(pivots)
    return len(pivots)

def matrix(z,n=7):
    return np.array([[(z>>(j*n+i))&1 for j in range(n)] for i in range(n)],dtype=np.int64)

def seven(path):
    counts=Counter()
    rational=Counter()
    codes=[int(x) for x in open(path)]
    assert len(codes)==len(set(codes))==2045
    for z in codes:
        A=matrix(z)
        hasse(A)
        d=lie_dim(A,stop=15)
        counts[min(15,d)]+=1
        if d<15:
            e=lie_dim_exact(A,stop=15)
            assert e==d
            rational[e]+=1
            assert e!=14
    expected={0:1,3:38,6:116,8:27,9:64,10:10,11:36,13:8,15:1745}
    assert dict(counts)==expected
    assert dict(rational)=={k:v for k,v in expected.items() if k<15}
    print('Seven-vertex exhaustive ranks (15 means >=15):',dict(sorted(counts.items())))
    print('Exact rational low ranks:',dict(sorted(rational.items())))

def cartan(arms):
    n=1+sum(arms)
    C=2*np.eye(n,dtype=np.int64)
    j=1
    for a in arms:
        p=0
        for _ in range(a):
            C[p,j]=C[j,p]=-1
            p=j
            j+=1
    return C

def minuscule(C,i):
    n=len(C)
    v=tuple(int(j==i) for j in range(n))
    weights={v}
    Q=deque([v])
    while Q:
        a=np.array(Q.popleft())
        for j in range(n):
            b=tuple(a-a[j]*C[:,j])
            if b not in weights:
                weights.add(b)
                Q.append(b)
        assert len(weights)<=1000
    W=sorted(weights)
    idx={v:i for i,v in enumerate(W)}
    E=[]
    for i in range(n):
        A=np.zeros((len(W),len(W)),dtype=np.int64)
        for k,w in enumerate(W):
            assert abs(w[i])<=1
            if w[i]==-1:
                A[idx[tuple(np.array(w)+C[:,i])],k]=1
        E.append(A)
    return W,E

def chevs(E,C):
    H=[br(A,A.T) for A in E]
    for i in range(len(E)):
        for j in range(len(E)):
            assert not np.any(br(H[i],H[j]))
            assert np.array_equal(br(H[i],E[j]),C[i,j]*E[j])
            assert np.array_equal(br(E[i],E[j].T),H[i] if i==j else np.zeros_like(H[i]))
            if i!=j:
                X=E[j]
                for _ in range(1-C[i,j]):
                    X=br(E[i],X)
                assert not np.any(X)
    return H

def graph(n,edges):
    A=np.zeros((n,n),dtype=np.int64)
    for u,v in edges:
        assert A[v,u]==0
        A[v,u]=1
    return A

def hasse(A):
    assert np.all((A==0)|(A==1))
    n=len(A)
    B=A>0
    R=B.copy()
    for i in range(n):
        R|=R[:,i,None]&R[i,None,:]
    assert not R.diagonal().any()
    assert not np.any(B & ((R.astype(int)@B.astype(int))>0))

def exceptional():
    C=cartan([2,2,1])
    W,E=minuscule(C,2)
    assert len(W)==27
    chevs(E,C)
    F=[E[2]+E[4],E[1]+E[3],E[0],E[5]]
    Cf=np.array([[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]])
    chevs(F,Cf)
    A=sum(E)
    hasse(A)
    assert lie_dim(A,stop=52)>=52
    print('F4 27 vertices, folded relations and 52 lower rank')
    B=br(E[2],br(E[1],E[0]))
    S=[E[5],E[4],E[3],E[2],E[1],B]
    mask=2435149
    signs=np.array([(-1)**((mask>>i)&1) for i in range(27)])
    A=sum((-1)**((mask>>(27+i))&1)*signs[:,None]*X*signs[None,:] for i,X in enumerate(S))
    expected=[(11,0),(12,1),(15,1),(3,2),(16,2),(6,3),(18,3),(5,4),(7,4),(8,5),(20,5),(21,6),(8,7),(9,7),(10,8),(23,8),(10,9),(24,10),(13,11),(14,12),(25,12),(26,14),(25,15),(0,16),(18,16),(1,17),(19,17),(21,18),(22,19),(3,20),(23,20),(6,23),(24,23),(9,25),(26,25),(10,26)]
    assert np.array_equal(A,graph(27,expected))
    hasse(A)
    assert lie_dim(A,stop=78)>=78
    print('E6 27 vertices, 78 lower rank')
    C=cartan([3,2,1])
    W,E=minuscule(C,3)
    assert len(W)==56
    chevs(E,C)
    hasse(sum(E))
    print('E7 56 vertices, exact Serre; analytic isolation by arm lengths')
    Ea=graph(8,[(0,1),(2,3),(2,4),(3,5),(4,5),(6,7)])
    Eb=graph(8,[(1,2),(5,6)])
    chevs([Ea,Eb],np.array([[2,-3],[-1,2]]))
    hasse(Ea+Eb)
    assert lie_dim(Ea+Eb)==14
    print('G2 8 vertices, exact Serre and dimension 14')

def roots(C):
    n=len(C)
    S={tuple(int(j==i) for j in range(n)) for i in range(n)}
    Q=deque(S)
    while Q:
        a=np.array(Q.popleft())
        w=C@a
        for i in range(n):
            b=a.copy()
            b[i]-=w[i]
            b=tuple(b)
            if b not in S:
                S.add(b)
                Q.append(b)
        assert len(S)<=240
    return sorted(S)

def e8():
    C=cartan([4,2,1])
    R=roots(C)
    n=len(C)
    r=len(R)
    assert r==240
    lookup={a:i for i,a in enumerate(R)}
    unit=[tuple(int(i==j) for i in range(n)) for j in range(n)]
    def eps(a,b):
        return (-1)**(sum(a[i]*(b[i]+sum(int(C[i,j])*b[j] for j in range(i))) for i in range(n))%2)
    E,F,H=[],[],[]
    G=sp.diag(*([1]*r),sp.Matrix(C.tolist()))
    # Verify the formulas in the root + simple-coroot basis.
    # Euclidean Gram on root space is identity, on h is C.
    for i,a in enumerate(unit):
        m=tuple(-x for x in a)
        X=lil_matrix((r+n,r+n),dtype=np.int64)
        Y=X.copy()
        Z=X.copy()
        for j,b in enumerate(R):
            Z[j,j]=int(C[i]@np.array(b))
            c=tuple(x+y for x,y in zip(a,b))
            d=tuple(x+y for x,y in zip(m,b))
            if b==m:
                X[r+i,j]=-1
            elif c in lookup:
                X[lookup[c],j]=eps(a,b)
            if b==a:
                Y[r+i,j]=-1
            elif d in lookup:
                Y[lookup[d],j]=-eps(m,b)
        for j in range(n):
            X[lookup[a],r+j]=-C[i,j]
            Y[lookup[m],r+j]=-C[i,j]
        E.append(X.tocsr())
        F.append(Y.tocsr())
        H.append(Z.tocsr())
    # Check adjoints with integer Gram (do not rely on float Cholesky).
    GG=np.eye(r+n,dtype=np.int64)
    GG[r:,r:]=C
    for i in range(n):
        assert np.array_equal(E[i].toarray().T@GG,GG@F[i].toarray())
        for j in range(n):
            assert (br(E[i],F[j])-(H[i] if i==j else 0)).nnz==0
            assert br(H[i],H[j]).nnz==0
            assert (br(H[i],E[j])-C[i,j]*E[j]).nnz==0
            assert (br(H[i],F[j])+C[i,j]*F[j]).nnz==0
            if i!=j:
                for mats in (E,F):
                    z=mats[j]
                    for _ in range(1-C[i,j]):
                        z=br(mats[i],z)
                    assert z.nnz==0
    mask=36330007770707533922038131104067746549920721067367324840797083399393674
    s=lambda a:(-1)**((mask>>lookup[a])&1)
    t=lambda i:(-1)**((mask>>(r+i))&1)
    for i,a in enumerate(unit):
        for b in R:
            d=tuple(x+y for x,y in zip(a,b))
            if d in lookup:
                assert s(b)*s(d)*t(i)*eps(a,b)==1
        assert s(a)==s(tuple(-x for x in a))
        for j,b in enumerate(unit):
            assert t(i)*s(a)*t(j)*s(b)*C[i,j]>=0
    c=np.array([6,5,4,3,2,4,2,3])
    assert np.array_equal(C@c,np.array([0,0,0,0,1,0,0,0]))
    rows=[]
    for i in range(n):
        for j in range(i):
            if C[i,j]<0:
                v=np.zeros(n,dtype=np.int64)
                v[i]=v[j]=1
                rows.extend([v]*(int(c[i]*c[j])))
        v=np.zeros(n,dtype=np.int64)
        v[i]=1
        rows.extend([v]*int(c[i]*(C@c)[i]))
    W=np.array(rows)
    assert W.shape==(120,8)
    signed=np.array([-t(i)*s(a)*c[i] for i,a in enumerate(unit)])
    assert np.array_equal(W.T@W,signed[:,None]*C*signed[None,:])
    assert np.array_equal(C@(c*c),[22,-2,-2,-2,-1,-8,-8,-18])
    print('E8 240 roots; exact Serre, adjoints, sign and 120-coordinate Gram certificates; weighted 360 vertices')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--seven')
    a=p.parse_args()
    exceptional()
    e8()
    if a.seven:
        seven(a.seven)
