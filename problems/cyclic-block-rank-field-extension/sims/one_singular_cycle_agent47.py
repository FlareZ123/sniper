"""Exact finite-prime-field diagnostics of the one-arbitrary-block theorem.
Imports elementary linear algebra from the earlier all-field certificate.
"""
from field_cycle_agent47 import eye, mm, tr, rank, inv, null, extend, leading_basis
from itertools import product
import random


def complement(W,S,n,p):
    """A simultaneous complement of two equidimensional subspaces."""
    assert len(W)==len(S)
    E=eye(n);T=[]
    for _ in range(n-len(W)):
        m=len(W)+len(T)
        wa=[e for e in E if rank(W+T+[e],p)>m]
        sa=[e for e in E if rank(S+T+[e],p)>m]
        both=[e for e in wa if e in sa]
        e=both[0] if both else [(a+b)%p for a,b in zip(wa[0],sa[0])]
        assert rank(W+T+[e],p)==rank(S+T+[e],p)==m+1
        T.append(e)
    return T


def trailing_basis(A,p):
    n=len(A)
    J=[row[::-1] for row in eye(n)]
    return mm(mm(J,leading_basis(mm(mm(J,A,p),J,p),p),p),J,p)


def adapted_basis(M,p):
    t=len(M);I=eye(t)
    K=null([[(M[i][j]-I[i][j])%p for j in range(t)] for i in range(t)],p)
    d=len(K);q=t-d;h=t-rank(M,p)
    P=extend(K,t,p)
    if q==0:return P,d,h
    B=mm(mm(inv(P,p),M,p),P,p);A=[row[d:] for row in B[d:]]
    N=null(A,p);assert len(N)==h
    W=tr(extend(N,q,p))[h:];S=tr(mm(A,tr(W),p)) if W else []
    T=complement(W,S,q,p);R=tr(T+W)
    if W:
        C=mm(mm(inv(R,p),A,p),R,p);F=[row[h:] for row in C[h:]]
        Q=trailing_basis(F,p)
        G=eye(q)
        for i in range(q-h):G[h+i][h:]=Q[i]
        R=mm(R,G,p)
    E=eye(t)
    for i in range(q):E[d+i][d:]=R[i]
    return mm(P,E,p),d,h


def normalized(M,k,p):
    t=len(M);I=eye(t);P,d,h=adapted_basis(M,p);Pi=inv(P,p)
    q=t-d;s=max(h,(q+k-2)//(k-1));r=t+s
    if not q:return [I]*k,[I]*k,t
    C=mm(mm(Pi,M,p),P,p)
    groups=[list(range(min(t,d+i*s),min(t,d+(i+1)*s))) for i in range(k-1)]
    assert sum(map(len,groups))==q and len(groups[0])>=h
    V=[None]*k;U=[None]*k;V[-1]=I+[[0]*t for _ in range(s)];U[-1]=[row+[0]*s for row in I]
    for i in range(k-2,-1,-1):
        X=V[i+1][:t];Z=V[i+1][t:];J=groups[i]
        Xi=inv(X,p);Xnew=[row[:] for row in X]
        for j in J:
            for a in range(t):Xnew[a][j]=C[a][j]
        if i:inv(Xnew,p)
        DX=[[(Xnew[a][j]-X[a][j])%p for j in J] for a in range(t)]
        B=mm(mm(Z,Xi,p),DX,p) if J else [[] for _ in range(s)]
        Znew=[row[:] for row in Z]
        for a,j in enumerate(J):
            for b in range(s):Znew[b][j]=(Z[b][j]+B[b][a]+int(a==b))%p
        V[i]=Xnew+Znew
        D=[[(V[i][a][j]-V[i+1][a][j])%p for j in J] for a in range(r)]
        L=tr(V[i+1])+tr(D);assert rank(L,p)==len(L)
        U[i]=inv(extend(L,r,p),p)[:t]
    assert V[0][:t]==C
    V=[mm(v,Pi,p) for v in V];U=[mm(P,u,p) for u in U]
    return U,V,r


def test(M,k,p):
    t=len(M);I=eye(t);q=rank([[(M[i][j]-I[i][j])%p for j in range(t)] for i in range(t)],p);h=t-rank(M,p)
    U,V,r=normalized(M,k,p)
    assert r==t+max(h,(q+k-2)//(k-1))
    assert all(mm(U[i],V[i],p)==I for i in range(k))
    assert all(mm(U[i],V[i+1],p)==I for i in range(k-1))
    assert mm(U[-1],V[0],p)==M
    C=[row for u in U for row in u];D=[sum([v[i] for v in V],[]) for i in range(r)]
    assert rank(mm(C,D,p),p)==r


def main():
    for p,t in [(2,1),(2,2),(2,3),(3,2)]:
        count=sing=0
        for a in product(range(p),repeat=t*t):
            M=[list(a[i*t:(i+1)*t]) for i in range(t)]
            sing+=rank(M,p)<t
            for k in (2,3,4,5):test(M,k,p);count+=1
        print(f'F_{p}, t={t}: {count} completions, {sing} singular matrices, all pass',flush=True)
    rng=random.Random(479351);count=0
    for p in (2,3,5,7):
        for t in range(2,13):
            for j in range(12):
                d=rng.randrange(t+1)
                if d:
                    A=[[rng.randrange(p) for _ in range(d)] for _ in range(t)]
                    B=[[rng.randrange(p) for _ in range(t)] for _ in range(d)]
                    M=mm(A,B,p)
                else:M=[[0]*t for _ in range(t)]
                test(M,rng.randrange(2,9),p);count+=1
    print(f'{count} additional random matrices, sizes 2..12, all pass',flush=True)

if __name__=='__main__':main()
