#!/usr/bin/env python3
"""Exact terminal capacity via compressed frontier patterns; no solver needed."""
from collections import Counter
from itertools import product, combinations_with_replacement
from bisect import bisect_left, bisect_right
import argparse
import random


def states_of(radii):
    groups = sorted(Counter(radii).items())
    states = sorted(product(*(range(m + 1) for _, m in groups)), key=sum)
    ind = {s: i for i, s in enumerate(states)}
    incoming = []
    for s in states:
        incoming.append([(ind[s[:j] + (s[j] - 1,) + s[j+1:]], r)
                         for j, (r, _) in enumerate(groups) if s[j]])
    return states, incoming


def cuts_of(w):
    c = [0]
    for x in w:
        c.append(c[-1] + x)
    return c


def frontier(w, radii):
    """DP over radius submultisets, literal interval geometry."""
    c = cuts_of(w)
    n = len(w)
    states, incoming = states_of(radii)
    f = [0] * len(states)
    for i, edges in enumerate(incoming[1:], 1):
        for j, r in edges:
            p = f[j]
            if p == n:
                f[i] = n
                break
            # Rightmost center that still covers p, then rightmost covered vertex.
            center = bisect_right(c, c[p+1] + r, p+1, n+1) - 2
            f[i] = max(f[i], bisect_right(c, c[center] + r, center, n))
    return f


def literal_cover(w, radii):
    """Independent union-of-balls enumeration, for small tests only."""
    c = cuts_of(w)
    n = len(w)
    full = (1 << n) - 1
    reach = {0}
    for r in radii:
        balls = []
        for j in range(n):
            mask = 0
            for i in range(n):
                d = c[j+1] - c[i+1] if i <= j else c[i] - c[j]
                if d <= r:
                    mask |= 1 << i
            balls.append(mask)
        reach = {a | b for a in reach for b in balls}
        if full in reach:
            return True
    return full in reach


def compress_failure(w, radii):
    f = frontier(w, radii)
    assert f[-1] < len(w)
    c = cuts_of(w)
    keep = sorted({c[f[-1]]} | {c[p] for p in f[:-1]} |
                  {c[p+1] for p in f[:-1]})
    keep.append(keep[-1] + max(radii) + 1)
    return [b-a for a, b in zip(keep, keep[1:])]


def exact_capacity(radii):
    """Return minimum failing preceding mass and an explicit failing word.

    Search only state indices and pivots, bounded in terms of slot count.
    Integer longest paths solve each forward-difference constraint system.
    """
    radii = tuple(radii)
    if not radii or min(radii) < 0:
        raise ValueError('nonempty nonnegative radius multiset required')
    k, R = len(radii), max(radii)
    states, incoming = states_of(radii)
    s = len(states)
    size = list(map(sum, states))
    best = k * (R+1)
    witness = [R+1] * (k+1)
    p = [0] * s
    for n in range(k+1, 2*s):
        if n-1 >= best:
            break
        edges = []

        def longest():
            byend = [[] for _ in range(n)]
            for a, z, v in edges:
                if z < n:
                    assert a < z
                    byend[z].append((a, v))
            c = [0] * n
            for z in range(1, n):
                c[z] = max([c[z-1]+1] + [c[a]+v for a,v in byend[z]])
            return c

        def assign(i):
            nonlocal best, witness
            if i == s:
                c = longest()
                if c[-1] < best:
                    best = c[-1]
                    c.append(best + R+1)
                    witness = [b-a for a,b in zip(c,c[1:])]
                    assert frontier(witness, radii)[-1] < len(witness)
                return
            lo = max(p[j]+1 for j,_ in incoming[i])
            hi = n-1 - (k-size[i])
            if i == s-1:
                lo = max(lo, n-1)
            for q in range(lo, hi+1):
                p[i] = q
                def pivots(l):
                    if l == len(incoming[i]):
                        assign(i+1)
                        return
                    j, r = incoming[i][l]
                    a = p[j]
                    for h in range(a+1, q+1):
                        edges.extend([(h-1,q,r+1),(a+1,h+1,r+1)])
                        if longest()[-1] < best:
                            pivots(l+1)
                        del edges[-2:]
                pivots(0)
        assign(1)
    assert sum(witness[:-1]) == best
    assert frontier(witness, radii)[-1] < len(witness)
    return best, witness


def compositions(m, L=1):
    if not m:
        yield []
    for x in range(L, m+1):
        for tail in compositions(m-x,L):
            yield [x]+tail


def has_pair(c,l,u):
    j = bisect_left(c,l)
    return j+1 < len(c) and c[j+1] <= u


def selftest():
    rng = random.Random(84)
    nc = nf = np = 0
    for _ in range(3000):
        w = [rng.randrange(1,7) for _ in range(rng.randrange(1,13))]
        rs = [rng.randrange(6) for _ in range(rng.randrange(1,5))]
        ok = frontier(w,rs)[-1] == len(w)
        assert ok == literal_cover(w,rs)
        nf += 1
        if not ok:
            v = compress_failure(w,rs)
            assert len(v) <= 2*len(states_of(rs)[0])-1
            assert sum(v[:-1]) <= sum(w[:-1])
            assert not literal_cover(v,rs)
            nc += 1
    for L in range(1,4):
        for t in range(1,5):
            for b in range(8):
                C = max((t+1)*L, min(2*b+(t-1)*L+2, b+2*t*L+1))
                for pre in compositions(C-1,L):
                    w = pre+[b+1]
                    n = len(w)
                    if n > t+1:
                        c = cuts_of(w)
                        ell = n-t-1
                        assert (has_pair(c,c[ell]-b,c[1]+b) or
                                has_pair(c,c[-2]-b,c[t+1]+b))
                    np += 1
                if b+1 >= t*L:
                    if 2*b+(t-1)*L+2 <= b+2*t*L+1:
                        v = ([L]*(t-1)+[b+1-(t-1)*L])*3
                    else:
                        v = [L]*(t+1)+[b-L+1]+[L]*(t+1)
                    assert sum(v[:-1]) == C and not literal_cover(v,[0]*t+[b])
                if L == 1:
                    v = [1]*(2*b+t+2)
                    assert not literal_cover(v,[0]*t+[b])
                    if b:
                        v = [1]*(t+1)+[b]+[1]*(t+1)
                        assert not literal_cover(v,[0]*t+[b])
    checks = 0
    for a,b in list(combinations_with_replacement(range(6),2))+[(7,10**18),(10**18,10**18)]:
        cap, v = exact_capacity([a,b])
        assert cap == min(2*b+2,b+2*a+3)
        assert not literal_cover(v,[a,b])
        checks += 1
    for rs in [(0,0,0),(0,0,1),(0,0,2),(0,0,3),(0,1,1),(0,1,2),
               (1,1,2),(1,2,2),(0,2,3)]:
        cap,v = exact_capacity(rs)
        assert not literal_cover(v,rs)
        assert all(frontier(w+[max(rs)+1],rs)[-1] == len(w)+1
                   for w in compositions(cap-1))
        checks += 1
    print('PASS:',nf,'literal DP checks,',nc,'compressed failures,',np,
          'endpoint cases,',checks,'symbolic capacities')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('radii',nargs='*',type=int)
    parser.add_argument('--selftest',action='store_true')
    args = parser.parse_args()
    if args.selftest:
        selftest()
    else:
        print(exact_capacity(args.radii))
