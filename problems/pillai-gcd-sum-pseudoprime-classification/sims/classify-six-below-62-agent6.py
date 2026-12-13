#!/usr/bin/env python3
"""Exhaustive k=6 Pillai pseudoprime search for c<62, with Lucas certificates.
Requires Python 3.9+ and SymPy (factorization proposals only). Run without -O.
Every accepted prime factorization is checked by exact products and recursive
Lucas primality witnesses; every prefix prime comes from an exact sieve.
The mod-8 lemma in the accompanying proof excludes c=62. The code deliberately
uses the weaker mod-4 filter at odd prefixes and checks every even c<62.
"""
from bisect import bisect_left, bisect_right
from collections import Counter
from functools import lru_cache
from itertools import product
from math import gcd, isqrt, prod
from multiprocessing import Pool
import argparse
import sympy

LIMIT = 100_000

def sieve(n):
    a = bytearray(b'\x01')*(n+1)
    a[:2] = b'\x00\x00'
    for p in range(2, isqrt(n)+1):
        if a[p]:
            a[p*p:n+1:p] = b'\x00'*((n-p*p)//p+1)
    return a, [p for p in range(2,n+1) if a[p]]

IS_PRIME, PRIMES = sieve(LIMIT)

@lru_cache(maxsize=200_000)
def certified_factor(n):
    """Return the complete prime factorization, or abort if not certified."""
    assert n >= 1
    if n == 1:
        return ()
    factors = tuple(sorted((int(p), int(e)) for p,e in sympy.factorint(n).items()))
    assert all(p>=2 and e>=1 for p,e in factors)
    assert prod(p**e for p,e in factors) == n
    for p,_ in factors:
        certify_prime(p)
    return factors

@lru_cache(maxsize=200_000)
def certify_prime(p):
    if p <= LIMIT:
        assert p >= 2 and IS_PRIME[p], ('composite factor',p)
        return
    # Lucas' theorem: exact factorization of p-1, and a single a whose
    # order is p-1 in (Z/pZ)^*. This implies p is prime, without assuming it.
    fs = certified_factor(p-1)
    for a in range(2,p):
        if pow(a,p-1,p) == 1 and all(gcd(pow(a,(p-1)//q,p)-1,p)==1 for q,_ in fs):
            return
        assert pow(a,p-1,p)==1, ('composite factor',p,a)
    raise AssertionError(('no Lucas witness',p))


def prime(n):
    if n<2:
        return False
    if n<=LIMIT:
        return bool(IS_PRIME[n])
    return certified_factor(n) == ((n,1),)


def make_leaves(c):
    stats=Counter(); leaves=[]
    def visit(A,B,ps,m):
        D=(1<<m)*B-c*A
        if D<=0:
            return
        stats[m]+=1
        if m==2:
            K=4*B*B-D*(B+1)
            if K>0 and max(1,D*(ps[-1]+1)-2*B)<=isqrt(K):
                assert K%4==0 and D%2==0
                leaves.append((c,A,B,D,K,ps))
            return
        hi=(m*(1<<(m-1))*B-1)//D
        lo=max(ps[-1]+1 if ps else 2, ((1<<(m-1))*B)//D+1)
        if hi<lo:
            return
        assert hi<=LIMIT, ('prefix bound exceeds sieve',c,ps,hi)
        for p in PRIMES[bisect_left(PRIMES,lo):bisect_right(PRIMES,hi)]:
            if B*(2*p-1)**m>=c*A*p**m:
                break
            if (not ps and p!=2 and c%4!=2) or B%p==0 or gcd(A,2*p-1)>1:
                continue
            visit(A*p,B*(2*p-1),ps+(p,),m-1)
    visit(1,1,(),6)
    return leaves,stats


def solve_leaf(leaf):
    c,A,B,D,K,ps=leaf
    # d and K/d are both even because D even and 2B even.
    E=D//2; H=K//4
    lo=max(1,E*(ps[-1]+1)-B)
    hi=isqrt(H)
    if hi*hi==H:
        hi-=1  # strict p<q
    if lo>hi:
        return ()
    fs=certified_factor(H)
    out=[]
    for powers in product(*(tuple(p**i for i in range(e+1)) for p,e in fs)):
        d=prod(powers)
        if not lo<=d<=hi or (d+B)%E:
            continue
        d2=H//d
        if (d2+B)%E:
            continue
        p=(d+B)//E; q=(d2+B)//E
        if not ps[-1]<p<q or not prime(p) or not prime(q):
            continue
        n=A*p*q
        assert c*n==B*(2*p-1)*(2*q-1)+1
        out.append((n,c,ps+(p,q)))
    return tuple(out)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--jobs',type=int,default=1);args=ap.parse_args()
    all_leaves=[];counts={};solutions=[]
    for c in range(2,62,2):
        leaves,stats=make_leaves(c)
        all_leaves.extend(leaves);counts[c]=len(leaves)
        if leaves: print('quotient',c,'leaves',len(leaves),'max_K',max(x[4] for x in leaves),flush=True)
    print('total',len(all_leaves),'max_K',max(x[4] for x in all_leaves),flush=True)
    with Pool(args.jobs) as pool:
        for i,result in enumerate(pool.imap_unordered(solve_leaf,all_leaves,chunksize=20),1):
            solutions.extend(result)
            if result: print('solution',result,flush=True)
            if i%5000==0:print('checked',i,flush=True)
    print('solutions',sorted(solutions),flush=True)
    assert len(all_leaves)==28053
    assert sorted(solutions)==[(8193613126657808805087106,46,(2,13,151,34649,64783,929765438293))]
    print('PASS: all',len(all_leaves),'last-pair equations checked',flush=True)

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions must be enabled')
    main()
