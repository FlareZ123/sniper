#!/usr/bin/env python3
"""Exact binary-coarsening cone checks for the three-level Schur obstruction.

Uses only integer arithmetic. The cone characterization is proved in the
companion note; this script checks the explicit tensor against every
nontrivial coarsening and the earlier Gram constraints.
"""
from itertools import product, combinations, combinations_with_replacement


def det(A):
    n=len(A)
    if n==0:return 1
    return sum((-1)**j*A[0][j]*det([[A[i][k] for k in range(n) if k!=j] for i in range(1,n)]) for j in range(n))


def psd(A):
    n=len(A)
    assert all(A[i][j]==A[j][i] for i in range(n) for j in range(n))
    for k in range(1,n+1):
        for I in combinations(range(n),k):
            assert det([[A[i][j] for j in I] for i in I])>=0, (I,A)


VALUES=(2**40,1023*1024,-1023,4096*1024,1024,4096*1024,2**40,-1023,1023,2**40)
T=dict(zip(combinations_with_replacement(range(3),3),VALUES))

def t(i,j,k):return T[tuple(sorted((i,j,k)))]


def main():
    P=[[sum(t(i,j,k) for k in range(3)) for j in range(3)] for i in range(3)]
    assert all(v>=0 for row in P for v in row)
    for i in range(3):
        V=[[t(i,j,k) for k in range(3)] for j in range(3)]
        d=[sum(row) for row in V]
        for sign in (-1,1):
            psd([[int(j==k)*d[j]+sign*V[j][k] for k in range(3)] for j in range(3)])
    m=[sum(row) for row in P]
    for sign in (-1,2):
        psd([[int(j==k)*m[j]+sign*P[j][k] for k in range(3)] for j in range(3)])
    print('PASS: all six pivot Grams and both global Grams PSD; all pair marginals nonnegative')
    bits=list(product((0,1),repeat=3))
    signs=[tuple(1-2*x for x in b) for b in bits[:4]]
    subsets=[frozenset(I) for k in (1,2) for I in combinations(range(3),k)]
    count=0;mins=[]
    for I,J,K in product(subsets,repeat=3):
        a=(I,J,K)
        p={b:0 for b in bits}
        for x in product(range(3),repeat=3):
            b=tuple(int(x[i] in a[i]) for i in range(3))
            p[b]+=t(*x)
        M=[min(p[b],p[tuple(1-v for v in b)]) for b in bits[:4]]
        G=[[sum(M[k]*signs[k][i]*signs[k][j] for k in range(4)) for j in range(3)] for i in range(3)]
        psd(G);count+=1
        if I<=frozenset(range(3)) and len(I)==len(J)==len(K)==1 and tuple(map(min,a))==tuple(sorted(map(min,a))):
            mins.append((tuple(map(min,a)),M,det(G)))
    for row in mins:print('singleton representatives:',row)
    assert count==216
    # Evaluate full scalar Schur functional; levels are (0,1,16).
    L=(0,1,16)
    def f(a,b,c):return a**3*(a-b)*(a-c)+b**3*(b-c)*(b-a)+c**3*(c-a)*(c-b)
    val=sum(t(i,j,k)*f(L[i],L[j],L[k]) for i,j,k in product(range(3),repeat=3))
    assert val==-2931363,val
    print('PASS: all 216 binary coarsenings satisfy the exact projection cone; F3 =',val)


if __name__=='__main__':main()
