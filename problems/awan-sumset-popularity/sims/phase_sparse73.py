#!/usr/bin/env python3
"""Finite, independent modular checks for Agent73's phase and sparse laws.

Uses only Python stdlib. Not evidence of asymptotic or analytic equidistribution.
"""
from collections import defaultdict, Counter
from itertools import product
from math import gcd, prod


def dot(x, y):
    return sum(a*b for a,b in zip(x,y))


def primitive(c, n):
    return gcd(n, *c) == 1


def units(n):
    return [a for a in range(n) if gcd(a, n) == 1]


def tau(n):
    return sum(n % a == 0 for a in range(1, n+1))


def egcd(a, b):
    if not b:
        return abs(a), (1 if a > 0 else -1), 0
    g, x, y = egcd(b, a % b)
    return g, y, x-(a//b)*y


def det(x, y):
    return x[0]*y[1]-x[1]*y[0]


def mod_orbit_checks():
    counts = Counter()
    for r, max_n in [(2, 20), (3, 7)]:
        for n in range(2, max_n+1):
            grid = list(product(range(n), repeat=r))
            groups = defaultdict(list)
            for c in grid:
                if primitive(c, n):
                    K = tuple(u for u in grid if dot(c,u)%n == 0)
                    groups[K].append(c)
            us = units(n)
            for K, rows in groups.items():
                c0 = rows[0]
                by_units = {tuple(a*x%n for x in c0): a for a in us}
                assert set(rows) == set(by_units) and len(rows) == len(us)
                assert len(K) == n**(r-1)
                counts['kernel orbit classifications'] += 1
                u0 = next(u for u in grid if dot(c0,u)%n == 1)
                for c in rows:
                    a = by_units[c]
                    ai = pow(a,-1,n)
                    for p in [-n-1,-1,0,1,n-1,n,n*n+3]:
                        phase = tuple(p*ai*x%n for x in u0)
                        true = {u for u in grid if dot(c,u)%n == p%n}
                        via_coset = {tuple((x+y)%n for x,y in zip(w,phase)) for w in K}
                        assert true == via_coset
                        counts['inverse unit cosets'] += 1
                    # Exact finite dual grid character: the nonzero a-row
                    # has order n/gcd(a,n), so it cannot be all zero mod n.
                    for b in range(1,n):
                        v = tuple(b*x%n for x in c)
                        assert any(v)
                        d = n//gcd(b,n)
                        assert gcd(d,*tuple((b//gcd(b,n))*x%d for x in c)) == 1
                        assert all(d*x%n == 0 for x in v)
                        counts['dual residue order'] += 1
    return counts


def lift_checks():
    counts = Counter()
    for a in range(1, 16):
        for beta,gamma in product(range(-7,8), repeat=2):
            freq = Counter((beta*z+gamma*j)%a for z,j in product(range(a),repeat=2))
            d = gcd(a,beta,gamma)
            for p in range(a):
                assert freq[p] == (a*d if p%d == 0 else 0)
                counts['two-variable modular fiber cardinalities'] += 1
            for ell in [1,2,3,7]:
                for z in range(a):
                    j = (z*z+beta)%a
                    y0 = (z+gamma)%ell
                    p = gamma*y0+ell*((z*gamma-beta)%a)
                    assert ((beta*(ell*z)+gamma*(y0+ell*j)-p)%(a*ell) == 0) == ((beta*z+gamma*j-(p-gamma*y0)//ell)%a == 0)
                    counts['sparse lift equivalences'] += 1
    return counts


def incidence_checks():
    counts = Counter()
    for n in range(2, 20):
        rows = [c for c in product(range(n), repeat=2) if primitive(c,n)]
        for h in range(1,5):
            box = list(product(range(-h,h+1), repeat=2))
            directions = [w for w in product(range(-2*h,2*h+1),repeat=2)
                          if gcd(*w)==1 and (w[0]>0 or (w[0]==0 and w[1]>0))]
            # Count literal incidences on a short-kernel event and the
            # corresponding sum over primitive line orders. For each row the
            # count is a complete histogram in p mod n, not random samples.
            actual = Counter()
            by_short_direction = Counter()
            for c in rows:
                hist = Counter(dot(c,u)%n for u in box)
                eligible = [w for w in directions
                            if n//gcd(n,dot(c,w))*max(map(abs,w)) <= 2*h]
                if eligible:
                    actual.update(hist)
                for w in eligible:
                    by_short_direction.update(hist)
            for p in range(n):
                assert actual[p] <= by_short_direction[p]
                counts['short-kernel cover inequalities'] += 1
            # For each w, group rows by its exact order a, then independently
            # compute all nonparallel and parallel upper bounds used in proof.
            for w in directions:
                M = max(map(abs,w))
                g,x,y = egcd(*w)
                assert g==1
                v=(-y,x)
                assert det(w,v)==1
                coeff = [(det(u,v),det(w,u),u) for u in box]
                row_groups = defaultdict(list)
                for c in rows:
                    a=n//gcd(n,dot(c,w))
                    if a*M<=2*h:
                        row_groups[a].append(c)
                for a, cr in row_groups.items():
                    ell=n//a
                    exact = defaultdict(Counter)
                    for c in cr:
                        x0,y0=dot(c,w)%n,dot(c,v)%n
                        assert x0%ell==0 and gcd(x0//ell,a)==1 and gcd(y0,ell)==1
                        for beta,gamma,u in coeff:
                            p=dot(c,u)%n
                            assert (beta*x0+gamma*y0)%n==p
                            if gamma:
                                assert gcd(p,ell)==gcd(gamma,ell)
                            else:
                                assert p%ell==0
                            exact[(beta,gamma)][p]+=1
                            counts['literal primitive-row incidences']+=1
                    for beta,gamma,u in coeff:
                        for p,cnt in exact[(beta,gamma)].items():
                            if gamma:
                                bound=a*gcd(p,ell)*gcd(a,beta,gamma)
                            else:
                                assert p%ell==0
                                bound=n*gcd(beta,a)
                            assert cnt <= bound
                            counts['primitive-row fiber bounds'] += 1
    return counts


if __name__ == '__main__':
    c=mod_orbit_checks()+lift_checks()+incidence_checks()
    for key,value in sorted(c.items()):
        print(f'{key}: {value:,}')
    print('All exact checks PASS.')
