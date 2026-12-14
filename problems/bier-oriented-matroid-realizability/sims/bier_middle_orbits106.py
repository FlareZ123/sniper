#!/usr/bin/env python3
"""Exact number of middle-layer Bier sphere types via Burnside and cycle types.

For n>=6, r=floor(n/2). No enumeration of 2^binom(n,r) families.
The mathematical justification is in the Agent106 companion manuscript.
"""
from collections import Counter
from math import gcd,lcm,factorial,comb,prod
import argparse
import itertools as it


def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for k in range(lo,n+1):
            for tail in partitions(n-k,k):
                yield (k,)+tail


def centralizer(lam):
    return prod(k**m*factorial(m) for k,m in Counter(lam).items())


def power_cycles(lam,k):
    return [d//gcd(d,k) for d in lam for _ in range(gcd(d,k))]


def fixed_subsets(cycles,r):
    a=[1]+[0]*r
    for d in cycles:
        for j in range(r,d-1,-1):
            a[j]+=a[j-d]
    return a[r]


def orbit_count(lam,r,dual=False):
    """Number of cycles on r-subsets for pi, or pi composed with complement."""
    L=lcm(*lam,2) if dual else lcm(*lam)
    t=0
    for k in range(L):
        cs=power_cycles(lam,k)
        if dual and k%2:
            t+=0 if any(d%2 for d in cs) else 2**len(cs)
        else:
            t+=fixed_subsets(cs,r)
    assert t%L==0
    return t//L


def fixed_families(lam,r,dual=False):
    # An odd subset cycle exists iff pi has only even cycles (see manuscript).
    if dual and all(d%2==0 for d in lam):
        return 0
    return 1<<orbit_count(lam,r,dual)


def count_types(n):
    assert n>=6
    r=n//2
    fact=factorial(n)
    den=fact*(2 if n%2==0 else 1)
    s=0
    for lam in partitions(n):
        mult=fact//centralizer(lam)
        s+=mult*fixed_families(lam,r)
        if n%2==0:
            s+=mult*fixed_families(lam,r,True)
    assert s%den==0
    return s//den


def explicit_cycles(lam,r,dual=False):
    n=sum(lam); perm=list(range(n));i=0
    for d in lam:
        for j in range(d):perm[i+j]=i+(j+1)%d
        i+=d
    U=set(sum(1<<i for i in S) for S in it.combinations(range(n),r))
    sizes=[]
    while U:
        s=next(iter(U)); t=s;k=0
        while t in U:
            U.remove(t);k+=1
            if dual:t^=(1<<n)-1
            t=sum(1<<perm[j] for j in range(n) if t>>j&1)
        assert t==s
        sizes.append(k)
    return sizes


def selftest():
    total=0
    for n in range(2,11):
        r=n//2
        for lam in partitions(n):
            for dual in ([False,True] if n%2==0 else [False]):
                sizes=explicit_cycles(lam,r,dual)
                assert orbit_count(lam,r,dual)==len(sizes)
                if dual:
                    assert fixed_families(lam,r,dual)==(0 if any(k%2 for k in sizes) else 1<<len(sizes))
                total+=1
    print('PASS:',total,'cycle-type comparisons against explicit subset permutations')


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('n',nargs='*',type=int,default=[6,7,8,9,10])
    p.add_argument('--selftest',action='store_true')
    a=p.parse_args()
    if a.selftest:selftest()
    for n in a.n:
        b=count_types(n)
        if b.bit_length()<500:
            print('n=',n,'middle subsets=',comb(n,n//2),'types=',b)
        else:
            print('n=',n,'middle subsets=',comb(n,n//2),'exact count bit length=',b.bit_length())


if __name__=='__main__':main()
