#!/usr/bin/env python3
"""Exact small-prime diagnostics for the ternary seed rank-budget theorem.

Uses Python standard library only. Exhaustive through p=13 for h=2 with 0 in C;
additional h=3,4 transfer checks and seeded samples. These are diagnostics, not
premises of the proof.
"""
from collections import defaultdict
from itertools import combinations_with_replacement
from math import gcd, prod
import random


def rank_q(rows, n):
    """Integer elimination; primitive rows and cross multiplication."""
    basis = {}
    for row in rows:
        v = list(row)
        for j in sorted(basis):
            if not v[j]:
                continue
            w = basis[j]
            a, b = w[j], v[j]
            g = gcd(a, b)
            v = [(a//g)*x - (b//g)*y for x, y in zip(v, w)]
            g = gcd(*v)
            if g:
                v = [x//g for x in v]
        if any(v):
            j = next(i for i, x in enumerate(v) if x)
            g = gcd(*v)
            v = [x//g for x in v]
            if v[j] < 0:
                v = [-x for x in v]
            basis[j] = v
    return len(basis)


def rank_mod(rows, n, p):
    basis = {}
    for row in rows:
        v = [x % p for x in row]
        for j in sorted(basis):
            if v[j]:
                a = v[j]
                v = [(x-a*y) % p for x,y in zip(v,basis[j])]
        if any(v):
            j = next(i for i, x in enumerate(v) if x)
            a = pow(v[j],-1,p)
            basis[j] = [x*a % p for x in v]
    return len(basis)


def det_bareiss(rows):
    a = [list(row) for row in rows]
    n = len(a)
    if n == 0:
        return 1
    old, sign = 1, 1
    for k in range(n-1):
        if not a[k][k]:
            i = next((i for i in range(k+1,n) if a[i][k]),None)
            if i is None:
                return 0
            a[i],a[k] = a[k],a[i]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x = a[i][j]*pivot-a[i][k]*a[k][j]
                assert x % old == 0
                a[i][j] = x//old
            a[i][k] = 0
        old = pivot
    return sign*a[-1][-1]


def certificates(c,p,k):
    """Return a nontrivial k-average certificate per vertex, or None."""
    inv = pow(k,-1,p)
    cset = set(c)
    cert = {}
    for t in combinations_with_replacement(c,k):
        if t[0] == t[-1]:
            continue
        x = sum(t)*inv % p
        if x in cset and x not in cert:
            cert[x] = t
            if len(cert) == len(c):
                return cert
    return None


def sink_component(cert):
    """Any sink SCC, computed using exact reachability."""
    reach = {}
    for x in cert:
        seen, todo = {x}, [x]
        while todo:
            for y in cert[todo.pop()]:
                if y not in seen:
                    seen.add(y)
                    todo.append(y)
        reach[x] = seen
    x = min(cert,key=lambda y: (len(reach[y]),y))
    d = sorted(reach[x])
    assert all(reach[y] == reach[x] for y in d)
    return d


def pair_rows(c,p):
    index = {x:i for i,x in enumerate(c)}
    first = {}
    rows = []
    for a,b in combinations_with_replacement(c,2):
        s = (a+b)%p
        if s not in first:
            first[s] = (a,b)
            continue
        v = [0]*len(c)
        for x in (a,b): v[index[x]] += 1
        for x in first[s]: v[index[x]] -= 1
        rows.append(v)
    return rows,len(first)


def check_rank_budget(c,p,cert):
    d = sink_component(cert)
    q = len(d)
    index = {x:i for i,x in enumerate(d)}
    lap = []
    for x in d:
        v = [0]*q
        v[index[x]] += 3
        for y in cert[x]: v[index[y]] -= 1
        lap.append(v)
    rows,h = pair_rows(d,p)
    r = rank_q(rows,q)
    s = q-r
    assert rank_q(lap,q) == q-1
    assert p <= 2**r*3**(s-1)
    trees = [det_bareiss([[lap[i][j] for j in range(q) if j!=z] for i in range(q) if i!=z]) for z in range(q)]
    assert all(t>0 and t%p==0 for t in trees)
    assert 9*min(trees) <= 7*3**(q-1)
    if 2**r < p:
        assert rank_mod(rows,q,p) == r
        assert 2*h >= 2*s*q-s*(s-1)
    return q,r,h


def sumset(c,p,h):
    s={0}
    for _ in range(h):
        s={(a+b)%p for a in s for b in c}
    return s


def check_nus(a,p):
    counts=defaultdict(int)
    for x,y in combinations_with_replacement(sorted(a),2):
        counts[(x+y)%p]+=1
    assert len(a)>=2 and min(counts.values())>=2


def all_sets(p):
    for mask in range(1,1<<(p-1)):
        yield [0]+[x for x in range(1,p) if mask>>(x-1)&1]


def main():
    tested=balanced=rank_tests=0
    for p in (5,7,11,13):
        b=0
        for c in all_sets(p):
            tested+=1
            cert=certificates(c,p,3)
            if cert is not None:
                balanced+=1; b+=1
                check_rank_budget(c,p,cert)
                rank_tests+=1
                check_nus(sumset(c,p,2),p)
        print(f'p={p}: {b} weak ternary-balanced seeds with 0')
    rng=random.Random(310512)
    samples=0
    for p in (17,19,23,31,43,101,251):
        for _ in range(150):
            size=rng.randint(2,min(p,19))
            c=sorted([0]+rng.sample(range(1,p),size-1))
            cert=certificates(c,p,3)
            if cert is not None:
                check_rank_budget(c,p,cert)
                check_nus(sumset(c,p,2),p)
                samples+=1
    transfer=0
    for h in (3,4):
        for p in (7,11,13):
            if p<=2*h-1:
                continue
            for c in all_sets(p):
                if certificates(c,p,2*h-1) is not None:
                    check_nus(sumset(c,p,h),p)
                    transfer+=1
    print(f'PASS: {tested} exhaustive subsets; {balanced} rank/tree/NUS checks; {samples} random balanced seeds; {transfer} higher-order transfer checks')


if __name__=='__main__': main()
