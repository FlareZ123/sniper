#!/usr/bin/env python3
"""Exact checks of the projective-geometry subdivision formula.

Enumerates every nontrivial ordered partition at ranks 2,3,4; checks
some deterministic samples at ranks 5,6. The proof does not depend on these.
"""
from math import gcd
from random import Random


def data(r):
    n = (1 << r) - 1
    k = 1 << (r-1)
    A = [[((u & v).bit_count() & 1)
          for v in range(1,n+1)] for u in range(1,n+1)]
    assert all(sum(row) == k for row in A)
    assert all(sum(a*b for a,b in zip(A[i],A[j])) == (k if i == j else k//2)
               for i in range(n) for j in range(n))
    return n,k,A


def verify(P,n,k,A):
    h = [sum(2*A[u][v]-1 for u in P) for v in range(n)]
    a = min(h)
    g = k
    for t in h:
        g = gcd(g,t-a)
    D = k//g
    c = k-D*a
    x = [(c+D*t)//k for t in h]
    assert all((c+D*t)%k==0 for t in h)
    assert min(x)==1
    assert all(sum(a*b for a,b in zip(row,x))==c+D*(u in P)
               for u,row in enumerate(A))
    assert c>=k
    assert sum(x)==n+(D*(len(P)-n*min(h)))//k
    if k>=4: assert sum(x)<=k*k
    return sum(x),D


def main():
    rng=Random(20261210)
    for r in range(2,7):
        n,k,A=data(r)
        if r<=4:
            partitions=(frozenset(i for i in range(n) if (mask>>i)&1)
                        for mask in range(1,(1<<n)-1))
        else:
            partitions=(frozenset(rng.sample(range(n),rng.randrange(1,n)))
                        for _ in range(1000))
        largest=0; gap=0; count=0
        for P in partitions:
            size,D=verify(P,n,k,A)
            largest=max(largest,size);gap=max(gap,D);count+=1
        # sharp ordered partition P=(nonzero hyperplane) union {one outside}
        if r>=3:
            P=frozenset([u-1 for u in range(1,n+1) if not(u&1)]+[0])
            assert verify(P,n,k,A)==(k*k,k//2)
        if r<=4:
            assert largest==(5 if r==2 else k*k)
        print(f'r={r}: partitions={count}; max observed optimal order={largest}; max gap={gap}')

if __name__=='__main__':main()
