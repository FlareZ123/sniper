#!/usr/bin/env python3
"""Exact Schur-complement certificate for signed unbalanced precision cycles."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random


def construct(edges):
    n=len(edges)
    if n==3:
        a,b,c=edges
        J=[[a*c/b,a,c],[a,a*b/c,b],[c,b,b*c/a]]
        N=[[-a/J[0][0],-c/J[0][0]],[Q(1),Q(0)],[Q(0),Q(1)]]
        return J,N
    # Vertex 0 has neighbors 1,n-1. Pivot 1 and replace path by Schur edge.
    v=[edges[0]]+[Q(0)]*(n-3)+[edges[-1]]
    K,M=construct(edges[1:-1]+[-v[0]*v[-1]])
    J=[[Q(1)]+v]+[[v[i]]+[K[i][j]+v[i]*v[j] for j in range(n-1)] for i in range(n-1)]
    N=[[-sum(v[i]*M[i][k] for i in range(n-1)) for k in range(2)]]+M
    return J,N


def exact_psd_rank(A):
    A=[r[:] for r in A];rank=0
    for k in range(len(A)):
        p=A[k][k]
        assert p>=0
        if p==0:
            assert all(A[k][j]==0 for j in range(k+1,len(A)))
            continue
        rank+=1
        for i in range(k+1,len(A)):
            for j in range(k+1,len(A)):
                A[i][j]-=A[i][k]*A[k][j]/p
    return rank


def check(edges):
    n=len(edges);J,N=construct(edges)
    for i,j in combinations(range(n),2):
        expected=edges[i] if j==i+1 else edges[-1] if (i,j)==(0,n-1) else 0
        assert J[i][j]==J[j][i]==expected
    assert exact_psd_rank(J)==n-2
    assert all(sum(J[i][j]*N[j][k] for j in range(n))==0 for i in range(n) for k in range(2))
    a,b,c=(sum(r[i]*r[j] for r in N) for i,j in [(0,0),(0,1),(1,1)])
    det=a*c-b*b;assert det>0
    def P(i,j):
        x,y=N[i];z,w=N[j]
        return (c*x*z-b*(x*w+y*z)+a*y*w)/det
    pairs=[]
    for i,j in combinations(range(n),2):
        u,v,w=P(i,i),P(j,j),P(i,j)
        D=u*v-w*w
        if w and D>0:
            assert all(t*t-(u+v)*t+D!=0 for t in (0,u,v,u+v))
            pairs.append((i,j))
    assert pairs


def main():
    rng=Random(20261203);count=0
    for n in range(3,13):
        for trial in range(20):
            edges=[-Q(rng.randint(1,7),rng.randint(1,7)) for _ in range(n-1)]+[Q(rng.randint(1,7),rng.randint(1,7))]
            check(edges);count+=1
    print(f'PASS {count} unbalanced rational cycles, dimensions 3..12: exact off-diagonals, PSD rank n-2, kernel and spectral obstruction.')

if __name__=='__main__':main()
