#!/usr/bin/env python3
"""Exact finite-field checks for mixed permanent/determinant Fourier bounds."""
from fractions import Fraction as Q
from itertools import product, permutations
from random import Random
from math import prod


def rank(M,p):
    M=[list(r) for r in M]; r=0
    if not M:return 0
    for j in range(len(M[0])):
        k=next((k for k in range(r,len(M)) if M[k][j]%p),None)
        if k is None:continue
        M[r],M[k]=M[k],M[r]; a=pow(M[r][j]%p,-1,p)
        M[r]=[a*x%p for x in M[r]]
        for k in range(r+1,len(M)):
            a=M[k][j]%p
            M[k]=[(x-a*y)%p for x,y in zip(M[k],M[r])]
        r+=1
        if r==len(M):break
    return r


def matvec(M,x,p):return tuple(sum(a*b for a,b in zip(row,x))%p for row in M)
def dot(x,y,p):return sum(a*b for a,b in zip(x,y))%p
def transpose(M):return list(zip(*M))


def random_forms(p,d,rng):
    B=[[0]*d for _ in range(d)]; A=[[0]*d for _ in range(d)]
    for i in range(d):
        B[i][i]=rng.randrange(p)
        for j in range(i):
            B[i][j]=B[j][i]=rng.randrange(p); A[i][j]=rng.randrange(p); A[j][i]=-A[i][j]%p
    return B,A


def circulant(B,A,p):
    d=len(B); C=[[(B[i][j]+A[i][j])%p for j in range(d)] for i in range(d)]
    D=transpose(C); Z=[[0]*d for _ in range(d)]; out=[]
    for row in ((Z,C,D),(D,Z,C),(C,D,Z)):
        out.extend([list(a)+list(b)+list(c) for a,b,c in zip(*row)])
    return out


def check_rank(rng):
    count=0
    for p in (3,5,7,11,13):
        for d in range(1,8):
            for _ in range(100):
                B,A=random_forms(p,d,rng); r=rank(B,p); s=rank(circulant(B,A,p),p)
                assert s>=2*r
                if p==3:assert s>=3*r
                count+=1
    # Sharp rank 2r in F7: b=1, a=4 has b^2+3a^2=0.
    B=[[0,1],[1,0]]; A=[[0,4],[-4,0]]
    assert rank(circulant(B,A,7),7)==2*rank(B,7)
    return count+1


def check_bilinear(rng):
    checks=0; triangle=0
    for p,blocks,w in [(3,2,1),(3,2,2),(3,3,1),(5,2,1),(7,2,1)]:
        d=blocks*w; X=list(product(range(p),repeat=d)); M=p**w
        for rho in [Q(0),Q(1,3),Q(2,3)]:
            den=rho.denominator*M
            wt0=rho.numerator*M+rho.denominator-rho.numerator; wt1=rho.denominator-rho.numerator
            weights=[prod(wt0 if not any(x[j:j+w]) else wt1 for j in range(0,d,w)) for x in X]
            total=den**blocks; assert sum(weights)==total
            def hat(l):return rho**sum(bool(any(l[j:j+w])) for j in range(0,d,w))
            def bias(T):return sum((Q(a,total)*hat(matvec(T,x,p)) for x,a in zip(X,weights)),Q(0))
            for _ in range(60):
                B,A=random_forms(p,d,rng); T=[[(B[i][j]+A[i][j])%p for j in range(d)] for i in range(d)]
                b=bias(T); bB=bias(B); assert b==bias(transpose(T)) and b*b<=bB
                L=tuple(rng.randrange(p) for _ in range(d)); shifted=sum((Q(a,total)*hat(tuple((u+v)%p for u,v in zip(matvec(T,x,p),L))) for x,a in zip(X,weights)),Q(0))
                assert shifted<=b
                checks+=1
                if p==3 and d<=3 and _<5:
                    # Exact triangle phase magnitude using 1+omega+omega^2=0.
                    cnt=[0]*3
                    TT=[matvec(T,x,p) for x in X]; vals=[[dot(y,tx,p) for y in X] for tx in TT]
                    for i,a in enumerate(weights):
                        for j,bw in enumerate(weights):
                            for k,c in enumerate(weights):
                                cnt[(vals[i][j]+vals[j][k]+vals[k][i])%3]+=a*bw*c
                    x,y=cnt[0]-cnt[2],cnt[1]-cnt[2]
                    assert Q(x*x-x*y+y*y,total**6)<=b*b
                    triangle+=1
    return checks,triangle


def perdet(cols,p):
    n=len(cols); a=b=0
    for sig in permutations(range(n)):
        t=prod(cols[j][sig[j]] for j in range(n)); s=(-1)**sum(sig[i]>sig[j] for i in range(n) for j in range(i+1,n))
        a+=t;b+=s*t
    return a%p,b%p


def cofactor_sum(X,weights,p):
    t=len(weights); a=b=0
    for i,w in enumerate(weights):
        u,v=perdet(X[:i]+X[i+1:],p); a+=w*u; b+=(-1)**i*w*v
    return a%p,b%p


def check_reduction(rng):
    checks=0
    for p in (3,5,7):
        for r in range(3,8):
            for t in range(4,r+2):
                for _ in range(8):
                    X=[tuple(rng.randrange(p) for j in range(r)) for i in range(r+1)]
                    weights=[rng.randrange(1,p) for i in range(t)]
                    # Exterior convention: selected first, outside last. Last selected variable at index t-1.
                    L=cofactor_sum(X,weights,p)
                    X0=X.copy(); X0[t-1]=(0,)*r; constant=cofactor_sum(X0,weights,p)
                    # Move selected variable to the first outside slot; it stays at index t-1.
                    # Homogeneous terms from the remaining t-1 omitted indices.
                    H=cofactor_sum(X,weights[:-1],p)
                    assert tuple((a-b)%p for a,b in zip(L,constant))==H
                    # Explicit move through one test form yields opposite determinant sign.
                    if t>=5:
                        Y=X.copy(); Y[t-2],Y[t-1]=Y[t-1],Y[t-2]
                        U=cofactor_sum(X,weights[:-2],p); V=cofactor_sum(Y,weights[:-2],p)
                        assert U[0]==V[0] and U[1]==-V[1]%p
                    checks+=1
    return checks


def check_rank_probe():
    checks=0
    for p,n,k in [(3,1,1),(3,2,1),(3,2,2),(3,3,1),(5,2,1)]:
        Ulist=list(product(range(p),repeat=n*k)); Vlist=list(product(range(p),repeat=k*n))
        for d in range(n+1):
            A=[[int(i==j and i<n-d) for j in range(n)] for i in range(n)]
            cnt=0; pred=Q(0)
            for uf in Ulist:
                U=[uf[i*k:(i+1)*k] for i in range(n)]; r=rank(U,p)
                good=rank([A[i]+list(U[i]) for i in range(n)],p)==n
                if good:pred+=prod((1-Q(1,p**j) for j in range(1,r+1)),start=Q(1))/len(Ulist)
                for vf in Vlist:
                    V=[vf[i*n:(i+1)*n] for i in range(k)]
                    B=[[(A[i][j]+sum(U[i][a]*V[a][j] for a in range(k)))%p for j in range(n)] for i in range(n)]
                    cnt+=rank(B,p)==n
            prob=Q(cnt,len(Ulist)*len(Vlist)); assert prob==pred
            if k<d:assert not prob
            else:
                c=prod((1-Q(1,p**j) for j in range(1,n+1)),start=Q(1))
                assert prob>=c*c
            checks+=1
    return checks


if __name__=='__main__':
    rng=Random(8302043)
    print('circulant rank',check_rank(rng),'PASS',flush=True)
    print('lazy bilinear and triangle',check_bilinear(rng),'PASS',flush=True)
    print('weighted cofactor reduction',check_reduction(rng),'PASS',flush=True)
    print('exact random rank probe',check_rank_probe(),'PASS',flush=True)
