#!/usr/bin/env python3
"""Exact diagnostics for the acyclic-port block theorem (not graph enumeration).

Python 3 standard library only. Fixed seed. Every determinant and solve is exact.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import lcm, prod
from random import Random


def fib(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def partition_bound(b, k):
    if k == 0:
        assert b == 0
        return 1
    assert 1 <= k <= b
    return 2 ** (b-k) if b < 2*k else 2 ** (k-1)*fib(b-2*k+3)


def exact(A, rhs):
    """Return determinant magnitude and solution denominator, or (0,0)."""
    n = len(A)
    a = [[Q(v) for v in row]+[Q(rhs[i])] for i, row in enumerate(A)]
    det = Q(1)
    for i in range(n):
        j = next((j for j in range(i,n) if a[j][i]), None)
        if j is None:
            return 0, 0
        a[i], a[j] = a[j], a[i]
        v = a[i][i]
        det *= v
        a[i] = [x/v for x in a[i]]
        for j in range(n):
            if j != i and a[j][i]:
                v = a[j][i]
                a[j] = [x-v*y for x,y in zip(a[j],a[i])]
    assert det.denominator == 1
    return abs(det.numerator), lcm(*(r[-1].denominator for r in a))


def diagnose(A, special):
    n = len(A)
    options = [[i for i in range(n) if A[i][j]] for j in range(n)]

    @lru_cache(None)
    def per(mask):
        j = mask.bit_count()
        return 1 if j == n else sum(per(mask | 1<<i)
            for i in options[j] if not mask>>i&1)

    p = per(0)
    b = n-len(special)
    assert p <= fib(b+1)
    if not p:
        return 0, 0, 0
    match = []
    mask = 0
    for j in range(n):
        i = next(i for i in options[j] if not mask>>i&1 and per(mask|1<<i))
        match.append(i)
        mask |= 1<<i
    inv = {i:j for j,i in enumerate(match)}
    reach = [set([j]+[inv[i] for i in options[j]]) for j in range(n)]
    for k in range(n):
        for j in range(n):
            if k in reach[j]:
                reach[j] |= reach[k]
    blocks = []
    unseen = set(range(n))
    while unseen:
        j = min(unseen)
        block = sorted(k for k in reach[j] if j in reach[k])
        blocks.append(block)
        unseen.difference_update(block)
    owner = {j:i for i,B in enumerate(blocks) for j in B}
    bs = [sum(match[j] not in special for j in B) for B in blocks]
    assert sum(bs) == b
    bound = prod(fib(x+1) for x in bs)
    k = sum(x>0 for x in bs)
    assert p <= bound <= partition_bound(b,k)
    if k >= 2:
        assert bound < fib(b+1)
    if k >= 2 and b >= 3:
        assert bound <= 2*fib(b-1)
    rhs = [1+(i%3) for i in range(n)]
    det, denom = exact(A,rhs)
    ds = [exact([[A[match[i]][j] for j in B] for i in B],[0]*len(B))[0]
          for B in blocks]
    assert det == prod(ds) and all(d <= fib(x+1) for d,x in zip(ds,bs))
    if det:
        pred = [set() for _ in blocks]
        for j in range(n):
            for i in options[j]:
                u,v = owner[j],owner[inv[i]]
                if u != v:
                    pred[v].add(u)
        @lru_cache(None)
        def path_lcm(v):
            return ds[v]*lcm(*(path_lcm(u) for u in pred[v]))
        pathbound = lcm(*(path_lcm(v) for v in range(len(blocks))))
        assert pathbound % denom == 0 and det % pathbound == 0
    return 1, int(bool(det)), int(k>=2)


def random_system(rng,n):
    owners = [-1]*n
    caps = [0]*n
    for i in range(n):
        choices = [-1,-1]+[j for j in range(n) if caps[j]<2]
        j = rng.choice(choices)
        owners[i] = j
        if j>=0:
            caps[j] += 1
    special = {i for i,j in enumerate(owners) if j<0 and rng.random()<0.45}
    A = [[0]*n for _ in range(n)]
    for j in range(n):
        own = [i for i,u in enumerate(owners) if u==j]
        ordinary = [i for i,u in enumerate(owners) if i not in special and (u<0 or u>j)]
        if special and rng.random()<0.35:
            ext = [rng.choice(sorted(special))]
        else:
            ext = rng.sample(ordinary,rng.randint(0,min(2,len(ordinary))))
        for i in own+ext:
            A[i][j] = rng.choice([-1,1])
    return A,special


def sharp_block(b):
    # Source variable 0; each later variable owns one port; final anchor unowned.
    A = [[0]*b for _ in range(b)]
    for i in range(1,b):
        A[i-1][i] = -1
        A[i-1][i-1] = 1
        if i>=2:
            A[i-1][i-2] = 1
    A[-1][-1] = 1
    if b>=2:
        A[-1][-2] = 1
    return A


def compositions(b,k):
    if k==1:
        yield (b,)
    else:
        for a in range(1,b-k+2):
            for tail in compositions(b-a,k-1):
                yield (a,)+tail


def main():
    rng=Random(2026120205)
    totals=[0,0,0]
    for n in range(1,11):
        for _ in range(2000):
            values=diagnose(*random_system(rng,n))
            totals=[a+b for a,b in zip(totals,values)]
    checked=0
    for b in range(1,15):
        for k in range(1,b+1):
            assert max(prod(fib(x+1) for x in c) for c in compositions(b,k)) == partition_bound(b,k)
            checked+=1
    for b in range(1,21):
        A=sharp_block(b)
        assert exact(A,[0]*(b-1)+[1])==(fib(b+1),fib(b+1))
    print('random systems=20000, matching=%d, nonsingular=%d, positive-block splits=%d'%tuple(totals))
    print('partition maxima=%d; sharp signed blocks=20; all PASS'%checked)

if __name__=='__main__':
    main()
