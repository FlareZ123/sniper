#!/usr/bin/env python3
"""Exact all-embedding-dimension F<=10 census and p-ary family checks.
Run from sims/ alongside eto_family15.py (standard library only)."""
from eto_family15 import rows, det, apery, facs
from itertools import product
from math import gcd
from collections import Counter


def semigroups(fmax):
    # Unique parent of a nontrivial S: fill its largest gap. In reverse,
    # delete a primitive above the current Frobenius number.
    layers = [[] for _ in range(fmax+1)]
    layers[0].append(0)
    for k in range(fmax+1):
        for mask in layers[k]:
            yield k if mask else -1, mask
            for g in range(k+1, fmax+1):
                if any(not (mask>>i)&1 and not (mask>>(g-i))&1
                       for i in range(1, g//2+1)):
                    continue
                layers[g].append(mask | (1<<g))
        layers[k].clear()


def generators(f, mask):
    m = next(i for i in range(1, f+2) if not (mask>>i)&1)
    return tuple(i for i in range(1, f+m+1)
                 if not (mask>>i)&1 and
                 not any(not (mask>>j)&1 and not (mask>>(i-j))&1
                         for j in range(1, i//2+1)))


def census(fmax=10):
    counts = Counter(); failures = []; attempts = 0
    for f, mask in semigroups(fmax):
        if f < 1:
            continue
        counts[f] += 1
        g = generators(f, mask)
        opts = rows(g, f)
        assert all(opts)
        target = (-1)**(len(g)+1)*f
        seen = set()
        for M in product(*opts):
            attempts += 1
            v = det(M)
            assert v%f == 0
            seen.add(v)
            if v == target:
                break
        else:
            failures.append((mask, f, g, tuple(map(len,opts)), tuple(sorted(seen))))
    print('counts:', sorted(counts.items()), 'total:', sum(counts.values()), 'matrix attempts:', attempts)
    print('failures:', failures)
    assert sum(counts.values()) == 79
    assert failures == [(1726, 10, (6,8,11,13,15), (1,1,2,2,2), (0,))]


def check_extension(p, a, b, c):
    assert p >= 2 and b > a >= 2 and gcd(a,b) == 1 and c%p == 1
    n = a*b-a-b
    assert c > n+b and (p-1)*c-p <= p*n
    g = (p*a,p*b)+tuple(c+p*k for k in range(a))
    f = p*n
    assert max(apery(g))-min(g) == f
    assert all(not list(facs(x,g[:i]+g[i+1:])) for i,x in enumerate(g))
    opts = rows(g,f)
    assert all(opts)
    assert all(sum(r[2:]) == 0 for rr in opts for r in rr)
    assert all(sum(x for x in r[2:] if x > 0) == 0 for rr in opts[:2] for r in rr)
    return True


def extension_tests():
    num = 0
    for p in range(2,6):
        for a in range(max(3,p+1),10):
            for b in range(a+1,26):
                if gcd(a,b) != 1: continue
                n = a*b-a-b
                lo = n+b+1
                c = lo + (1-lo)%p
                if (p-1)*c-p > p*n: continue
                assert check_extension(p,a,b,c)
                num += 1
    print('p-ary family tests:',num)


if __name__ == '__main__':
    census()
    extension_tests()
