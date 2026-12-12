#!/usr/bin/env python3
"""Exact checks for the finite-difference ribbon-cone theorem.

The proof is symbolic; this script exhausts small rank states and mark patterns,
then samples larger conditional states. No floating-point arithmetic is used.
"""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial
from random import Random
import argparse


def step(g, sign, mark, A):
    if sign == '-':
        return step(g[::-1], '+', mark, A)[::-1]
    h = [0] * (len(g) + 1)
    prefix = 0
    for i, x in enumerate(g):
        prefix += x
        h[i+1] = A*prefix-(i+1)*x if mark else (i+1)*x
    return tuple(h)


def check(g, a, b, A):
    assert len(g) == a+b+1
    assert min(g) >= 0
    for h, c in ((g, a), (g[::-1], b)):
        u = [Q(h[i], comb(i,c)) for i in range(c,len(h))]
        for m in range(A-c+1):
            if not u:
                break
            assert min(u) >= 0, (a,b,A,g,c,m,u)
            u = [x-y for x,y in zip(u,u[1:])]


def exhaustive(Amax):
    nodes = leaves = 0
    for A in range(Amax+1):
        # All initial lower/upper ranks through A, all possible directions and
        # marked/unmarked choices within this cap, including partial prefixes.
        for a0 in range(A+1):
            for b0 in range(A+1):
                def visit(g,a,b):
                    nonlocal nodes, leaves
                    check(g,a,b,A)
                    nodes += 1
                    if a == b == A:
                        leaves += 1
                    if a < A:
                        for mark in (0,1):
                            visit(step(g,'+',mark,A),a+1,b)
                    if b < A:
                        for mark in (0,1):
                            visit(step(g,'-',mark,A),a,b+1)
                visit((0,)*a0+(1,)+(0,)*b0,a0,b0)
        print('A',A,'cumulative nodes',nodes,'leaves',leaves,flush=True)
    return nodes,leaves


def exact_order_count(w,t):
    # Independent DP counts weak maps to [t], no greedy record machinery.
    v = [1]*t
    for s in w:
        if s == '-':
            v = v[::-1]
        tot = 0
        for i in range(t):
            tot += v[i]
            v[i] = tot
        if s == '-':
            v = v[::-1]
    return sum(v)


def evaluate_multiaffine(w,A,t):
    # Sum all individual marked coefficients at z=t/(A+t). After clearing
    # denominators the expected numerator is A^L * (L+1)! Omega(t)/t.
    g = (1,)
    for s in w:
        x,y = step(g,s,0,A),step(g,s,1,A)
        g = tuple((t+A)*u+t*v for u,v in zip(x,y))
    return sum(g)


def verify_bridge(Lmax):
    checks = 0
    for L in range(1,Lmax+1):
        for w in map(''.join,product('+-',repeat=L)):
            A=max(w.count('+'),w.count('-'))
            for t in (1,2,3,7):
                assert t*evaluate_multiaffine(w,A,t) == A**L*factorial(L+1)*exact_order_count(w,t)
                checks+=1
    return checks


def randomized(n):
    rng=Random(37)
    checks=0
    for _ in range(n):
        A=rng.randint(1,35)
        a,b=rng.randint(0,A),rng.randint(0,A)
        g=(0,)*a+(1,)+(0,)*b
        check(g,a,b,A)
        checks+=1
        while a < A or b < A:
            sign=rng.choice((['+'] if a<A else [])+(['-'] if b<A else []))
            g=step(g,sign,rng.randrange(2),A)
            a+=sign=='+';b+=sign=='-'
            check(g,a,b,A)
            checks+=1
    return checks

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--exhaustive',type=int,default=5)
    ap.add_argument('--bridge',type=int,default=12)
    ap.add_argument('--random',type=int,default=300)
    args=ap.parse_args()
    nodes,leaves=exhaustive(args.exhaustive)
    print('PASS exhaustive nodes',nodes,'maximal leaves',leaves,flush=True)
    print('PASS independent map evaluations',verify_bridge(args.bridge),flush=True)
    print('PASS random conditional prefix states',randomized(args.random),flush=True)
