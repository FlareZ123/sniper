#!/usr/bin/env python3
"""Exact diagnostics of the c=6 first-three-band proof."""
from collections import Counter
from functools import lru_cache

def mul(P,Q):
    R=Counter()
    for i,a in P.items():
        for j,b in Q.items():R[i+j]+=a*b
    return {i:a for i,a in R.items() if a}

def section(P,r,L):return {i//L:a for i,a in P.items() if i%L==r}
def mask(Z,L):
    e=L*L
    U={j:1 for j in Z};U[e]=-1
    p=mul(U,{i:1 for i in range(L)})
    assert set(p.values())=={1} and len(p)==6*L
    return U

def witness(Z,L,n):
    U=mask(Z,L)
    @lru_cache(None)
    def b(n):
        if n<0:return 0
        if n==0:return 1
        return sum(v*b((n-j)//L) for j,v in U.items() if j<=n and (n-j)%L==0)
    assert b(n)==-1,(L,Z,n,b(n))

def cone(U,S,L):
    neg=next(i for i,v in S.items() if v<0)
    for P in ({0:1},S):
        UP=mul(U,P)
        for r in range(L):
            Q=Counter(section(UP,r,L))
            for i,v in list(Q.items()):
                if v<0:
                    assert i>=neg
                    for j,a in S.items():Q[i-neg+j]+=v*a
            assert min(Q.values(),default=0)>=0,(L,r,S,Q)

def check(L):
    e=L*L;D=2*e+2*L+1;N=0
    W={0,L,e-1,e+L-1,2*e,2*e+L}
    S={0:1,1:1,L:-1,2*L:1,2*L+1:1}
    A={0,L,e-2*L+1,e-L+1,e+1,2*e-L,2*e}
    SA={0:1,1:1,L:-1,2*L-1:1,2*L:1}
    cone(mask(A,L),SA,L)
    cone(mask(W|{2*L},L),S,L)
    cone(mask(W|{2*e+2*L},L),S,L)
    for r in range(1,L):
        for s in range(1,r+1):
            a=e-L+r;b=e+s
            for h in range(1,L):
                d=2*e+2*L+h
                Z={0,L,a,b,2*e,d-L,d}
                witness(Z,L,e*(3*L+1));N+=1
            fixed={0,L,a,b,2*e+L,D}
            for t in range(2*L,a-L+1):
                if t not in (2*L+1,a-L):n=L*(t+L)
                else:n=2*e
                witness(fixed|{t},L,n);N+=1
            for t in range(b+L,2*e+1):
                if t!=2*e:n=2*e
                elif r!=L-1:n=L*(e+2*L)
                elif s not in (L-1,L-2):n=L*(e+L-1)
                elif s==L-2:n=L*(e+2*L-2)
                else:n=L+2*L*L+2*L**3+L**4
                witness(fixed|{t},L,n);N+=1
    return N

if __name__=='__main__':
    n=0
    for L in (7,8,9,10,12,16,20):
        k=check(L);n+=k;print(L,k)
    print('PASS',n,'negative witnesses and 21 cone certificates')
