#!/usr/bin/env python3
"""Exact replay of weighted lower-anchor packing certificates; standard library only."""
import argparse, base64, itertools as it, pathlib, zlib
from collections import defaultdict
from functools import lru_cache

@lru_cache(None)
def compositions(n, k):
    if k == 1:
        return [(n,)]
    return [(v,) + t for v in range(n + 1) for t in compositions(n - v, k - 1)]

def encode(v):
    q = 0
    for x in v:
        assert 0 <= x < 32
        q = q * 32 + x
    return q

def perm(v, p):
    return tuple(v[i] for i in p)

@lru_cache(None)
def group(h, p, c):
    return [g for g in it.permutations(range(6)) if g[0] == 0
            and perm(h, g) == h and perm(p, g) == p and perm(c, g) == c]

def orbit(v, G):
    return {perm(v, g) for g in G}

def overlap(a, b):
    return sum(min(x, y) for x, y in zip(a, b))

def case_keys(q):
    for t in [(0, 1, 3, 3, 3, 3), (0, 2, 2, 3, 3, 3)]:
        for s in sorted(set(t)):
            h = (s,) + tuple(sorted(list(t[:t.index(s)]) + list(t[t.index(s)+1:])))
            G = group(h, (0,) * 6, (0,) * 6)
            for p in {min(orbit(tuple(int(i in a) for i in range(6)), G))
                      for a in it.combinations(range(6), q)}:
                yield h, p

@lru_cache(None)
def complement_codes(n):
    return [encode(t) for t in compositions(n, 6)]

def verify(h, p, c, N, scale, records, pure=False):
    assert len(h) == len(p) == len(c) == 6
    assert sorted(h) in ([0, 1, 3, 3, 3, 3], [0, 2, 2, 3, 3, 3])
    assert h[1:] == tuple(sorted(h[1:])) and set(p) <= {0, 1}
    assert all(0 <= x <= 13 for x in c) and 1 <= N <= 13 and scale > 0
    q = sum(p); n = 19 - q; r = 9 - q
    assert 0 <= q <= 6
    G = group(h, p, c)
    W = {}; scores = defaultdict(int); cost = 0
    for w, weight in records:
        assert len(w) == 6 and all(0 <= x <= r+1 for x in w)
        assert sum(w) == r+1 and weight > 0
        o = orbit(w, G)
        assert w == min(o)
        for a in o:
            assert a not in W, 'duplicate anchor orbit'
            W[a] = weight
            cost += weight
            enc = encode(a)
            for t in complement_codes(n-r-1):
                scores[enc+t] += weight
    assert cost < N * scale, (h,p,c,N,cost,scale)
    b = [h[0]+6, *h[1:]]
    surrogates = []
    for z, count in enumerate(c):
        if count:
            g = [6, 0, 0, 0, 0, 0]; g[z] += count
            surrogates.append(g)
    checked = 0; minimum = None
    for y in compositions(n, 6):
        H = tuple(x+v for x,v in zip(y,p))
        if not 1 <= overlap(H,b) <= 9:
            continue
        if any(overlap(H,g) > 9 for g in surrogates):
            continue
        if pure and any(overlap(H,g) < 1 for g in surrogates):
            continue
        s = scores[encode(y)]
        assert s >= scale, (h,p,c,N,y,s,scale)
        checked += 1
        minimum = s if minimum is None else min(s,minimum)
    return checked, cost, N*scale-cost, minimum

def parse_pure(text):
    for line in text.splitlines():
        h,p,L,weights = line.split()
        h,p,L = tuple(map(int,h)),tuple(map(int,p)),int(L)
        rows = [(tuple(map(int,w)),int(a)) for w,a in (x.split(':') for x in weights.split(','))]
        yield h,p,L,rows

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('cert',type=pathlib.Path)
    args=parser.parse_args()
    s=zlib.decompress(base64.b64decode(args.cert.read_text().strip(),validate=True)).decode('ascii')
    seen=set(); margins=[]; num=0
    for h,p,L,rows in parse_pure(s):
        assert sum(p)==2 and (h,p) not in seen
        seen.add((h,p));c=tuple(13*x for x in p)
        count,cost,margin,minimum=verify(h,p,c,13,L,rows,pure=True)
        print(''.join(map(str,h)),''.join(map(str,p)),count,cost,L,margin,minimum)
        margins.append(margin);num+=count
    assert seen==set(case_keys(2))
    print('PASS cases',len(seen),'histograms',num,'minimum integer margin',min(margins))
if __name__=='__main__':
    main()
