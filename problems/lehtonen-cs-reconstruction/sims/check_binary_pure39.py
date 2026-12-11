#!/usr/bin/env python3
"""Literal weighted-subset graph diagnostic for the pure-cross visibility theorem.
No reliance on transfer rules. Python 3 standard library only.
"""
from math import gcd
from random import Random
from itertools import product


def inspect(pairs):
    n = sum(u for u, _ in pairs)
    assert n == sum(v for _, v in pairs)
    a = next(u for u, v in pairs if v == 1)
    c = next(v for u, v in pairs if u == 1)
    d = 0
    for u, v in pairs:
        d = gcd(d, u - a*v)
    assert d > 0 and (a*c-1) % d == 0
    rows = [0]*(n+1)
    rows[0] = 1
    last = 0
    for u, v in pairs:
        for x in range(last, -1, -1):
            rows[x+u] |= rows[x] << v
        last += u
    parent = list(range(2*n+2))
    def root(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    edges = 0
    for x, row in enumerate(rows):
        assert row
        while row:
            bit = row & -row
            y = bit.bit_length()-1
            assert (x-a*y) % d == 0
            parent[root(x)] = root(n+1+y)
            row -= bit
            edges += 1
    aligns = all(root(x) == root(n+1+x) for x in range(n+1))
    assert aligns == ((c-1) % d == 0), (pairs, d, aligns)
    return d, len({root(x) for x in range(2*n+2)}), edges


def run():
    rng = Random(39151211)
    total = edges = exact = 0
    for B in range(2, 12):
        for m in (B-1, B, B+1):
            for _ in range(160):
                a = rng.randint(2, B)
                c = rng.randint(2, B)
                common = [rng.randint(2, B) for _ in range(rng.randrange(7))]
                left = common + ([c]*m if a != c else [])
                right = common + ([a]*m if a != c else [])
                rng.shuffle(left)
                rng.shuffle(right)
                extra = list(zip(left, right))
                pairs = [(a,1)]*m+[(1,c)]*m+extra
                d, nc, ne = inspect(pairs)
                total += 1; edges += ne
                exceptional_core = (a==c==m==B-1 and all(u==v==B for u,v in extra))
                exceptional_max = (a==c==B and m==B-1 and
                    (not extra or any(u==v==B for u,v in extra) or len(extra)==1))
                if not exceptional_core and not exceptional_max:
                    assert nc==d+2, (B,m,a,c,extra,d,nc)
                    exact += 1
    special = 0
    for b in range(3, 21):
        m=b-1
        for u in range(2,b):
            for extra in ([(u,u)], [(b,u),(u,b)]):
                d,nc,ne=inspect([(1,b),(b,1)]*m+extra)
                if len(extra)==2:
                    assert nc==d+2
                special+=1; edges+=ne
    print(f'{total} seeded pure-cross pairings; {exact} exact-component checks; '
          f'{special} maximum-boundary diagonal/transposition checks; {edges} literal edges: PASS')

if __name__ == '__main__':
    run()
