#!/usr/bin/env python3
"""Exact rank-eight weight-18 exclusion for the mass-77 folded cube.
No external libraries. See mass77-second-support-gap-agent18.md.
"""
from itertools import combinations, product

CUTS = [x for x in range(512) if x.bit_count() % 2 == 0]
INDEX = {x:i for i,x in enumerate(CUTS)}
assert len(CUTS) == 256

def canon(x):
    return min(x, x ^ 1023)

def chi(x, S, d):
    return (-1)**sum(((x >> i) ^ (x >> d)) & 1 for i in S)

def affine(A, b):
    """Return particular solution and kernel basis, or None, over F3."""
    n = len(A[0])
    M = [[v%3 for v in row]+[rhs%3] for row,rhs in zip(A,b)]
    pivots = []
    for j in range(n):
        k = len(pivots)
        i = next((i for i in range(k,len(M)) if M[i][j]),None)
        if i is None:
            continue
        M[i],M[k] = M[k],M[i]
        M[k] = [(v*M[k][j])%3 for v in M[k]]
        for i in range(len(M)):
            if i != k and M[i][j]:
                v = M[i][j]
                M[i] = [(a-v*b)%3 for a,b in zip(M[i],M[k])]
        pivots.append(j)
    if any(row[-1] for row in M[len(pivots):]):
        assert all(not any(row[:-1]) for row in M[len(pivots):])
        return None
    x = [0]*n
    for k,j in enumerate(pivots):
        x[j] = M[k][-1]
    basis=[]
    for j in range(n):
        if j in pivots:
            continue
        y=[0]*n
        y[j]=1
        for k,l in enumerate(pivots):
            y[l]=-M[k][j]%3
        basis.append(y)
    assert all(sum(a*v for a,v in zip(row,x))%3 == rhs%3 for row,rhs in zip(A,b))
    assert all(sum(a*v for a,v in zip(row,y))%3 == 0 for row in A for y in basis)
    return x,basis

def run(q,z,d):
    # A={0,1}; B={2,...,9}; q negative and z zero crossing columns.
    W=[[0]*10 for _ in range(10)]
    for i,j in combinations(range(10),2):
        v = (1 if i>=2 or j<2 else
             -1 if j<2+q else 1 if j<2+q+z else 0)
        W[i][j]=W[j][i]=v
    U=sum(W[i][j] for i,j in combinations(range(10),2))
    K=sum(2*W[i][j]**2-W[i][j] for i,j in combinations(range(10),2))
    assert K == 29+6*q+2*z and U%4 == 1 and K%4 == 1
    assert len({sum(row)%2 for row in W}) == 1
    t=[]
    for x in CUTS:
        k=x.bit_count()
        cross=sum(W[i][j] for i,j in combinations(range(10),2) if ((x>>i)^(x>>j))&1)
        t.append((U-3)//2+k*(10-k)//4-cross)
    if min(t)<1:
        return ('negative t',min(t))
    assert all(v%2 for v in t)
    N=[[INDEX[canon(x^(1<<d)^(1<<j))] for j in range(10) if j!=d] for x in CUTS]
    pp=[]
    for x in CUTS:
        if (x&1)!=((x>>1)&1):
            continue
        y=canon(x^3)
        if x>y:
            continue
        ok=False
        for a,b in ((1,2),(2,1)):
            r=[0]*256
            r[INDEX[x]]=a;r[INDEX[y]]=b
            if all(2*r[i]+sum(r[j] for j in N[i])<=t[i] for i in range(256)):
                ok=True
        if ok: pp.append((x,y))
    A=[];rhs=[];real=[i for i in range(10) if i!=d]
    for k in range(4):
        for S in combinations(real,k):
            A.append([chi(x,S,d)-chi(y,S,d) for x,y in pp])
            rhs.append(0 if k in (0,3) else 1-4*(W[d][S[0]] if k==1 else W[S[0]][S[1]]))
    ans=affine(A,rhs)
    if ans is None:
        return ('inconsistent',len(pp))
    x,basis=ans
    weights=[]
    for a in product(range(3),repeat=len(basis)):
        v=[(x[i]+sum(c*y[i] for c,y in zip(a,basis)))%3 for i in range(len(pp))]
        assert all(sum(u*b for u,b in zip(row,v))%3 == r%3 for row,r in zip(A,rhs))
        weights.append(sum(u!=0 for u in v))
    return ('consistent',len(pp),len(basis),tuple(sorted(weights)))

cases = {
    (0,0,2):('consistent',29,1,(7,22,29)),
    (0,2,4):('inconsistent',29),
    (0,4,6):('negative t',-1),
    (1,1,4):('consistent',19,0,(17,)),
    (1,1,2):('inconsistent',29),
}
for params,expected in cases.items():
    actual=run(*params)
    print(params,actual)
    assert actual==expected
    assert actual[0]!='consistent' or 9 not in actual[3]
print('PASS: all rank-eight, p=18, u0=0 normalized arrays excluded')
