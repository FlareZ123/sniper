#!/usr/bin/env python3
"""Exact small certificate and independent orientation checks for star-bag rings.
All internal spokes have multiplicity at least 5; interbag edges are single.
"""
from collections import Counter
from itertools import combinations, product


def intervals(n):
    return sorted({sum(1 << ((i+j) % n) for j in range(k))
                   for i in range(n) for k in range(1, n)})


def data(n):
    adj = [0] * (3*n)
    for i in range(n):
        c, l, r = range(3*i, 3*i+3)
        d, q, _ = range(3*((i+1) % n), 3*((i+1) % n)+3)
        for a,b in [(c,l),(c,r),(c,d),(r,q)]:
            adj[a] |= 1 << b
            adj[b] |= 1 << a
    return adj


def components(adj, H):
    rem = ((1 << len(adj))-1) ^ sum(1 << i for i in H)
    out = []
    while rem:
        C = front = rem & -rem
        while front:
            x = front & -front
            front ^= x
            z = adj[x.bit_length()-1] & rem & ~C
            C |= z
            front |= z
        rem ^= C
        p = 0
        for i in range(len(adj)):
            if C >> i & 1:
                p |= 1 << (i//3)
        out.append((C,p))
    return out


def root_certificate():
    n = 6
    adj, cheap = data(n), intervals(n)
    Q = sum(1 << (3*i+1) for i in range(5))
    X = sum(1 << i for i in [0,1,2,9,10])
    F = {s for s in cheap if s.bit_count() <= 2}
    assert all(s in F for s in cheap if not any(
        (X >> (3*i)) & 7 for i in range(n) if s >> i & 1))
    stats = Counter()
    domains = set()
    raw = set()
    for H in combinations(range(18), 4):
        cs = components(adj,H)
        d = frozenset(p for C,p in cs if C & Q)
        raw.add(d)
        live = frozenset(p for p in d if p.bit_count() >= 3)
        assert live
        assert all(any(p & s for p in live) for s in cheap if s not in F)
        stats[sum(i%3 == 0 for i in H),
              any(p.bit_count() >= 4 for p in live)] += 1
        domains.add(live)
    expected = {(0,True):495,(1,True):1320,(2,True):918,(2,False):72,
                (3,True):168,(3,False):72,(4,True):6,(4,False):9}
    assert stats == expected
    # Verify both actual anchored fixed-point propagation and arc consistency.
    forbidden = {s for s in cheap if not any(
        (X >> (3*i)) & 7 for i in range(n) if s >> i & 1)}
    rounds = 0
    while True:
        live = [frozenset(p for p in d if not any(p & s == p for s in forbidden))
                for d in raw]
        assert all(live)
        new = forbidden | {s for s in cheap if any(
            all(not p & s for p in d) for d in live)}
        assert new <= F
        if new == forbidden:
            break
        forbidden = new
        rounds += 1
    assert forbidden == F
    assert all(any(p & q for q in e) for d in live for p in d for e in live)
    print('rooted 6-ring:',sum(stats.values()),'deletions; table',sorted(stats.items()),
          'fixedpoint rounds',rounds,'forbidden shores',len(forbidden),'PASS')


def exact_small(n):
    adj, cheap = data(n), intervals(n)
    full = (1 << n)-1
    # For threshold 5, every bag singleton is forbidden (size 3).
    pairs = [(s,full^s) for s in cheap if s < (full^s)]
    domains = {frozenset(p for _,p in components(adj,H) if p.bit_count() >= 2)
               for H in combinations(range(3*n),4)}
    mins = []
    for d in sorted(domains,key=len):
        if not any(e <= d for e in mins):
            mins.append(d)
    possible = 0
    for bits in product(range(2),repeat=len(pairs)):
        a = frozenset(p[b] for p,b in zip(pairs,bits))
        if any(s.bit_count() == 1 for s in a):
            continue
        if any(not (s&t) for s,t in combinations(a,2)):
            continue
        if all(full in d or not a.isdisjoint(d) for d in mins):
            possible += 1
    assert bool(possible) == (n == 5)
    print('unrooted ring',n,'possible orientations',possible,'PASS')


if __name__ == '__main__':
    root_certificate()
    for n in (4,5,6):
        exact_small(n)
