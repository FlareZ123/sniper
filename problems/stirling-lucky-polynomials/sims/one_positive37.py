#!/usr/bin/env python3
"""Literal reverse-history regression for the mixed one-positive theorem.

Usage: python3 one_positive37.py [maximum entry length, default 8]
No spatial-rank formula or inherited counting theorem is used to generate histories.
"""
from collections import defaultdict
from itertools import product
from math import factorial
import sys


def carries(c):
    q = 0
    out = []
    for x in c:
        q = max(0, q + x - 1)
        out.append(q)
    return out


def histories(c):
    n = len(c)
    def rec(s, word, even, pos):
        if not any(s):
            yield word, even, pos
            return
        q = carries(s)
        top = max((i for i, x in enumerate(s) if x == 1), default=-1)
        for j, x in enumerate(s):
            if not x or j < top or (x == 1 and j != top):
                continue
            b = j
            while b < n and q[b]:
                b += 1
            if b == n:
                b += q[-1] - 1
            d = b - j
            if d % 2 == 0 and d not in (0, 2):
                continue
            nextpos = pos + ((j,) if c[j] == 2 and d == 2 else ())
            # Enumerate arbitrary positive sets for the mixed-pair orbit check.
            yield from rec(s[:j] + (x-1,) + s[j+1:], word + (d,),
                           even + ((j,) if d % 2 == 0 else ()), nextpos)
    yield from rec(c, (), (), ())


def check(n):
    ns = nh = nf = nm = nx = 0
    for c in product(range(3), repeat=n):
        q = carries(c)
        if any(x == 0 and (i == 0 or q[i-1] == 0) for i, x in enumerate(c)):
            continue  # compressed occupied entry
        ns += 1
        p = n
        h = (p+1)//2
        t = c.count(2)
        a = sum(x == 1 and q[i] == 0 for i, x in enumerate(c))
        u = sum(x == 1 and q[i] > 0 and q[i] % 2 == 0 for i, x in enumerate(c))
        v = sum(x == 1 and q[i] % 2 == 1 for i, x in enumerate(c))
        e = q[-1] if n else 0
        E = e+a+u-v
        assert p+E == 2*(t+a+u)
        root_singletons = {i for i, x in enumerate(c) if x == 1 and q[i] == 0}
        cache = {}
        orbit_keys = set()
        groups = defaultdict(int)
        for w, ev, pos in histories(c):
            nh += 1
            B = frozenset(pos)
            if B not in cache:
                roots = {i for i, x in enumerate(c) if x == 2 and i not in B}
                maps = {}
                used = set()
                mixed = 0
                for i in range(n-1):
                    if (i not in used and i+1 in roots and
                            (i in roots or i in root_singletons)):
                        maps[i] = maps[i+1] = -i-1
                        used.update((i, i+1))
                        mixed += i in root_singletons
                cache[B] = maps, mixed
            maps, mixed = cache[B]
            key = w, tuple(maps.get(j, j) for j in ev)
            assert key not in orbit_keys, (c, w, B, ev, 'orbit collision')
            orbit_keys.add(key)
            nm += mixed > 0
            if len(B) <= 1:
                groups[w] += 1
                if len(B) == 1 and 2 <= E <= 3 and a == 1 and u == 0 and c[0] == 1:
                    nx += 1
        for w, count in groups.items():
            assert count <= factorial(h), (c,w,count,h)
        nf += len(groups)
    return ns, nh, nf, nm, nx


if __name__ == '__main__':
    totals = [0]*5
    for n in range(int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        ans = check(n)
        totals = [a+b for a,b in zip(totals,ans)]
        print(n, *ans, flush=True)
    print('PASS states, even-two histories, B<=1 fibers, mixed-pair histories, leading-E2/3 histories:', *totals)
