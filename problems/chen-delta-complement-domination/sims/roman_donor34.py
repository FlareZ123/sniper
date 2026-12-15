#!/usr/bin/env python3
"""Independent exact regression for the donor-neighborhood correction.
No external libraries. Finite tests, not a proof of the unbounded theorem.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from random import Random


def subsets(mask):
    s = mask
    while True:
        yield s
        if s == 0:
            break
        s = (s - 1) & mask


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


@lru_cache(maxsize=200000)
def roman(adj, mask):
    # Exact minimization over the set T of vertices labeled 2.
    best = mask.bit_count()
    for t in subsets(mask):
        c = t
        for v in vertices(t):
            c |= adj[v]
        best = min(best, 2 * t.bit_count() + (mask & ~c).bit_count())
    return best


def graph(n, edges):
    a = [0] * n
    for u, v in edges:
        a[u] |= 1 << v
        a[v] |= 1 << u
    return tuple(a)


def flip(adj, blocks):
    b = list(adj)
    for m in blocks:
        for v in vertices(m):
            b[v] ^= m ^ (1 << v)
    return tuple(b)


def degree_blocks(adj):
    b = {}
    for v, a in enumerate(adj):
        d = a.bit_count()
        b[d] = b.get(d, 0) | 1 << v
    return tuple(b.values())


def partitions(n):
    if n == 0:
        yield ()
        return
    for p in partitions(n - 1):
        yield p + (1 << (n - 1),)
        for i in range(len(p)):
            yield p[:i] + (p[i] | 1 << (n - 1),) + p[i+1:]


def donor_bound(adj, blocks):
    n = len(adj)
    b = flip(adj, blocks)
    allv = (1 << n) - 1
    tight = []
    prob = []
    deficit = 0
    budget = 0
    for m in blocks:
        s = m.bit_count()
        u = 2*s if s <= 2 else s+3
        local = roman(adj,m) + roman(b,m)
        assert local <= u
        budget += u
        deficit += u-local
        tight.append(local == u)
        if local != u or s == 1:
            prob.append(Fraction(0))
        elif s == 2:
            prob.append(Fraction(1,2))
        elif s == 5:
            assert all((adj[v]&m).bit_count()==2 for v in vertices(m))
            prob.append(Fraction(4,5))
        else:
            assert all((adj[v]&m).bit_count()==1 for v in vertices(m)) or all((b[v]&m).bit_count()==1 for v in vertices(m))
            prob.append(Fraction(s+2,2*s))
    k = len(blocks)
    q = [0]*k
    for i, m in enumerate(blocks):
        for j, p in enumerate(blocks):
            if i != j and any(adj[v] & p for v in vertices(m)):
                q[i] |= 1 << j
    tm = sum(1 << i for i in range(k) if tight[i])
    dm = sum(1 << i for i in range(k) if prob[i] > 0)
    best = 0
    half = 0
    for d in subsets(dm):
        r = 0
        expectation = Fraction(0)
        for j in vertices(tm & ~d):
            ns = q[j] & d
            if ns:
                r += 1
                expectation += max(prob[i] for i in vertices(ns))
        half = max(half, (r+1)//2)
        best = max(best, -(-expectation.numerator//expectation.denominator))
    slack = budget - roman(adj,allv) - roman(b,allv)
    assert slack >= deficit+best >= deficit+half, (adj, blocks, slack, deficit, best, half)
    return slack, deficit, best, half


def equality_counts(nmax):
    q = [0]*(nmax+1)
    q[0] = 1
    for s in range(6,nmax+1,2):
        for n in range(nmax,s-1,-1):
            q[n] += q[n-s]
    q = [sum(q[n-2*a] for a in range(n//2+1)) for n in range(nmax+1)]
    return [sum(q[n-i-j] for i in (0,1,2) for j in (0,4,5) if i+j<=n) for n in range(nmax+1)]


def connected_degree_star(r):
    # Central cocktail-party class (2r vertices), two distinct leaf classes
    # per port, whose sizes sum to the same constant. Each leaf is a CP graph.
    sizes = list(range(4,8*r+4,2))
    assert len(sizes)==4*r
    n = 2*r + sum(sizes)
    edges = [(i,j) for i in range(2*r) for j in range(i+1,2*r) if i//2!=j//2]
    bs = [(1<<(2*r))-1]
    start = 2*r
    for i in range(2*r):
        for size in (sizes[i], sizes[-1-i]):
            vs = list(range(start,start+size))
            edges.extend((v,i) for v in vs)
            edges.extend((v,w) for v,w in combinations(vs,2) if (v-start)//2!=(w-start)//2)
            bs.append(sum(1<<v for v in vs))
            start += size
    a = graph(n,edges)
    assert set(degree_blocks(a)) == set(bs)
    # The quotient is a star, all local blocks are tight.
    assert all(any(a[v]&bs[0] for v in vertices(b)) for b in bs[1:])
    assert all(not any(a[v]&c for v in vertices(b)) for i,b in enumerate(bs[1:]) for c in bs[i+2:])
    p = Fraction(r+1,2*r)
    assert 4*r*p == 2*r+2


def main():
    total = strict = 0
    for n in range(1,6):
        ed = list(combinations(range(n),2))
        ps = list(partitions(n))
        for mask in range(1<<len(ed)):
            a = graph(n,[ed[i] for i in vertices(mask)])
            for b in ps:
                _,_,x,y = donor_bound(a,b)
                total += 1
                strict += x>y
    print('exhaustive fixed partitions', total, 'weighted better than half', strict)
    rng = Random(340291)
    for _ in range(1000):
        n = rng.randrange(6,12)
        p = rng.random()
        a = graph(n,[(i,j) for i,j in combinations(range(n),2) if rng.random()<p])
        donor_bound(a,degree_blocks(a))
        k = rng.randrange(1,n+1)
        b = [0]*k
        for i in range(n):
            b[rng.randrange(k)] |= 1<<i
        donor_bound(a,tuple(x for x in b if x))
    print('random degree/fixed partitions', 2000)
    for r in range(2,5):
        n=4*r
        a=graph(n,[(2*i,2*i+1) for i in range(r)]+[(i,2*r+i) for i in range(2*r)])
        b=((1<<(2*r))-1,)+tuple(1<<(2*r+i) for i in range(2*r))
        assert donor_bound(a,b)==(r+1,0,r+1,r)
    print('sharp fixed-partition star families', 3)
    for r in range(2,11):
        connected_degree_star(r)
    print('connected true-degree star families', 9)
    counts=equality_counts(100)
    assert counts[:9]==[1,1,2,1,3,3,6,5,8] and sum(counts[3:9])==26
    print('source equality counts n=3..8',counts[3:9],sum(counts[3:9]))
    print('PASS')


if __name__ == '__main__':
    main()
