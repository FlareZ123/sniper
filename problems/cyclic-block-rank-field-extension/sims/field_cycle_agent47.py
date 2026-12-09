"""Exact all-field cyclic-block rank construction diagnostics.
Uses finite prime fields F_p, p=2,3,5,7. No third-party packages.
Proof does not depend on these tests.
"""
from itertools import product
import random


def eye(n):return [[int(i==j) for j in range(n)] for i in range(n)]
def mm(A,B,p):return [[sum(x*y for x,y in zip(a,b))%p for b in zip(*B)] for a in A]
def tr(A):return [list(b) for b in zip(*A)]
def rref(A,p):
    B=[list(row) for row in A]; piv=[];m=len(B);n=len(B[0]) if m else 0
    for j in range(n):
        i=len(piv);k=next((k for k in range(i,m) if B[k][j]%p),None)
        if k is None:continue
        B[k],B[i]=B[i],B[k];a=pow(B[i][j]%p,-1,p);B[i]=[x*a%p for x in B[i]]
        for k in range(m):
            if k!=i:
                c=B[k][j];B[k]=[(x-c*y)%p for x,y in zip(B[k],B[i])]
        piv.append(j)
        if len(piv)==m:break
    return B,piv


def rank(A,p):return len(rref(A,p)[1])
def inv(A,p):
    n=len(A);B,piv=rref([a+b for a,b in zip(A,eye(n))],p)
    assert piv==list(range(n));return [row[n:] for row in B]


def null(A,p):
    B,piv=rref(A,p);n=len(A[0]);out=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,k in enumerate(piv):v[k]=-B[i][j]%p
        out.append(v)
    return out


def extend(cols,n,p):
    cols=[list(c) for c in cols]
    for e in eye(n):
        if rank(cols+[e],p)>len(cols):cols.append(e)
    assert len(cols)==n
    return tr(cols)


def leading_basis(A,p):
    """Return basis P in which every leading principal minor of P^-1 A P is nonzero."""
    n=len(A)
    if n==0:return []
    if n==1:return [[1]]
    # Use v=e_1 and find a linear functional f with f(v)=1 and f(Av)!=0.
    v=eye(n)[0];f=v[:]
    if A[0][0]%p==0:
        j=next(j for j in range(1,n) if A[j][0]%p);f[j]=1
    # Basis first v then ker(f): column j>=1 is e_j-f_j e_1.
    P=eye(n);P[0]=[1]+[-x%p for x in f[1:]]
    B=mm(mm(inv(P,p),A,p),P,p);assert B[0][0]
    a=pow(B[0][0],-1,p)
    C=[[(B[i][j]-B[i][0]*a*B[0][j])%p for j in range(1,n)] for i in range(1,n)]
    Q=leading_basis(C,p)
    R=[[1]+[0]*(n-1)]+[[0]+row for row in Q]
    return mm(P,R,p)


def normalized(M,k,p):
    """Completion factors for identity blocks and final block M."""
    t=len(M);I=eye(t);N=inv(M,p)
    K=null([[(N[i][j]-I[i][j])%p for j in range(t)] for i in range(t)],p)
    d=len(K);q=t-d
    if not q:return [I]*k,[I]*k,t
    P=extend(K,t,p);B=mm(mm(inv(P,p),N,p),P,p)
    Q=leading_basis([row[d:] for row in B[d:]],p)
    R=eye(t)
    for i in range(q):R[d+i][d:]=Q[i]
    P=mm(P,R,p);Pi=inv(P,p)
    N=mm(mm(Pi,N,p),P,p);M=inv(N,p)
    assert all(N[i][j]==I[i][j] for i in range(t) for j in range(d))
    s=(q+k-2)//(k-1);r=t+s
    V=[I+[[0]*t for _ in range(s)]];U=[];j0=d
    for i in range(k-1):
        J=list(range(j0,min(q+d,j0+s)));j0+=len(J);X=V[-1][:t];Z=V[-1][t:]
        Xi=inv(X,p);Xnew=[row[:] for row in X]
        for j in J:
            for h in range(t):Xnew[h][j]=N[h][j]
        inv(Xnew,p)
        # Modify only columns J, forcing independent lower residuals.
        DX=[[(Xnew[h][j]-X[h][j])%p for j in J] for h in range(t)]
        B=mm(mm(Z,Xi,p),DX,p) if J else [[] for _ in range(s)]
        Znew=[row[:] for row in Z]
        for a,j in enumerate(J):
            for h in range(s):Znew[h][j]=(Z[h][j]+B[h][a]+int(a==h))%p
        Vnew=Xnew+Znew
        D=[[(Vnew[h][j]-V[-1][h][j])%p for j in J] for h in range(r)]
        basis=extend(tr(V[-1])+tr(D),r,p)
        U.append(inv(basis,p)[:t]);V.append(Vnew)
    assert V[-1][:t]==N
    U.append([row+[0]*s for row in M]);V=[mm(v,Pi,p) for v in V];U=[mm(P,u,p) for u in U]
    assert all(mm(U[i],V[i],p)==I for i in range(k))
    assert all(mm(U[i],V[i+1],p)==I for i in range(k-1))
    assert mm(U[-1],V[0],p)==mm(mm(P,M,p),Pi,p)
    return U,V,r


def test(M,k,p):
    t=len(M);d=t-rank([[(M[i][j]-int(i==j))%p for j in range(t)] for i in range(t)],p)
    U,V,r=normalized(M,k,p)
    assert r==t+(t-d+k-2)//(k-1)
    assert mm(U[-1],V[0],p)==M
    C=[row for u in U for row in u];D=[sum([v[i] for v in V],[]) for i in range(r)]
    assert rank(mm(C,D,p),p)==r


def main():
    for p,t in [(2,1),(2,2),(2,3),(2,4),(3,2)]:
        count=0
        for a in product(range(p),repeat=t*t):
            M=[list(a[i*t:(i+1)*t]) for i in range(t)]
            if rank(M,p)!=t:continue
            for k in (3,4,5):test(M,k,p)
            count+=1
        print('exhaustive GL',t,p,count,'three cycle lengths',flush=True)
    rng=random.Random(479350);count=0
    for p in (2,3,5,7):
        for t in range(2,13):
            for _ in range(8):
                while True:
                    M=[[rng.randrange(p) for _ in range(t)] for _ in range(t)]
                    if rank(M,p)==t:break
                test(M,rng.randrange(3,9),p);count+=1
    print('random exact finite-field tests',count,flush=True)


if __name__=='__main__':main()
