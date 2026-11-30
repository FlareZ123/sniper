#!/usr/bin/env python3
"""Construct rank-one-coordinate dependencies for the fractional lower bound.
Prime fields only in this executable; the proof holds over all fields.
"""
from random import Random

def rref(A,p,n=None):
    A=[list(map(lambda x:x%p,r)) for r in A]
    if n is None: n=len(A[0]) if A else 0
    m=len(A); piv=[]; j=0
    for i in range(n):
        u=next((u for u in range(j,m) if A[u][i]),None)
        if u is None: continue
        A[u],A[j]=A[j],A[u]; a=pow(A[j][i],-1,p)
        A[j]=[(x*a)%p for x in A[j]]
        for u in range(m):
            if u!=j and A[u][i]:
                b=A[u][i]; A[u]=[(x-b*y)%p for x,y in zip(A[u],A[j])]
        piv.append(i); j+=1
        if j==m: break
    return A[:j],piv

def kernel(A,p,n=None):
    if n is None: n=len(A[0]) if A else 0
    B,P=rref(A,p,n)
    Q=[i for i in range(n) if i not in P]
    result=[]
    for i in Q:
        x=[0]*n; x[i]=1
        for row,j in zip(B,P): x[j]=(-row[i])%p
        result.append(x)
    return result

def cyclic_basis(t,N,p):
    assert 1<=t<=N
    q,r=divmod(N,t)
    eye=[[int(i==j) for j in range(t)] for i in range(t)]
    if r==0: return [row*q for row in eye]
    B=cyclic_basis(r,t+r,p)
    A=kernel(B,p)
    A,P=rref(A,p)
    assert P==list(range(t))
    return [eye[i]*(q-1)+A[i] for i in range(t)]

def find_dependencies(H,k,N,t,p):
    """H: n x (k*N) matrix, rank-one block projections of t kernel rows."""
    n=len(H)
    assert 1<=t<=N and t*n<k*N
    if t==1:
        return kernel(H,p,k*N)[:1]
    W=cyclic_basis(t,N,p)
    M=[[H[a][b]*W[j][b//k]%p for b in range(k*N)]
       for j in range(t) for a in range(n)]
    z=kernel(M,p,k*N)[0]
    X=[[z[b]*W[j][b//k]%p for b in range(k*N)] for j in range(t)]
    X,P=rref(X,p); r=len(P)
    if r==t: return X
    J=[i for i in range(N) if not any(z[k*i:k*(i+1)])]
    assert k*len(J)>(t-r)*n
    indices=[k*i+j for i in J for j in range(k)]
    Y=find_dependencies([[row[i] for i in indices] for row in H],k,len(J),t-r,p)
    for row in Y:
        full=[0]*(k*N)
        for i,v in zip(indices,row): full[i]=v
        X.append(full)
    return X

def test():
    rng=Random(17042); window_count=0; dependency_count=0
    for p in (2,3,5,7):
        for t in range(1,13):
            for N in range(t,29):
                A=cyclic_basis(t,N,p)
                for i in range(N):
                    M=[[row[(i+j)%N] for j in range(t)] for row in A]
                    assert len(rref(M,p)[1])==t
                    window_count+=1
        for _ in range(150):
            k=rng.randrange(1,7); N=rng.randrange(2,10); t=rng.randrange(1,N)
            n=rng.randrange(1,(k*N-1)//t+1)
            H=[[rng.randrange(p) for _ in range(k*N)] for _ in range(n)]
            X=find_dependencies(H,k,N,t,p)
            assert len(X)==t and len(rref(X,p)[1])==t
            assert all(sum(a*b for a,b in zip(row,x))%p==0 for x in X for row in H)
            for i in range(N):
                assert len(rref([x[k*i:k*(i+1)] for x in X],p)[1])<=1
            dependency_count+=1
    print(f'PASS: {window_count} exact cyclic windows; {dependency_count} exact dependency constructions')

if __name__=='__main__': test()
