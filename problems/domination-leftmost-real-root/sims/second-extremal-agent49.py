#!/usr/bin/env python3
"""Exact all-order second-extremal certificate: graph orders 3..8 and 9..13.
No external graph library, database, floating-point, or CAS dependency."""
from fractions import Fraction as F
from itertools import permutations, product
from math import gcd
from functools import reduce


def canonical(adj):
    n = len(adj)
    groups = [[i for i in range(n) if adj[i].bit_count() == d]
              for d in sorted({a.bit_count() for a in adj})]
    best = None
    for blocks in product(*(permutations(g) for g in groups)):
        order = sum(blocks, ())
        code = tuple(sum(((adj[u] >> v) & 1) << j
                         for j, v in enumerate(order)) for u in order)
        if best is None or code < best:
            best = code
    return best


def extensions(adj):
    n = len(adj)
    for mask in range(1 << n):
        yield tuple(a | (((mask >> i) & 1) << n)
                    for i, a in enumerate(adj)) + (mask,)


def connected(adj):
    seen = 1
    while True:
        new = seen
        for i, a in enumerate(adj):
            if seen >> i & 1:
                new |= a
        if new == seen:
            return seen == (1 << len(adj)) - 1
        seen = new


def is_star(adj):
    n = len(adj)
    return sorted(a.bit_count() for a in adj) == [1]*(n-1)+[n-1]


def domination(adj):
    n = len(adj)
    full = (1 << n) - 1
    closed = [a | (1 << i) for i, a in enumerate(adj)]
    union = [0]*(1 << n)
    coeff = [0]*(n+1)
    for mask in range(1, 1 << n):
        b = mask & -mask
        union[mask] = union[mask-b] | closed[b.bit_length()-1]
        if union[mask] == full:
            coeff[mask.bit_count()] += 1
    return tuple(coeff)


def disk(coeff, radius):
    """Strict Schur test by integer Rouche recursion, ascending coefficients."""
    n = len(coeff)-1
    p, q = radius.numerator, radius.denominator
    a = [c*p**i*q**(n-i) for i, c in enumerate(coeff)]
    while len(a) > 1:
        n = len(a)-1
        if abs(a[0]) >= abs(a[n]):
            return False
        a = [a[n]*a[i]-a[0]*a[n-i] for i in range(1,n+1)]
        g = reduce(gcd, a)
        a = [c//g for c in a]
    return bool(a[0])


def g(k,t):
    return (t-1)**(k-1)/t**(k-2)


def z_double_star(n,s):
    a,b = 1,n-3
    t=s+1
    return (t**(a+b)+2**(a+b)+(s-1)**2*s**(a+b)
            +t**a*2**b+2**a*t**b
            +(s-1)*(t**a*s**b+s**a*t**b))


def run():
    radii = {3:F(7,4),4:F(5,2),5:F(3),6:F(7,2),7:F(4),8:F(9,2)}
    reps = {(0,)}
    expected = {1:1,2:2,3:4,4:11,5:34,6:156,7:1044}
    for n in range(2,9):
        assert len(reps) == expected[n-1]
        next_reps, polys = set(), set()
        count=0
        for graph in sorted(reps):
            for ext in extensions(graph):
                if n < 8:
                    next_reps.add(canonical(ext))
                if n in radii and connected(ext) and not is_star(ext):
                    count += 1
                    polys.add(domination(ext))
        if n in radii:
            r=radii[n]
            assert g(n-1,r)<1
            assert all(disk(c,r) for c in polys), (n,r)
            print('small',n,'extensions',count,'distinct polynomials',len(polys),'radius',r,flush=True)
        reps=next_reps
    for n,m in [(9,491),(10,530),(11,569),(12,606),(13,642)]:
        t=F(m,100);s=t-1
        assert g(n-1,t)<1
        assert t>4 and z_double_star(n,s)<2*s**n
        gap=2*s**n-z_double_star(n,s)
        print('medium',n,'radius',t,'positive gap',gap,flush=True)
    print('PASS')


if __name__=='__main__':
    run()
