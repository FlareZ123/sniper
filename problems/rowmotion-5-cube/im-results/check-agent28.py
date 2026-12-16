#!/usr/bin/env python3
"""Independent elementary checker for the rank-free census transcript."""
from fractions import Fraction
from itertools import permutations, product
from math import lcm, prod
from pathlib import Path
import sys

def macmahon(n):
    return prod(Fraction(i+j+n-1,i+j-1) for i in range(1,n+1) for j in range(1,n+1))

def check_hist(path):
    n = None
    for line in Path(path).read_text().splitlines():
        fields = line.split()
        if fields[0] == 'n':
            n = int(fields[1]); numbers = dict(zip(fields[2::2], map(int, fields[3::2])))
            hist = {}; reps = []
        elif fields[0] == 'hist':
            assert int(fields[1]) == n
            k,v = map(int,fields[2:]); assert k not in hist and k>0 and v>0; hist[k]=v
        elif fields[0] == 'maxrep':
            reps.append(int(fields[1],16))
        elif fields[0] == 'done':
            assert n == int(fields[1])
            assert sum(k*v for k,v in hist.items()) == macmahon(n) == numbers['seeds'] == numbers['weighted']
            assert sum(hist.values()) == numbers['orbits']
            assert max(hist) == numbers['max'] and hist[max(hist)] == numbers['max_count']
            print('n',n,'ideals',numbers['seeds'],'cycles',numbers['orbits'],'max',max(hist),'permutation order',lcm(*hist))
            if n==5: check_reps(reps, max(hist), numbers['max_count'])

def decode(v,n):
    return frozenset((x,y,z) for x,y,z in product(range(n),repeat=3) if v>>(x+n*y+n*n*z)&1)

def encode(a,n):
    return sum(1<<(x+n*y+n*n*z) for x,y,z in a)

def row(a,n):
    corners=[]
    for p in product(range(n), repeat=3):
        if p in a: continue
        if all(not p[i] or tuple(p[j]-(i==j) for j in range(3)) in a for i in range(3)):
            corners.append(p)
    return frozenset(q for p in corners for q in product(*(range(v+1) for v in p)))

def cycle(a,n):
    seen={encode(a,n)}; b=row(a,n)
    while b!=a:
        k=encode(b,n); assert k not in seen; seen.add(k); b=row(b,n)
    return seen

def check_reps(reps, period, count):
    n=5; assert len(set(reps))==len(reps)==count
    for r in reps:
        a=decode(r,n)
        assert all(q in a for p in a for q in product(*(range(v+1) for v in p)))
        orb=cycle(a,n); assert len(orb)==period and min(orb)==r
    a=decode(reps[0],n); full=frozenset(product(range(n),repeat=3)); leaders=set()
    for perm in permutations(range(3)):
        b=frozenset(tuple(p[i] for i in perm) for p in a)
        for c in (b,full-frozenset(tuple(n-1-v for v in p) for p in b)):
            orb=cycle(c,n); assert len(orb)==period; leaders.add(min(orb))
    assert leaders==set(reps)
    print('all maximum cycles independently checked; one free symmetry orbit of size',len(leaders))

for p in sys.argv[1:]: check_hist(p)
