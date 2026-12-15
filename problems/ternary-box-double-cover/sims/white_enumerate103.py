#!/usr/bin/env python3
"""Exact labelled ternary skeleton counts via canonical primitive gluing trees.
The normalized counts include the zero word, not orbits under symmetries.
Uses integers only. See canonical-gluing-enumeration-agent103.md for proof.
"""
from itertools import permutations, product
from math import comb, factorial

def primitive_types(d):
    """(port count, number of primitive word sets containing the zero word)."""
    if d == 1:
        yield 3, 1
    if d == 3:
        yield 6, 8
    if d >= 4:
        yield 2*d, 2**(d-1)*factorial(d)
    if d == 4:
        yield 9, 8

def conv(a, b, n):
    return [sum(comb(k,i)*a[i]*b[k-i] for i in range(k+1)) for k in range(n+1)]

def power(a,p,n):
    b=[1]+[0]*n
    while p:
        if p & 1:
            b=conv(b,a,n)
        p//=2
        if p:
            a=conv(a,a,n)
    return b

def active_counts(nmax):
    # u[0]=1 denotes an unused child slot, not a dimension-zero skeleton.
    u=[1]+[0]*nmax
    for n in range(1,nmax+1):
        u[n]=sum(comb(n,d)*q*power(u,s-1,n-d)[n-d]
                 for d in range(1,n+1) for s,q in primitive_types(d))
    return [0]+u[1:]

def ambient_counts(active):
    return [sum(comb(n,m)*active[m] for m in range(1,n+1))
            for n in range(len(active))]

def caterpillar(d):
    return tuple(tuple(2 if i==k else (int(i<k)^s) for i in range(d))
                 for k in range(d) for s in range(2))

def simplex():
    return tuple((a,b,(a+b)%3,(a+2*b)%3) for a,b in product(range(3),repeat=2))

def normalized_orbits(seed):
    """Directly compute all distinct labelled word sets containing zero.
    Each preimage of zero is a port; choose each of the 2 relabelings per
    coordinate taking its symbol to zero, then each coordinate permutation.
    """
    d=len(seed[0]); out=set()
    for port in seed:
        options=[tuple(p for p in permutations(range(3)) if p[c]==0) for c in port]
        for maps in product(*options):
            t=[tuple(maps[i][w[i]] for i in range(d)) for w in seed]
            for perm in permutations(range(d)):
                out.add(tuple(sorted(tuple(w[i] for i in perm) for w in t)))
    return out

def direct_orbit_check():
    for d,seed,expect in [(1,((0,),(1,),(2,)),1),
                          (3,caterpillar(3),8),
                          (4,caterpillar(4),192),
                          (5,caterpillar(5),1920),
                          (4,simplex(),8)]:
        orbit=normalized_orbits(seed)
        assert len(orbit)==expect,(d,len(seed),len(orbit),expect)
        # Every coordinate pair in a primitive is non-cross.
        for i in range(d):
            for j in range(i+1,d):
                assert all(any(w[i]!=a and w[j]!=b for w in seed)
                           for a,b in product(range(3),repeat=2))
    print('primitive normalized orbit checks: PASS')

if __name__ == '__main__':
    import argparse
    p=argparse.ArgumentParser()
    p.add_argument('-n',type=int,default=12)
    p.add_argument('--skip-orbits',action='store_true')
    args=p.parse_args()
    if not args.skip_orbits:
        direct_orbit_check()
    a=active_counts(args.n)
    b=ambient_counts(a)
    # Independently existing exhaustive all-dimensional-label census
    # in exact-gluing-and-d7-agent72.md and elementary d=1,2 counts.
    expected={1:1,2:6,3:53,4:940,5:25985,6:885026,7:34765381}
    for n in range(1,min(7,args.n)+1):
        assert b[n]==expected[n],(n,b[n],expected[n])
    print('dimension  active-with-zero  ambient-with-zero')
    for n in range(1,args.n+1):
        print(n,a[n],b[n])
