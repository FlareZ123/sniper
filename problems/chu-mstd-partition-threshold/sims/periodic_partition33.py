#!/usr/bin/env python3
"""Exact certificates and constructive ingredients for R(k)=8k+O(log k).
All arithmetic is integral.  Large Cartesian product classes are represented
symbolically, not expanded at the deliberately enormous absolute constant B.
"""
from itertools import product
from collections import Counter
from random import Random

H = (0, 2, 3, 4, 7, 11, 12, 14)
p = 73
SCALES = (1, 2, 4, 8, 16, 32, -36, -18, -9)
TEMPLATES = tuple(tuple(sorted(d*(32+h) - p*(min(d*(32+a) for a in H)//p)
                               for h in H)) for d in SCALES)
OWNER = {x % p: (row, x) for row in TEMPLATES for x in row}
P = (0, 1, 2, 4, 7, 8, 9, 13, 15, 16)
Q = (3, 5, 6, 10, 11, 12, 14, 17, 18, 19)
COLORS = (P, Q, tuple(20+x for x in P), tuple(20+x for x in Q))
s = 500
B = 40**s
C = 4**s


def sd(A):
    return len({a+b for a in A for b in A}), len({a-b for a in A for b in A})


def one_level_count(n):
    return sum(max(0, 1+(n-1-max(row))//p) for row in TEMPLATES)


def one_level_deficit(n):
    return n-(n+p-1)//p-8*one_level_count(n)


def residual(n):
    assert n >= 1
    U = set()
    step = 1
    span = max(max(row)-min(row) for row in TEMPLATES)
    while n > 1:
        # If its unique global tile crosses either boundary, the point
        # lies within span of that boundary. Inspect just those points.
        for x in set(range(min(n, span))) | set(range(max(0,n-span), n)):
            if x % p:
                row, y = OWNER[x % p]
                shift = x-y
                if min(row)+shift < 0 or max(row)+shift >= n:
                    U.add(step*x)
        n = (n+p-1)//p
        step *= p
    U.add(0)
    return U


def tiles(n, step=1):
    """Stream the disjoint affine eight-point tiles in [0,n)."""
    while n > 1:
        for row in TEMPLATES:
            for i in range(max(0,1+(n-1-max(row))//p)):
                yield tuple(step*(x+p*i) for x in row)
        n = (n+p-1)//p
        step *= p


def ceil_log_p(n):
    j, a = 0, 1
    while a < n:
        a *= p
        j += 1
    return j


def floor_log_p(n):
    j, a = 0, 1
    while a*p <= n:
        a *= p
        j += 1
    return j


def halves(U, n):
    cut = (n+1)//2
    return ({x for x in U if x < cut}, {x for x in U if x >= cut})


def endpoint_witnesses(n):
    t = floor_log_p(n)
    left, right = [], []
    for j in range(max(0,t-1)):
        a = p**j
        nj = (n+a-1)//a
        assert nj >= p*p
        # min(row) = 23 modulo 73; choose min of a crossing right row.
        z = nj-2*p + ((23-(nj-2*p)) % p)
        assert nj-2*p <= z <= nj-p-1
        left.append(22*a)
        right.append(z*a)
    return left, right


def digit_color(word):
    return {sum(x*40**j for j,x in enumerate(xs)) for xs in product(*(COLORS[c] for c in word))}


def verify():
    assert len(OWNER) == 72 and set(OWNER) == set(range(1,73))
    assert Counter(x%p for row in TEMPLATES for x in row) == Counter(range(1,73))
    assert all(sd(row)==(26,25) for row in TEMPLATES)
    assert all(1<=min(row)<73 for row in TEMPLATES)
    assert sum(max(row)//p for row in TEMPLATES) == 26
    assert max(one_level_deficit(73*100+r) for r in range(73)) == 210
    assert all(0<=one_level_deficit(n)<=210 for n in range(1,73*10+1))
    assert set(P).isdisjoint(Q) and set(P)|set(Q)==set(range(20))
    assert sd(P)==sd(Q)==(32,31)
    assert 32**s > 500000*31**s
    for n in [1,2]:
        classes = [digit_color(w) for w in product(range(4),repeat=n)]
        assert sum(map(len,classes)) == 40**n
        assert len(set.union(*classes)) == 40**n
        assert all(sd(a)==(32**n,31**n) for a in classes)
    for n in list(range(1,350))+[5329,5330,10000,50001]:
        U = residual(n)
        used = set()
        for row in tiles(n):
            assert len(row)==8 and all(0<=x<n for x in row)
            assert not used.intersection(row)
            used.update(row)
        assert not used.intersection(U)
        assert len(used)+len(U)==n
    rng = Random(3333)
    sizes = list(range(1,450))+[73**j+d for j in range(1,10) for d in [-1,0,1,13,72]]
    sizes += [rng.randrange(1,73**8) for _ in range(40)]
    for n in sizes:
        U = residual(n)
        assert len(U)<=1+210*ceil_log_p(n)
        lo,hi = halves(U,n)
        l,r = endpoint_witnesses(n)
        assert set(l)<=lo and set(r)<=hi
        for W in [l,r]:
            assert len({a+b for a in W for b in W}) == len(W)*(len(W)+1)//2
        for A in [lo,hi]:
            if A:
                assert 2*(max(A)-min(A))<n
                # The exact counts are small, since U is O(log n).
                if n < 1000 or n in [73**2, 73**3, 73**4]:
                    S,D = sd(A)
                    assert 500000*S>=D
                else:
                    t=floor_log_p(n)
                    assert 500000*max(1,t*(t-1)//2)>=len(A)**2
    # Directly check the product-count identity in cases small enough to expand.
    for m in [1,2,3,7,17,73,100,207]:
        for U in halves(residual(m),m):
            if not U: continue
            for T in COLORS:
                S,D = sd(T); a,b = sd(U)
                assert sd({m*t+u for t in T for u in U}) == (S*a,D*b)
    # Symbolic class counts at the actual fixed constant B.
    for m in [1,2,73,73**8+27]:
        U = residual(m)
        e = sum(bool(a) for a in halves(U,m))
        K = B*(m-len(U))//8+C*e
        assert K>=2 and 8*K <= B*m
    print('PASS: 72 nonzero residues, maximum single-level deficit 210, 353 exact tile packings,',len(sizes),'residual bound/endpoint certificates; strong product partition and symbolic B verified.')

if __name__ == '__main__':
    verify()
