#!/usr/bin/env python3
"""Exact finite diagnostics; not premises of asymptotic proofs."""
from itertools import combinations, combinations_with_replacement, product, permutations
from fractions import Fraction as Fq
from math import gcd

def subsets(X):
    X=tuple(X)
    for k in range(len(X)+1): yield from combinations(X,k)
def strict(A,h,d):
    S=sorted(map(sum,combinations_with_replacement(A,h)))
    return all(y-x>=d for x,y in zip(S,S[1:]))
def diff_strict(A,d):
    S=sorted(y-x for x,y in combinations(sorted(A),2))
    return (not S or S[0]>=d) and all(y-x>=d for x,y in zip(S,S[1:]))
def F(N,h,d): return max(len(A) for A in subsets(range(N)) if strict(A,h,d))
def cd(a,b): return (a+b-1)//b
def fill(D,a,b):
    k=cd(D,b); q=D-k*a
    if q<0: return None
    X=[0]
    for _ in range(k):
        add=min(q,b-a);X.append(X[-1]+a+add);q-=add
    assert q==0 and X[-1]==D
    return X
def cycles(R):
    for a in R:
        yield (a,)
        rest=[b for b in R if b>a]
        for k in range(1,len(rest)+1):
            for path in permutations(rest,k): yield (a,)+path
def ell(a,b,m,d): return d+(b-a-d)%m
def rho(R,m,d,w):
    return max(Fq(sum(w[a] for a in c),sum(ell(a,b,m,d) for a,b in zip(c,c[1:]+c[:1]))) for c in cycles(R))
def pack(U,m,d,w):
    dp=[0]*(U+1)
    for i in range(1,U+1):
        dp[i]=dp[i-1]
        if i%m in w: dp[i]=max(dp[i],w[i%m]+dp[max(0,i-d)])
    return dp[-1]
def cyclic(B,m,d):
    D=[(b-c)%m for b in B for c in B if b!=c]; R=sorted(set(D+[0]))
    return len(D)==len(set(D)) and all(min(y-x,m-y+x)>=d for x,y in combinations(R,2))

def check():
    C={};k=0
    for A in subsets(range(9)):
        for d in range(1,6):
            s=strict(A,2,d); assert s==diff_strict(A,d)
            if strict(A,3,d): assert s
            if s:
                for T in range(1,11): assert sum(y-x<T for x,y in combinations(A,2))<=(T-1)//d
            k+=1
    C['difference_and_padding']=k;k=0
    for r in range(1,4):
        for n in range(1,5):
            Xs=[tuple(r*i+e for i,e in enumerate(es)) for es in product(range(r),repeat=n)]
            for h in (2,3):
                for d in range(1,5):
                    M=max(len(A) for X in Xs for A in subsets(X) if strict(A,h,d));f=F(r*n,h,d)
                    assert f-(r-1)//d<=M<=f
                    if d>=r: assert M==f
                    k+=1
    C['literal_P8_extrema']=k;k=0
    for a in range(1,10):
        for b in range(a+1,13):
            T=cd(a*b,b-a)
            for D in range(1,300):
                X=fill(D,a,b);f=cd(D,b)*a<=D
                assert (X is not None)==f
                if D>=T: assert f
                if f: assert len(X)==1+cd(D,b) and all(a<=y-x<=b for x,y in zip(X,X[1:]))
                k+=1
    C['gap_fill']=k;k=0
    for m in range(2,10):
        for B in subsets(range(m)):
            if not B or len(B)>3: continue
            for d in range(1,m+2):
                if not cyclic(B,m,d): continue
                for Q in (1,2,3):
                    for A in subsets(range(len(B)*Q)):
                        if not strict(A,2,cd(d,m)): continue
                        Y=tuple(m*(x%Q)+B[x//Q] for x in A)
                        assert len(Y)==len(set(Y)) and strict(Y,2,d),(m,B,d,Q,A,Y)
                        k+=1
    C['cyclic_lifts']=k;k=0
    for m in range(3,41):
        for t in range(1,(m+1)//2):
            R=(0,t,m-t);w={a:1 for a in R}
            for d in range(1,3*m+1):
                j=cd(d,m);tau=d-(j-1)*m;v=rho(R,m,d,w)
                assert v>=Fq(1,m*j)
                assert (v==Fq(1,m*j))==(tau>min(m-t,2*t))
                k+=1
    C['two_residue_cycles']=k;k=0
    for m in range(4,51):
        R=(0,1,m-1)
        for a in range(1,8):
            for b in range(8):
                w={0:a,1:b,m-1:b};v=rho(R,m,2,w)
                assert v==Fq(max(a,2*b),m)
                kap=Fq(a+b,2) if a>=b else Fq(a)
                assert v/kap>=Fq(4,3*m)
                if a==2*b: assert v/kap==Fq(4,3*m)
                U=5*m+3;assert pack(U,m,2,w)<=v*U+len(R)*max(w.values());k+=1
    C['alternating_weighted_cycles']=k;k=0
    for m in range(2,8):
        for B in subsets(range(m)):
            if not B or len(B)>3: continue
            R=tuple(sorted({(x-y)%m for x in B for y in B}))
            if len(R)>6: continue
            for d in range(1,m+2):
                for a in (1,2):
                    w={x:a if x==0 else 1 for x in R};v=rho(R,m,d,w)
                    for U in (m,3*m+1,5*m-1):
                        assert pack(U,m,d,w)<=v*U+len(R)*max(w.values());k+=1
    C['general_cycle_packing']=k;k=0
    for m in range(3,7):
        for t in range(1,(m+1)//2):
            B=(0,t);Q=4;N=m*Q;X=sorted(m*j+b for j in range(Q) for b in B);R=(0,t,m-t)
            for d in (1,2,3):
                for A in subsets(X):
                    if not strict(A,2,d): continue
                    for a,b in ((1,0),(2,1),(1,2)):
                        w={0:a,t:b,m-t:b};v=rho(R,m,d,w);kap=Fq(a+b,2) if a>=b else Fq(a);K=len(R)*max(w.values())
                        for T in (1,m,2*m+1):
                            S=sum((T+1-(y-x))*w[(y-x)%m] for x,y in combinations(A,2) if y-x<=T)
                            SS=KK=0
                            for j in range(-T,N):
                                u,z=(sum(j<=x<=j+T and x%m==c for x in A) for c in B)
                                KK+=u+z; SS+=a*(u*(u-1)//2+z*(z-1)//2)+b*u*z
                            assert S==SS and KK==(T+1)*len(A)
                            assert S<=v*T*(T+1)/2+K*T
                            assert len(A)**2<=Fq(N+T)/kap*(v+Fq(2*K+a*len(A),T+1));k+=1
    C['weighted_window_identities']=k;k=0
    for q in (3,5,7,11,13,17,19,23,29,31):
        g=next(g for g in range(2,q) if len({pow(g,i,q) for i in range(q-1)})==q-1);L=q*(q-1)
        S=[next(x for x in range(i,L,q-1) if x%q==pow(g,i,q)) for i in range(q-1)]
        D=[(x-y)%L for x in S for y in S if x!=y];assert 0 not in D and len(D)==len(set(D))
        for m in range(1,25):
            d=gcd(m,L);Q=L//d;B=[b for b in range(m) if b%3!=1]
            pre={(m*j+b)%L:m*j+b for j in range(Q) for b in B}
            assert len(pre)==len({b%d for b in B})*Q
            sizes=[sum((x+a)%L in pre for x in S) for a in range(L)];assert sum(sizes)==len(S)*len(pre)
            a=max(range(L),key=lambda a:sizes[a]);A=[pre[(x+a)%L] for x in S if (x+a)%L in pre]
            assert strict(A,2,1);k+=1
    C['modular_compression']=k
    for name,value in C.items(): print(name,value)
    print('PASS total',sum(C.values()))
if __name__=='__main__': check()
