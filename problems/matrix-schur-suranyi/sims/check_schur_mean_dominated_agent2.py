#!/usr/bin/env python3
"""Exact trace-word certificate for F_3 under A+B >= (7/5) C >= 0.
No external packages, numerical eigensolvers, or optimization required.
"""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product


def poly(*terms):
    p = defaultdict(Q)
    for w, c in terms:
        p[w] += c
    return {w: c for w, c in p.items() if c}


def add(*ps):
    return poly(*(item for p in ps for item in p.items()))


def scale(c, p):
    return {w: c*a for w, a in p.items() if c*a}


def mul(*ps):
    p = {'': Q(1)}
    for q in ps:
        p = poly(*((v+w, a*b) for v, a in p.items() for w, b in q.items()))
    return p


def star(p):
    return {w[::-1]: a for w, a in p.items()}


def canon(w):
    # Real trace is unchanged by cyclic rotation or reversal of Hermitian letters.
    return min(v[i:]+v[:i] for v in (w, w[::-1]) for i in range(len(v)))


def tr(p):
    return poly(*((canon(w), c) for w, c in p.items()))


def det(M):
    # Exact fraction-preserving Gaussian elimination.
    A = [[Q(x) for x in row] for row in M]
    d = Q(1)
    for j in range(len(A)):
        i = next((i for i in range(j, len(A)) if A[i][j]), None)
        if i is None:
            return Q(0)
        if i != j:
            A[i], A[j] = A[j], A[i]
            d = -d
        d *= A[j][j]
        for i in range(j+1, len(A)):
            r = A[i][j]/A[j][j]
            for k in range(j+1, len(A)):
                A[i][k] -= r*A[j][k]
            A[i][j] = 0
    return d


A, B, C = ({a: Q(1)} for a in 'abc')
D = add(A, scale(-1, B))
U = [add(mul(A,A), scale(-1,mul(B,B))),
     add(mul(A,B), scale(-1,mul(B,A))),
     mul(D,D), mul(D,C), mul(C,D)]
V = U + [mul(add(A,B,scale(-2,C)), C),
         mul(C,add(A,B,scale(-2,C)))]
W = add(A,B,scale(Q(-7,5),C))
G = [[8310,3415,1235,-3379,-8498],
     [3415,6810,460,-3231,-1630],
     [1235,460,230,-480,-1290],
     [-3379,-3231,-480,2040,2814],
     [-8498,-1630,-1290,2814,9394]]
H = [[22920,6040,0,-27836,-6350,0,0],
     [6040,4270,0,-13670,4420,0,0],
     [0,0,22260,0,0,16630,-1670],
     [-27836,-13670,0,49160,-6971,0,0],
     [-6350,4420,0,-6971,16000,0,0],
     [0,0,16630,0,0,12500,-1220],
     [0,0,-1670,0,0,-1220,2440]]
K = [[16690,4320,0,-4510,-2140],
     [4320,2720,0,-1380,-240],
     [0,0,22300,0,0],
     [-4510,-1380,0,1300,540],
     [-2140,-240,0,540,390]]
sign = [1,1,-1,1,1]
GB = [[sign[i]*sign[j]*x for j,x in enumerate(row)] for i,row in enumerate(G)]


def gram(M, W, V):
    return add(*(scale(M[i][j],tr(mul(W,star(V[i]),V[j])))
                 for i,j in product(range(len(V)),repeat=2)))


X = [A,B,C]
F = tr(add(*(mul(X[i],X[i],X[i],add(X[i],scale(-1,X[(i+1)%3])),
                 add(X[i],scale(-1,X[(i+2)%3]))) for i in range(3))))
rhs = add(gram(G,A,U),gram(GB,B,U),gram(H,C,V),gram(K,W,U))
assert rhs == scale(50000,F), (rhs, F)
print(f'PASS: exact real cyclic trace identity ({len(F)} nonzero classes)')
for name,M in [('G',G),('SGS',GB),('H',H),('K',K)]:
    assert all(M[i][j]==M[j][i] for i,j in product(range(len(M)),repeat=2))
    minors = [det([row[:k] for row in M[:k]]) for k in range(1,len(M)+1)]
    assert all(d>0 and d.denominator==1 for d in minors)
    print(name,'positive leading principal minors:',*[int(d) for d in minors])
print('PASS: all four Gram matrices strictly positive definite')
