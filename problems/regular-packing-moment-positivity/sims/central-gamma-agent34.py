#!/usr/bin/env python3
"""Exact replay of coupled central-gamma path formula and shape coefficients."""
from fractions import Fraction as Q
from math import comb, factorial
from collections import defaultdict


def paths(r):
    """Count vectors with every prefix sum at most its length."""
    def go(t, spare, L):
        if t == r:
            yield tuple(L)
            return
        for k in range(spare+2):
            yield from go(t+1,spare+1-k,L+[k])
    yield from go(0,0,[])


def coupled(r,b):
    if r==0:return Q(1)
    W={}
    for l in range(r+1):
        for m in range(r+1):
            z=Q(1)
            for i in range(l+m): z*=b+i
            W[l,m]=z/(factorial(l)*factorial(m))
    D=defaultdict(Q)
    for L in paths(r):D[L[:-1]]+=W[L[-1],0]
    total=Q(0)
    for L,x in D.items():
        for M,y in D.items():
            z=x*y
            for l,m in zip(L,reversed(M)):z*=W[l,m]
            total+=z
    return total


def direct(r,b):
    """Independent integer central-subdivision gap transfer."""
    f={(b,1):1}
    for _ in range(r):
        g=defaultdict(int)
        for (x,y),w in f.items():
            for l in range(x+1):
                for k in range(y+1):
                    g[b+x-l+k,1+y-k]+=w*comb(k+b-1,b-1)
        f=g
    return sum(f.values())


def mul(P,Q_):
    K=len(P)-1
    return [sum(P[i]*Q_[j-i] for i in range(j+1)) for j in range(K+1)]


def weight(l,m,K):
    p=[Q(1)]+[Q(0)]*K
    for n in range(l+m):
        p=mul(p,[Q(n),Q(1)]+[Q(0)]*(K-1))
    return [x/(factorial(l)*factorial(m)) for x in p]


def coeffs(r,K=2):
    if r==0:return [Q(1)]+[Q(0)]*K
    W={(l,m):weight(l,m,K) for l in range(r+1) for m in range(r+1)}
    D={}
    for L in paths(r):
        key=L[:-1]
        if key not in D:D[key]=[Q(0)]*(K+1)
        D[key]=[x+y for x,y in zip(D[key],W[L[-1],0])]
    ans=[Q(0)]*(K+1)
    for L,x in D.items():
        for M,y in D.items():
            z=mul(x,y)
            for l,m in zip(L,reversed(M)):z=mul(z,W[l,m])
            ans=[a+b for a,b in zip(ans,z)]
    return ans


if __name__=='__main__':
    n=0
    for b in range(1,5):
        for r in range(6):
            assert coupled(r,Q(b))==direct(r,b)
            n+=1
    C=[coeffs(r) for r in range(5)]
    for r,c in enumerate(C):
        assert c[0]==1
        assert c[1]==sum(Q((r-k+1)*2**k,k) for k in range(1,r+1))
    assert [c[2] for c in C[:4]]==[0,1,Q(45,4),Q(457,9)]
    d0=C[2][2]-2*C[1][2]+C[0][2]
    d1=C[3][2]-2*C[2][2]+C[1][2]
    assert d0==Q(37,4) and d1==Q(527,18) and d1>3*d0
    print('PASS',n,'integer gamma/gap comparisons; tangent coefficients through r=4')
    print('quadratic coefficient second differences',d0,d1,'ratio',d1/d0)
