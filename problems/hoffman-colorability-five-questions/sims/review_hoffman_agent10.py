#!/usr/bin/env python3
"""Independent exact review of the Q4 witnesses and order-eight companion."""
from itertools import product, combinations


def adjacency(n, edges):
    A = [[0]*n for _ in range(n)]
    for i, j in edges:
        assert i != j and A[i][j] == 0
        A[i][j] = A[j][i] = 1
    return A


def det(M):
    M = [r[:] for r in M]
    n = len(M)
    sign, den = 1, 1
    for k in range(n-1):
        if M[k][k] == 0:
            j = next((j for j in range(k+1,n) if M[j][k]), None)
            if j is None:
                return 0
            M[k], M[j] = M[j], M[k]
            sign = -sign
        p = M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = M[i][j]*p-M[i][k]*M[k][j]
                assert x % den == 0
                M[i][j] = x//den
        for i in range(k+1,n):
            M[i][k] = 0
        den = p
    return sign*M[-1][-1]


def shifted(A, a, b):
    return [[a*(i==j)+b*A[i][j] for j in range(len(A))] for i in range(len(A))]


def leading(M):
    return [det([r[:i] for r in M[:i]]) for i in range(1,len(M)+1)]


def colorable(A, q, omit=-1):
    V = [v for v in range(len(A)) if v != omit]
    return any(all(c[i]!=c[j] or not A[V[i]][V[j]] for i,j in combinations(range(len(V)),2))
               for c in product(range(q), repeat=len(V)))


def critical(A):
    assert not colorable(A,3) and colorable(A,4)
    assert all(colorable(A,3,v) for v in range(len(A)))


def blowup(A, multiplicities):
    f = [i for i,t in enumerate(multiplicities) for _ in range(t)]
    return [[A[i][j] for j in f] for i in f]


def edges(s):
    return [tuple(map(int,e)) for e in s.split()]

H = adjacency(7,edges('03 04 13 14 34 05 06 25 26 56 12'))
G = blowup(H,[1,1,1,2,2,1,1])
critical(H)
assert leading(shifted(H,16,-5)) == [16,256,3696,46961,342426,3663891,2873556]
assert det(shifted(H,9,5)) == -8256
assert leading(shifted(G,7,3)) == [7,49,280,1159,2506,10297,21364,67963,201880]
assert det(shifted(G,21,-5)) == -14222816244
print('Q4 nine-vertex witness PASS')

H = adjacency(7,edges('03 04 06 13 15 16 24 25 26 34 35 45'))
G = adjacency(8,edges('03 04 06 13 15 16 24 25 26 34 35 45 27 37 47'))
critical(H)
assert all(H[5][i] for i in [2,3,4])
assert min(leading(shifted(H,18,-5)))>0
assert det(shifted(H,9,4))<0 or min(leading(shifted(H,9,4)))<0
assert min(leading(shifted(G,23,10)))>0
assert det(shifted(G,39,-10))<0 or min(leading(shifted(G,39,-10)))<0
print('Q4 eight-vertex witness PASS')

Wedges = [(0,i) for i in range(1,6)]+[(i,i%5+1) for i in range(1,6)]
W = adjacency(6,Wedges)
valid = 0
certs = []
for mask in range(1,1<<6):
    S=[i for i in range(6) if mask>>i&1]
    if not any(all(W[v][s] for s in S) for v in range(6)):
        continue
    A=adjacency(7,Wedges+[(6,i) for i in S])
    a=next((a for a in range(100,300) if min(leading(shifted(A,2*a,-100)))>0 and det(shifted(A,a,100))<0),None)
    assert a is not None, S
    certs.append((tuple(S),a))
    valid+=1
assert valid==42
print('All 42 nonempty wheel retraction extensions PASS; independent rational grid')
print('Certificate grid min/max:',min(a for S,a in certs),max(a for S,a in certs))
