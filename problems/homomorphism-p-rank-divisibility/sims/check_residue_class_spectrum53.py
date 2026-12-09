#!/usr/bin/env python3
"""Check the two scalar-kernel generators and residue-class gcd reduction."""
from itertools import combinations
from math import gcd, prod, factorial
from functools import lru_cache


def subsets(s):
    t=s
    while True:
        yield t
        if not t:return
        t=(t-1)&s


@lru_cache(None)
def partitions(s):
    if not s:return ((),)
    b=s&-s
    return tuple((b|t,)+p for t in subsets(s^b) for p in partitions(s^b^t))


def logtop(n,coeff):
    return sum((-1)**(len(p)-1)*factorial(len(p)-1)*prod(coeff[b] for b in p)
               for p in partitions((1<<n)-1))


def factors(m):
    p=2
    while m>1:
        if m%p==0:
            a=0
            while m%p==0:m//=p;a+=1
            yield p,a
        p+=1


def valuation(x,p,k):
    for i in range(k):
        if x%p:return i
        x//=p
    return k


if __name__=='__main__':
    scalar=tree=gc=0
    for n in range(2,8):
        # Path and star, which need not have the same individual profiles.
        trees=[[(i,i+1) for i in range(n-1)],[(0,i) for i in range(1,n)]]
        for s in range(2,17):
            c={t:s for t in range(1,1<<n)}
            a=logtop(n,c)
            assert (a//(s-1))%(s-1)==(-1)**(n+1)%(s-1)
            assert a%(s-1)==0
            scalar+=1
            for E in trees:
                c={t:s**sum(bool(t&((1<<i)|(1<<j))) for i,j in E)
                   for t in range(1,1<<n)}
                b=logtop(n,c)
                assert b==(s*(1-s))**(n-1)
                tree+=1
    # Every collection of permitted residues, including the empty set.
    # For larger unit groups sample deterministic nested and pair sets.
    for M in range(2,41):
        U=[a for a in range(1,M) if gcd(a,M)==1]
        if len(U)<=8:
            Rsets=[tuple(U[i] for i in range(len(U)) if mask>>i&1)
                   for mask in range(1<<len(U))]
        else:
            Rsets=[(),tuple(U)]+list(combinations(U,2))+[(a,) for a in U]
        for R in Rsets:
            D=gcd(M,*[r-1 for r in R])
            for n in range(2,6):
                vals=[]
                for r in R:
                    vals.extend([logtop(n,{t:r for t in range(1,1<<n)}),
                                 (r*(1-r))**(n-1)])
                assert gcd(M,*vals)==D
                # Adding any family of source-prime-only weights gives
                # exactly the gcd with D, not with M.
                for weights in [[],[2],[4,6],[9,15],[1]]:
                    assert gcd(M,*vals,*weights)==gcd(D,*weights)
                    gc+=1
    print('shared scalar, edge tree, residue-ideal tests:',scalar,tree,gc,'PASS')
