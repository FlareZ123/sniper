#!/usr/bin/env python3
"""Finite diagnostics of symbolic all-radix identities; no prefix acceptance."""
from collections import Counter
from functools import lru_cache
from itertools import product

def mul(P,Q):
    R=Counter()
    for i,a in P.items():
        for j,b in Q.items(): R[i+j]+=a*b
    return {i:a for i,a in R.items() if a}

def section(P,r,L):
    return {i//L:a for i,a in P.items() if i%L==r}

def mask(Z,L):
    e=L*L
    U={j:1 for j in Z}
    assert e not in U
    U[e]=-1
    p=mul(U,{j:1 for j in range(L)})
    assert set(p.values())=={1} and len(p)==(len(Z)-1)*L
    return U

def cone_member(P,S):
    # S has exactly one negative coefficient -1. Every negative in P must
    # be removed by its uniquely positioned monomial multiple of S.
    neg=next(i for i,v in S.items() if v<0)
    Q=Counter(P)
    for i,v in list(Q.items()):
        if v<0:
            if i<neg:return False
            for j,a in S.items(): Q[i-neg+j]+=v*a
    return min(Q.values(),default=0)>=0

def check_cone(Z,L,S):
    U=mask(Z,L)
    for P in ({0:1},S):
        Q=mul(U,P)
        for r in range(L):
            assert cone_member(section(Q,r,L),S),(L,Z,S,r,section(Q,r,L))

def witness(Z,L,n):
    U=mask(Z,L)
    @lru_cache(None)
    def b(n):
        if n<0:return 0
        if n==0:return 1
        return sum(v*b((n-j)//L) for j,v in U.items() if j<=n and (n-j)%L==0)
    assert b(n)==-1,(L,Z,n,b(n))

def check(L):
    e=L*L
    W={0,L,e-1,e+L-1,2*e,2*e+L}
    A={0,L,e-2*L+1,e-L+1,e+1,2*e-L,2*e}
    SW={0:1,1:1,L:-1,2*L:1,2*L+1:1}
    SA={0:1,1:1,L:-1,2*L-1:1,2*L:1}
    G={0:1,L:-1,2*L:1}
    accept=0
    for c in range(7,L):
        # degree 2e, with left outer run of length c-4 and right of length 3
        Z={i*L for i in range(c-4)}|{e-1,e+L-1,2*e-2*L,2*e-L,2*e}
        assert len(Z)==c+1 and max(Z)==2*e
        check_cone(Z,L,G);accept+=1
        # degree 2e+L
        Z=W|{i*L for i in range(2,c-3)}
        assert len(Z)==c+1 and max(Z)==2*e+L
        check_cone(Z,L,SW);accept+=1
        if c==7:
            for Z,S in [(W|{2*L,2*e+2*L},G),(W|{e+2*L,2*e+2*L+1},SW)]:
                assert len(Z)==c+1
                check_cone(Z,L,S);accept+=1
            base=W;S=SW;start=2*e+3*L
        elif c==8:
            base=A;S=SA;start=2*e+2*L
        else:
            base={i*L for i in range(c-6)}|{e-1,e+L-1,2*e-2*L,2*e-L,2*e}
            assert len(base)==c-1
            S=G;start=2*e+2*L
        for D in (start,start+1,start+L-1,start+L,start+17*L+3,10**12+L):
            Z=base|{D-L,D}
            assert len(Z)==c+1 and max(Z)==D
            check_cone(Z,L,S);accept+=1
    reject=0
    # The proof splits the single-extra case A by its precise position.
    for h in (1,2,L-1):
        D=2*e+2*L+h
        for r in range(1,L):
            for s in range(1,r+1):
                a=e-L+r;b=e+s
                fixed={0,L,a,b,2*e,D-L,D}
                for t in list(range(2*L,a-L+1))+list(range(b+L,2*e-L+1)):
                    Z=fixed|{t}
                    if t<a and t not in (2*L,a-L):
                        n=L*(t+L)
                    elif t==2*L:n=L*L*(4*L+1)
                    elif t!=2*e-L:n=L*L*(3*L+1)
                    elif s!=1:n=L*(e+2*L)
                    elif r!=L-1:n=2*L*e
                    else:n=L*(e+L-1)
                    witness(Z,L,n);reject+=1
    return accept,reject

if __name__=='__main__':
    A=R=0
    for L in (8,9,10,12,16):
        a,r=check(L);A+=a;R+=r
        print(L,a,r)
    print('PASS',A,'exact cone instances;',R,'exact negative witnesses')
