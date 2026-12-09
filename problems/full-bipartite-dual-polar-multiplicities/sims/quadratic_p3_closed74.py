#!/usr/bin/env python3
"""Characteristic-three split quadratic layer pairing, near-top closed form.

Uses signed matching polynomials and the ballot-subset inclusion basis. Full
arbitrary layer pairs also admit a small subset Gram reduction; the near-top
formula needs only constant/linear Gram ranks, with no modular elimination.
"""
from math import comb
from functools import lru_cache
from itertools import combinations
import argparse


def C(n,k):return comb(n,k) if 0<=k<=n else 0


def dim_e(t,lam):return C(2*t,t)//2 if t else int(lam==1)


def dim_low(t,r,lam):
    return sum(C(2*t,j)-C(2*t,j-1) for j in range(max(0,r)) if (-1)**j==lam)


def low_rank_near(t,r,s,lam):
    assert r<=3 and s<=3
    if r<=0 or s<=0:return 0
    if lam==1:
        if r==s==2:return int(C(2*t,t)%3!=0)
        return 0
    if r==s==3:
        N=2*t;d=C(N-2,t-1)%3;c=(C(N-2,t-2)-C(N,t)*pow(4,-1,3))%3
        assert (d+N*c)%3==0
        return N-1 if d else int(c!=0)
    return 0


def rank_mod(A,p=3):
    A=[list(map(lambda x:x%p,row)) for row in A];r=0
    for j in range(len(A[0]) if A else 0):
        k=next((k for k in range(r,len(A)) if A[k][j]),None)
        if k is None:continue
        A[k],A[r]=A[r],A[k];a=pow(A[r][j],-1,p);A[r]=[a*x%p for x in A[r]]
        for k in range(r+1,len(A)):
            if A[k][j]:a=A[k][j];A[k]=[(x-a*y)%p for x,y in zip(A[k],A[r])]
        r+=1
    return r


@lru_cache(None)
def ballot(N,r):
    return tuple(frozenset(A) for j in range(max(0,r)) for A in combinations(range(1,N+1),j) if all(a>=2*i for i,a in enumerate(A,1)))


def low_rank(t,r,s,lam):
    # Pair eigenprojections of low inclusion basis: <P_l u_A,P_l u_B>
    # = ( <u_A,u_B> + l <u_A,C u_B> )/2.
    if r<=0 or s<=0:return 0
    N=2*t;A=ballot(N,r);B=ballot(N,s)
    M=[]
    for a in A:
        row=[]
        for b in B:
            x=C(N-len(a|b),t-len(a|b))
            y=C(N-len(a)-len(b),t-len(a)) if not a&b else 0
            row.append((x+lam*y)%3)
        M.append(row)
    return rank_mod(M)


def weight_rank(t,r,s,near=True):
    if r>t or s>t or (r-s)%2:return 0
    lam=(-1 if r%2 else 1);z=dim_e(t,lam)-dim_low(t,r,lam)-dim_low(t,s,lam)
    if near and r<=3 and s<=3:z+=low_rank_near(t,r,s,lam)
    else:z+=low_rank(t,r,s,lam)
    assert z>=0,(t,r,s,z)
    return z


def R(n,i,j,near=True):
    if i+j<n or (i+j-n)%2:return 0
    total=0
    for t in range(n//2+1):
        for a in range(n-2*t+1):
            b=n-2*t-a;r=n-b-i;s=n-a-j
            total+=C(n,2*t)*C(n-2*t,a)*weight_rank(t,r,s,near)
    return total


def tests():
    from spinor_prime74 import layer_space,rank_pair
    N=0;Q=0
    for n in range(2,8):
        V=[layer_space(n,i,3) for i in range(n+1)]
        got=[[R(n,i,j) for j in range(n+1)] for i in range(n+1)]
        actual=[[rank_pair(n,3,u,v) for v in V] for u in V]
        assert got==actual,(n,got,actual)
        # Prime tables, including all near-top cases and arbitrary low flags.
        for i in range(n+1):
            for j in range(n+1):
                assert R(n,i,j,False)==got[i][j];Q+=1
        print('n',n,'R',got,flush=True);N+=1
    # Compare closed constant/linear ranks against literal ballot Gram.
    Ck=0
    for t in range(1,21):
        for r in range(-2,min(t,3)+1):
            for s in range(-2,min(t,3)+1):
                if (r-s)%2:continue
                lam=-1 if r%2 else 1
                assert low_rank_near(t,r,s,lam)==low_rank(t,r,s,lam),(t,r,s)
                Ck+=1
    print('PASS',N,'full spinor tables,',Q,'general-vs-closed pair ranks,',Ck,'low Gram comparisons')


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--tests',action='store_true');ap.add_argument('--n',type=int,default=5);a=ap.parse_args()
    if a.tests:tests()
    else:print([[R(a.n,i,j) for j in range(a.n+1)] for i in range(a.n+1)])
