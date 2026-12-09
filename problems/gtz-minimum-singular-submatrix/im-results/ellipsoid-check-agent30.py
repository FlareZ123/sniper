#!/usr/bin/env python3
"""Exact rational regression for the rank-three ellipsoid obstruction."""
from fractions import Fraction as F
from itertools import combinations
from random import Random

TRIPLES = list(combinations(range(6), 3))

def dot(x, y):
    return sum(a*b for a,b in zip(x,y))

def matvec(A, x):
    return [dot(row,x) for row in A]

def rref(A, ncols):
    A = [[F(x) for x in row] for row in A]
    pivots = []
    for c in range(ncols):
        r = len(pivots)
        q = next((q for q in range(r,len(A)) if A[q][c]), None)
        if q is None:
            continue
        A[r], A[q] = A[q], A[r]
        v = A[r][c]
        A[r] = [x/v for x in A[r]]
        for q in range(len(A)):
            if q != r and A[q][c]:
                v = A[q][c]
                A[q] = [x-v*y for x,y in zip(A[q],A[r])]
        pivots.append(c)
    return A,pivots

def solve(A,b):
    n=len(A)
    R,p=rref([list(row)+[v] for row,v in zip(A,b)],n)
    return [row[-1] for row in R] if len(p)==n else None

def inverse(A):
    n=len(A)
    R,p=rref([list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(A)],n)
    if len(p)!=n:
        return None
    return [row[n:] for row in R]

def null_basis(A):
    R,p=rref(A,len(A[0]))
    free=[j for j in range(len(A[0])) if j not in p]
    N=[[F(0) for _ in free] for _ in range(len(A[0]))]
    for k,j in enumerate(free):
        N[j][k]=F(1)
        for i,c in enumerate(p):
            N[c][k]=-R[i][j]
    return N

def outer_coeff(x):
    p,q,r=x
    return [p*p,q*q,r*r,2*p*q,2*p*r,2*q*r]

def quadratic_fit(W,b):
    s=solve([outer_coeff(x) for x in W],b)
    if s is None:
        return None
    return [[s[0],s[3],s[4]],[s[3],s[1],s[5]],[s[4],s[5],s[2]]]

def det(A):
    if len(A)==1:
        return A[0][0]
    return sum((-1)**j*A[0][j]*det([row[:j]+row[j+1:] for row in A[1:]]) for j in range(len(A)))

def sub(A,J):
    return [[A[i][j] for j in J] for i in J]

def pd(A):
    return A is not None and all(det(sub(A,range(i)))>0 for i in range(1,len(A)+1))

def psd(A):
    return all(det(sub(A,J))>=0 for r in range(1,len(A)+1) for J in combinations(range(len(A)),r))

def cov(W,a):
    return [[sum(t*x[i]*x[j] for t,x in zip(a,W)) for j in range(3)] for i in range(3)]

def classify(W,a):
    C=cov(W,a)
    if not pd(C):
        return None
    H=quadratic_fit(W,[1]*6)
    N=null_basis([[a[i]*W[i][j] for i in range(6)] for j in range(3)])
    K=quadratic_fit(N,[(1-t)/t for t in a])
    return C,H,N,K

def witness(W,a,C):
    for J in TRIPLES:
        S=cov([W[i] for i in J],[1]*3)
        if psd([[S[i][j]-C[i][j] for j in range(3)] for i in range(3)]):
            return J
    return None

def basic_survivor(W,a,C,N):
    Ci=inverse(C)
    ell=[t*dot(x,matvec(Ci,x)) for t,x in zip(a,W)]
    b=[t*t/(1-t) for t in a]
    Di=inverse(cov(N,b))
    dual=[t*dot(x,matvec(Di,x)) for t,x in zip(b,N)]
    return all(t<l<(2+t)/3 for t,l in zip(a,ell)) and all(t<l<(2+t)/3 for t,l in zip(a,dual))

def main():
    rng=Random(20261201)
    counts=[0]*4
    example=None
    for trial in range(2500):
        W=[[rng.randint(-4,4) for _ in range(3)] for _ in range(6)]
        raw=[rng.randint(1,8) for _ in range(6)]
        a=[F(t,sum(raw)) for t in raw]
        r=classify(W,a)
        if r is None:
            continue
        C,H,N,K=r
        p,q=pd(H),pd(K)
        counts[0]+=1
        counts[1]+=not p
        counts[2]+=not q
        counts[3]+=not(p and q)
        if not(p and q):
            J=witness(W,a,C)
            assert J is not None,(W,a,H,K)
            if example is None and H is not None and K is not None and basic_survivor(W,a,C,N):
                example=(W,raw,J,H,K)
    print('full-rank, primal rejected, dual rejected, either rejected:',counts)
    print('example surviving both basic leverage tests:',example)
    assert example is not None

if __name__=='__main__':
    main()
