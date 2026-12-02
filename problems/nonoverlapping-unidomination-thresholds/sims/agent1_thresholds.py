#!/usr/bin/env python3
"""Exact small-graph checks for bipartite bound, transparent ports and transfer."""
from functools import lru_cache
from itertools import combinations
from math import isqrt
from random import Random

def graph(n, edges):
    g = [1 << i for i in range(n)]
    for i, j in edges:
        assert i != j
        g[i] |= 1 << j
        g[j] |= 1 << i
    return g

def edges(g):
    return [(i, j) for i in range(len(g)) for j in range(i) if g[i] >> j & 1]

def optimum(g, allowed=None):
    n = len(g)
    weight = [x.bit_count() for x in g]
    conflict = [sum(1 << j for j in range(n) if x & g[j]) for x in g]
    @lru_cache(None)
    def go(mask):
        if not mask:
            return 0
        bit = mask & -mask
        i = bit.bit_length() - 1
        return max(go(mask ^ bit), weight[i] + go(mask & ~conflict[i]))
    return go((1 << n) - 1 if allowed is None else allowed)

def port_join(parts, root, attachments):
    """All non-root pieces have one five-vertex connector to the root."""
    off, es = [], []
    n = 0
    for g in parts:
        off.append(n)
        es += [(n+i, n+j) for i,j in edges(g)]
        n += len(g)
    for i, v in enumerate(attachments, 1):
        a, b, c, d, e = range(n, n+5)
        es += [(off[0]+root, a), (off[i]+v, a), (a,b), (b,c), (a,d), (d,e)]
        n += 5
    return graph(n, es)

def bipartite_census():
    count = 0
    minima = {}
    for a in range(5):
        for b in range(a, 6):
            if a+b == 0 or a*b > 16:
                continue
            pairs = [(i, a+j) for i in range(a) for j in range(b)]
            for m in range(1 << len(pairs)):
                g = graph(a+b, [e for i,e in enumerate(pairs) if m >> i & 1])
                f = optimum(g)
                n = a+b
                assert n <= 2 + 2*((f-1)**2//4), (a,b,m,f)
                if n >= 2:
                    assert f*f >= 2*n, (a,b,m,f)
                minima[n] = min(minima.get(n, n), f)
                count += 1
    return count, sorted(minima.items())

def points(q):
    return [(1,a,b) for a in range(q) for b in range(q)] + [(0,1,a) for a in range(q)] + [(0,0,1)]

def dot(x,y,q):
    return sum(a*b for a,b in zip(x,y)) % q

def projective(q):
    p = points(q)
    n = len(p)
    pol = graph(n, [(i,j) for i in range(n) for j in range(i) if dot(p[i],p[j],q)==0])
    inc = graph(2*n, [(i,n+j) for i in range(n) for j in range(n) if dot(p[i],p[j],q)==0])
    assert max(x.bit_count() for x in pol) == q+2
    assert all(x & y for x,y in combinations(pol,2))
    assert all(x.bit_count() == q+2 for x in inc)
    assert all(x & y for x,y in combinations(inc[:n],2))
    assert all(x & y for x,y in combinations(inc[n:],2))
    assert any(not (x & y) for x in inc[:n] for y in inc[n:])
    return pol, inc

def connected_after(g, removed):
    left = ((1 << len(g))-1) & ~removed
    if not left:
        return True
    seen = 0
    frontier = left & -left
    while frontier:
        bit = frontier & -frontier
        frontier ^= bit
        if seen & bit:
            continue
        seen |= bit
        frontier |= g[bit.bit_length()-1] & left & ~seen
    return seen == left

def ceil_root(n,d):
    lo, hi = 0, n+1
    while lo+1 < hi:
        m = (lo+hi)//2
        if m**d >= n:
            hi = m
        else:
            lo = m
    return hi if n else 0

def rational_cut(n,a,b):
    s = isqrt(a*a*n)//b
    return s if b*b*s*s >= a*a*n else s+1

def crossing(base, known, k, lower, T):
    assert T(base+lower)>known+k+lower
    t = lower
    while T(base+t)>known+k+t:
        t += 1
    assert T(base+t)==known+k+t
    return t

def test():
    bc, mins = bipartite_census()
    rng = Random(8914703)
    ports = 0
    for _ in range(800):
        parts = []
        for j in range(rng.choice((2,2,2,3))):
            n = rng.randint(1 if j else 2, 5)
            parts.append(graph(n, [(i,k) for i in range(n) for k in range(i) if rng.randrange(2)]))
        g0 = parts[0]
        f0 = optimum(g0)
        avoid = [i for i in range(len(g0)) if optimum(g0, ((1<<len(g0))-1) ^ (1<<i)) == f0]
        if not avoid:
            continue
        attach = [rng.randrange(len(g)) for g in parts[1:]]
        h = port_join(parts, rng.choice(avoid), attach)
        assert optimum(h) == sum(map(optimum, parts)) + 5*(len(parts)-1)
        ports += 1
    pc, cuts = 0, 0
    for q in (2,3,5,7,11):
        pol, inc = projective(q)
        pc += 1
        if q <= 5:
            for s in range(min(3, (q-1)//2)+1):
                for cut in combinations(range(len(pol)),s):
                    assert connected_after(pol, sum(1<<i for i in cut))
                    cuts += 1
    crosses = 0
    for m in range(1,16):
        for k in range(m+1):
            for a,b in ((3,2),(4,3),(7,5),(11,10),(5,2)):
                q = (k+4)*b//(a-b)+5
                base = m+q*q+q+1
                t = crossing(base,q+2,k,1,lambda n: rational_cut(n,a,b))
                assert t <= 2*base+50
                crosses += 1
            for a,b in ((3,2),(10,7),(2,1)):
                q = 1
                while rational_cut(m+2*(q*q+q+1)+1,a,b) <= 2*(q+2)+k+1:
                    q *= 2
                base = m+2*(q*q+q+1)
                t = crossing(base,2*(q+2),k,1,lambda n: rational_cut(n,a,b))
                assert t <= 2*base+50
                crosses += 1
    print('PASS bipartite',bc,'minima',mins,'ports',ports,'projective',pc,'vertex cuts',cuts,'crossings',crosses)

if __name__ == '__main__':
    test()
