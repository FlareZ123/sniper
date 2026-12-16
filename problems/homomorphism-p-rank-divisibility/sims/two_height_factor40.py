#!/usr/bin/env python3
"""Construct the reduced two-height alternating pullback (all primes).
Tests the kernel selection and lift argument of filtered-symplectic-agent40.md.
"""
from random import Random
from itertools import product


def shape(A): return len(A),len(A[0]) if A else 0

def trans(A): return list(map(list,zip(*A)))

def matmul(A,B,p):
    return [[sum(x*y for x,y in zip(row,col))%p for col in zip(*B)] for row in A]

def add(A,B,p,sign=1):return [[(x+sign*y)%p for x,y in zip(a,b)]for a,b in zip(A,B)]

def rref(A,p,n=None):
    M=[list(x) for x in A]; n=n if n is not None else (len(M[0]) if M else 0); piv=[]; i=0
    for j in range(n):
        k=next((k for k in range(i,len(M)) if M[k][j]%p),None)
        if k is None:continue
        M[i],M[k]=M[k],M[i];a=pow(M[i][j]%p,-1,p);M[i]=[x*a%p for x in M[i]]
        for k in range(len(M)):
            if k!=i:
                a=M[k][j]%p;M[k]=[(x-a*y)%p for x,y in zip(M[k],M[i])]
        piv.append(j);i+=1
        if i==len(M):break
    return M,piv

def rank(A,p):return len(rref(A,p)[1])

def null(A,n,p):
    M,piv=rref(A,p,n);out=[]
    for j in range(n):
        if j in piv:continue
        v=[0]*n;v[j]=1
        for i,k in enumerate(piv):v[k]=-M[i][j]%p
        out.append(v)
    return out

def solve(A,b,n,p):
    M,piv=rref([a+[x] for a,x in zip(A,b)],p,n+1)
    assert n not in piv,(A,b,p)
    x=[0]*n
    for i,k in enumerate(piv):x[k]=M[i][-1]
    return x

def complete(B,n,p):
    B=[list(x) for x in B];r=len(B)
    assert rank(B,p)==r
    for i in range(n):
        e=[int(j==i) for j in range(n)]
        if rank(B+[e],p)>len(B):B.append(e)
    assert len(B)==n
    return B

def pairing(x,A,y,p):return sum(a*b*c for i,a in enumerate(x) for b,c in zip(A[i],y))%p

def isotropic(R,C,k,p):
    # Greedy for a field alternating form: at each step restrict to orthogonal
    # complement of already chosen vectors, always at least dim(R)-r.
    D=[]
    for _ in range(k):
        eq=[[pairing(x,C,y,p) for y in R] for x in D]
        cand=null(eq,len(R),p)
        v=next(v for a in cand for v in [[sum(t*x[j] for t,x in zip(a,R))%p for j in range(len(C))]] if rank(D+[v],p)>len(D))
        D.append(v)
    assert all(pairing(x,C,y,p)==0 for x,y in product(D,repeat=2))
    return D

def J(n):return [[int(i<n and j==i+n)-int(i>=n and j==i-n) for j in range(2*n)] for i in range(2*n)]

def factor(B,C,p):
    r=len(B)//2;s=len(C)//2;n=len(C);d=len(B);t=n-s;assert d==2*r
    rho=rank(B,p);R=null(B,n,p);sigma=max(0,t-rho,t-r)
    S=isotropic(R,C,sigma,p);extra=complete(R,n,p)[len(R):]
    KW=S+extra[:t-sigma]
    BX=matmul(B,trans(KW),p)
    KX=null(trans(BX),d,p)[:r]
    assert len(KX)==r and len(KW)==t
    Xrows=null(KX,d,p);Wrows=null(KW,n,p)
    X=Xrows+[[0]*d for _ in range(r)];W0=Wrows+[[0]*n for _ in range(s)]
    Jx,Jw=J(r),J(s)
    # Solve both Y conditions on K_W: X^T J Y=B there, and Y^T J Y=C there.
    # First fix dual component Q on K_W. Then solve the alternating wedge
    # equations, linear in the primal component P.
    KB=trans(KW)
    D=matmul(B,KB,p);Q=trans([solve(trans(Xrows),v,r,p) for v in trans(D)])
    # X is [Xrows;0], X^T J Y=Xrows^T Q.
    E=[];f=[]
    for i in range(t):
        for j in range(i+1,t):
            eq=[0]*(r*t)
            for k in range(r):eq[k*t+i]=Q[k][j];eq[k*t+j]=-Q[k][i]
            E.append(eq);f.append(pairing(KW[i],C,KW[j],p))
    Pflat=solve(E,f,r*t,p);P=[Pflat[i*t:(i+1)*t] for i in range(r)]
    YKW=P+Q
    # Extend Y by zero on a complement of K_W, represented as rows in basis.
    Basis=complete(KW,n,p);Y=[solve(Basis,row+[0]*s,n,p) for row in YKW]
    rem=add(B,matmul(matmul(trans(X),Jx,p),Y,p),p,-1)
    # Z^T J W0 = -Zbottom^T Wrows; Ztop=0.
    Zbottom=trans([solve(trans(Wrows),[-x%p for x in row],s,p) for row in rem]);Z=[[0]*d for _ in range(s)]+Zbottom
    D=add(C,matmul(matmul(trans(Y),Jx,p),Y,p),p,-1)
    assert all(pairing(x,D,y,p)==0 for x,y in product(KW,repeat=2))
    # W1 has only bottom rows T, so W0^T J W1+W1^T J W0=Wrows^T T-T^T Wrows.
    E=[];f=[]
    for i in range(n):
        for j in range(i+1,n):
            eq=[0]*(s*n)
            for k in range(s):eq[k*n+j]=Wrows[k][i];eq[k*n+i]=-Wrows[k][j]
            E.append(eq);f.append(D[i][j])
    T=solve(E,f,s*n,p);W1=[[0]*n for _ in range(s)]+[T[i*n:(i+1)*n] for i in range(s)]
    W=add(W0,[[p*x for x in row] for row in W1],p*p)
    assert matmul(matmul(trans(X),Jx,p),X,p)==[[0]*d for _ in range(d)]
    assert add(matmul(matmul(trans(X),Jx,p),Y,p),matmul(matmul(trans(Z),Jw,p),W0,p),p)==B
    CY=matmul(matmul(trans(Y),Jx,p),Y,p)
    assert add(matmul(matmul(trans(W),Jw,p*p),W,p*p),[[p*x for x in row] for row in CY],p*p)==[[p*x for x in row]for row in C]
    return rho,sigma

if __name__=='__main__':
    rng=Random(4042);tests=0;types=set()
    for p in (2,3,5,7):
        for r in range(1,6):
            for n in range(2,12):
                s=n//2
                for rr in range(0,min(2*r,n)+1):
                    for _ in range(3):
                        # exercise low-rank and full-rank cross forms
                        B=matmul([[rng.randrange(p) for _ in range(rr)] for _ in range(2*r)],[[rng.randrange(p) for _ in range(n)] for _ in range(rr)],p) if rr else [[0]*n for _ in range(2*r)]
                        C=[[0]*n for _ in range(n)]
                        for i in range(n):
                            for j in range(i+1,n):C[i][j]=rng.randrange(p);C[j][i]=-C[i][j]%p
                        rho,sigma=factor(B,C,p);tests+=1;types.add((p,r,n,rho,sigma))
    print('two-height reduced factors',tests,'rank/intersection cases',len(types))
