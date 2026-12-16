"""Exact abstract split-chain test, beyond the literal reverse-state audit.
Lengths are positive units; multiply by two for even displacements.
No external dependencies. Run: python odd_unit_all_cuts58.py 10000
"""
from collections import Counter
from itertools import product
from math import factorial, prod, comb
from random import Random
import sys


def partitions(v):
    for mask in range(1 << (len(v)-1)):
        g = [v[0]]
        for i,x in enumerate(v[1:]):
            if mask >> i & 1:
                g[-1] += x
            else:
                g.append(x)
        yield tuple(g)


def check(rows):
    M = sum(len(v)-int(ex) for v,ex in rows)
    r = sum(ex for v,ex in rows)
    ranges = [{sum(v[i:]) for i in range(len(v))} for v,ex in rows if ex]
    assert sum(map(len,ranges)) == len(set().union(*ranges))
    D = Counter()
    mixed = set()
    configs = 0
    for part in product(*(partitions(v) for v,ex in rows)):
        internal = [x for g,(_,ex) in zip(part,rows) for x in (g[:-1] if ex else g)]
        key = tuple(sorted(x for g in part for x in g))
        D[key] += 1
        configs += 1
        if len(set(internal)) >= 2:
            mixed.add(key)
    for key,C in D.items():
        m = len(key)-r
        s = M-m
        W = prod(factorial(k) for k in Counter(key).values())
        ns = [sum(x in a for x in key) for a in ranges]
        assert all(n>=1 for n in ns)
        assert sum(n-1 for n in ns) <= m
        assert C <= comb(M,s)
        assert C*W <= factorial(m)*prod(ns), (rows,key,C,W,ns)
        if m<=s+1:
            assert prod(ns) <= 2**m
        elif key in mixed:
            assert W <= 2*factorial(m)
        else:
            assert prod(ns) <= m+1
        assert C*W*factorial(s+1) <= factorial(M+1), (rows,key,C,W)
    return configs,len(D)


if __name__ == '__main__':
    rng = Random(58)
    target = int(sys.argv[1]) if len(sys.argv)>1 else 10000
    tested = configs = fibers = 0
    while tested < target:
        rows = []
        prev = 0
        for _ in range(rng.randrange(1,8)):
            ex = bool(rng.randrange(2))
            # Repeated short lengths deliberately stress multinomial weights.
            v = [rng.randrange(1,5) for _ in range(rng.randrange(1,6))]
            if ex:
                v[-1] = max(v[-1],prev+1)
                prev = sum(v)
            rows.append((v,ex))
        if sum(len(v)-1 for v,ex in rows)>10:
            continue
        a,b = check(rows)
        tested += 1
        configs += a
        fibers += b
    print('PASS',tested,'chain collections,',configs,'cut configurations,',fibers,'length multisets')
