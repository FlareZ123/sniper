"""Independent exact matrix checks for MO 502047, A102.
Uses dense integral matrices for the small cases and exact sparse matrices for E8.
Modular calculations are dimension lower bounds only.
"""
import numpy as np
from collections import deque
from scipy.sparse import lil_matrix
from math import isqrt


def cartan(arms):
    n=1+sum(arms); C=2*np.eye(n,dtype=np.int64); j=1
    for a in arms:
        i=0
        for k in range(a):
            C[i,j]=C[j,i]=-1; i=j; j+=1
    return C


def br(A,B): return A@B-B@A


def orbit(C,start,root_coords=False):
    S={tuple(x) for x in start}; Q=deque(S)
    while Q:
        a=np.array(Q.popleft())
        for i in range(len(C)):
            if root_coords:
                b=a.copy(); b[i]-=(C@a)[i]
            else: b=a-a[i]*C[:,i]
            b=tuple(b)
            if b not in S: S.add(b); Q.append(b)
    return sorted(S)


def minuscule(C,j):
    W=orbit(C,[np.eye(len(C),dtype=np.int64)[j]])
    index={w:i for i,w in enumerate(W)}; E=[]
    for i in range(len(C)):
        A=np.zeros((len(W),len(W)),dtype=np.int64)
        for k,w in enumerate(W):
            assert abs(w[i])<=1
            if w[i]==-1:A[index[tuple(w+C[:,i])],k]=1
        E.append(A)
    return W,E


def serre(E,C):
    H=[br(A,A.T) for A in E]
    for i in range(len(C)):
        for j in range(len(C)):
            assert not np.any(br(H[i],H[j]))
            assert np.array_equal(br(H[i],E[j]),int(C[i,j])*E[j])
            assert np.array_equal(br(E[i],E[j].T),H[i] if i==j else np.zeros_like(H[i]))
            if i!=j:
                X=E[j]
                for _ in range(1-int(C[i,j])): X=br(E[i],X)
                assert not np.any(X)
    return H


def dim_lower(A,goal,p=65521):
    assert all(p%d for d in range(2,isqrt(p)+1))
    n=len(A); assert n*(p-1)**2<2**63
    rows={}; todo=[]; U=A%p; D=U.T
    def add(X):
        x=X.flatten()%p
        # All rows represent linear combinations of Lie words over F_p.
        for j,b in sorted(rows.items()): x=(x-x[j]*b)%p
        nz=np.flatnonzero(x)
        if len(nz):
            j=int(nz[0]); x=x*pow(int(x[j]),-1,p)%p
            rows[j]=x; todo.append(x.reshape(n,n))
    add(U);add(D)
    for X in todo:
        add(br(X,U));add(br(X,D))
        if len(rows)>=goal:return len(rows)
    return len(rows)


def small():
    A=np.zeros((8,8),dtype=np.int64);B=A.copy()
    for u,v in [(0,1),(2,3),(2,4),(3,5),(4,5),(6,7)]:A[v,u]=1
    for u,v in [(1,2),(5,6)]:B[v,u]=1
    serre([A,B],np.array([[2,-3],[-1,2]])); assert dim_lower(A+B,14)==14
    print('G2 exact Chevalley-Serre and modular dimension >=14')
    C=cartan([2,2,1]);W,E=minuscule(C,2);assert len(W)==27;serre(E,C)
    F=[E[2]+E[4],E[1]+E[3],E[0],E[5]]
    serre(F,np.array([[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]]))
    assert dim_lower(sum(F),52)>=52
    B=br(E[2],br(E[1],E[0]));S=[E[5],E[4],E[3],E[2],E[1],B]
    mask=2435149;sg=np.array([1-2*((mask>>i)&1) for i in range(27)])
    U=sum((1-2*((mask>>(27+i))&1))*sg[:,None]*X*sg[None,:] for i,X in enumerate(S))
    assert np.all((U==0)|(U==1)) and dim_lower(U,78)>=78
    C=cartan([3,2,1]);W,E=minuscule(C,3);assert len(W)==56;serre(E,C)
    print('F4 and E6 exact relations/positive signs and rank bounds; E7 exact relations')


def e8():
    C=cartan([4,2,1]);I=np.eye(8,dtype=np.int64);R=orbit(C,I,True);assert len(R)==240
    index={x:i for i,x in enumerate(R)};R=np.array(R,dtype=np.int64);n=248
    Q=np.tril(C,-1)+I
    def eps(a,b):return 1-2*(int(a@Q@b)%2)
    E=[];F=[];H=[];G=np.eye(n,dtype=np.int64);G[240:,240:]=C
    for i,a in enumerate(I):
        X=lil_matrix((n,n),dtype=np.int64);Y=X.copy();Z=X.copy()
        for j,b in enumerate(R):
            Z[j,j]=int(a@C@b)
            if np.array_equal(b,-a):X[240+i,j]=-1
            elif tuple(a+b) in index:X[index[tuple(a+b)],j]=eps(a,b)
            if np.array_equal(b,a):Y[240+i,j]=-1
            elif tuple(b-a) in index:Y[index[tuple(b-a)],j]=-eps(-a,b)
        for j in range(8):
            X[index[tuple(a)],240+j]=-C[i,j]
            Y[index[tuple(-a)],240+j]=-C[i,j]
        E.append(X.tocsr());F.append(Y.tocsr());H.append(Z.tocsr())
    def zero(X):return not np.any(X.data)
    for i in range(8):
        assert np.array_equal(E[i].toarray().T@G,G@F[i].toarray())
        for j in range(8):
            assert zero(br(H[i],H[j]))
            assert zero(br(H[i],E[j])-int(C[i,j])*E[j])
            assert zero(br(H[i],F[j])+int(C[i,j])*F[j])
            assert zero(br(E[i],F[j])-(H[i] if i==j else 0))
            if i!=j:
                for S in (E,F):
                    X=S[j]
                    for _ in range(1-int(C[i,j])):X=br(S[i],X)
                    assert zero(X)
    # Check A51's frozen bitmask independently against all exact nonzero entries.
    mask=36330007770707533922038131104067746549920721067367324840797083399393674
    s=np.array([1-2*((mask>>i)&1) for i in range(240)])
    t=np.array([1-2*((mask>>(240+i))&1) for i in range(8)])
    p=np.array([index[tuple(a)] for a in I]);m=np.array([index[tuple(-a)] for a in I]);assert np.array_equal(s[p],s[m])
    for i,X in enumerate(E):
        Y=X[:240,:240].tocoo()
        assert np.all(Y.data*t[i]*s[Y.row]*s[Y.col]==1)
    c=np.array([6,5,4,3,2,4,2,3]);d=-c*t*s[p]
    assert np.array_equal(C@c,[0,0,0,0,1,0,0,0])
    W=[]
    for i in range(8):
        for j in range(i):
            if C[i,j]==-1:W.extend([I[i]+I[j]]*int(c[i]*c[j]))
        W.extend([I[i]]*int(c[i]*(C@c)[i]))
    W=np.array(W);assert W.shape==(120,8);assert np.array_equal(W.T@W,d[:,None]*C*d[None,:])
    assert np.array_equal(C@(c*c),[22,-2,-2,-2,-1,-8,-8,-18])
    print('E8 exact Serre, adjoint, frozen signs, Gram, and color-isolation eigenvalues')

if __name__=='__main__':small();e8()
