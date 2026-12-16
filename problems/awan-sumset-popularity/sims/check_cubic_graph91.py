#!/usr/bin/env python3
"""Finite diagnostics for the two local congruence-cover lemmas (not proofs)."""
from collections import defaultdict
from itertools import product


def valuation_capped(a, p, e):
    n = 0
    while n < e and a % p == 0:
        a //= p
        n += 1
    return n


def cubic_cover(p, e):
    m = p**e
    # For every D,E mod p^e, group roots by their reduced covering modulus.
    triples = 0
    for D in range(m):
        d = valuation_capped(D, p, e)
        w18 = valuation_capped(18, p, 10)
        s = max((e+2)//3, (2*e-d-w18+3)//4, 0)
        step = p**s
        classes = defaultdict(set)
        for y in range(m):
            E = (3*D*y-y**3) % m
            classes[E].add(y % step)
        assert all(len(v) <= 3 for v in classes.values()), (p,e,D,s)
        triples += len(classes)
    return triples


def quadratic_cover(p, e):
    m = p**e
    triples = 0
    # For every nonzero leading coefficient a and every b,c mod p^e.
    for a, b in product(range(1, m), range(m)):
        s = max(0, (e-valuation_capped(a,p,e)+1)//2)
        step = p**s
        classes = defaultdict(set)
        for x in range(m):
            c = (-a*x*x-b*x) % m
            classes[c].add(x % step)
        assert all(len(v) <= 2 for v in classes.values()), (p,e,a,b,s)
        triples += len(classes)
    return triples


if __name__ == '__main__':
    cub = sum(cubic_cover(p,e) for p,e0 in [(2,9),(3,6),(5,4),(7,3),(11,2)]
              for e in range(1,e0+1))
    quad = sum(quadratic_cover(p,e) for p,e0 in [(2,6),(3,4),(5,2),(7,2),(11,1)]
               for e in range(1,e0+1))
    print(f'PASS: {cub} nonempty depressed cubic residue fibers; '
          f'{quad} nonempty quadratic residue fibers')
