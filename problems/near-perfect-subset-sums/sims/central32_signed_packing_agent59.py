#!/usr/bin/env python3
"""Exact first-incidence row-space certificate for two signed C42 profiles."""
from math import comb, isqrt, prod

N = comb(64, 32)
PRIMES = (11, 17, 19, 37, 41, 43, 47, 53, 59, 61)
B = (
    (3,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0,2,0,0),
    (4,0,0,1,0,0,1,0,0,1,0,0,1,0,0,1,0,0,2,0,0),
)
A = tuple(7 if i == 0 else 2 if i in (3,6,12) else 3 for i in range(21))
PAIRS = tuple((i, (i+14)%42) for i in range(2,42,6))

def signed_counts(b):
    n = [0]*42
    for i in range(21):
        n[i+21*(i%2)] = A[i]-b[i]
        n[i+21*((i%2)^1)] = b[i]
    return n

def incidence(n):
    labels = [i for i in range(42) if n[i]]
    P = [[0]*42 for _ in range(33)]
    P[0][0] = 1
    for i in labels:
        for _ in range(n[i]):
            for k in range(32,0,-1):
                for y in range(42):
                    P[k][y] += P[k-1][(y-i)%42]
    assert P[32] == [N//42]*42
    cols = []
    for i in labels:
        Q = [1]+[0]*41
        for k in range(1,32):
            Q = [P[k][y]-Q[(y-i)%42] for y in range(42)]
        cols.append([Q[(y-i)%42] for y in range(42)])
    return labels, [list(row) for row in zip(*cols)]

def echelon(D,p):
    R = [[x%p for x in row] for row in D]
    pivots=[]
    for j in range(len(R[0])):
        k=len(pivots)
        i=next((i for i in range(k,len(R)) if R[i][j]),None)
        if i is None: continue
        R[k],R[i]=R[i],R[k]
        c=pow(R[k][j],-1,p)
        R[k]=[c*x%p for x in R[k]]
        for i in range(k+1,len(R)):
            c=R[i][j]
            R[i]=[(x-c*y)%p for x,y in zip(R[i],R[k])]
        pivots.append(j)
    return R[:len(pivots)],pivots

def in_span(v,R,pivots,p):
    v=[x%p for x in v]
    for row,j in zip(R,pivots):
        c=v[j]
        v=[(x-c*y)%p for x,y in zip(v,row)]
    return not any(v)

assert N == 42*21*prod(PRIMES)
assert len({i for pair in PAIRS for i in pair})==14
assert comb(7,3)==35>21
for b in B:
    n=signed_counts(b)
    assert sum(n)==64 and all(n[i]==3 for pair in PAIRS for i in pair)
    assert all(3*(i-j)%42==0 for i,j in PAIRS)
    labels,D=incidence(n)
    a0,b0=PAIRS[0]
    vectors=[]
    for a,b in PAIRS[1:]:
        v=[0]*len(labels)
        for i,c in ((a,1),(b,-1),(a0,-1),(b0,1)):
            v[labels.index(i)]+=c
        vectors.append(v)
    ranks=[]
    for p in PRIMES:
        assert all(p%d for d in range(2,isqrt(p)+1))
        R,pivots=echelon(D,p)
        assert all(in_span(v,R,pivots,p) for v in vectors)
        ranks.append(len(pivots))
    print('ranks:',*ranks,'; all 60 difference relations PASS')
print('PASS: both profiles, 35 padded selections in kernel of size 21')
