#!/usr/bin/env python3
"""Finite diagnostics for the elementary-abelian alphabet theorem.
No finite computation is used in the proof for k >= 4.
"""
from collections import deque
from random import Random


def sign(c, x):
    return 1 - 2 * ((c & x).bit_count() & 1)


def walsh_space(n, maps):
    dep = [0] * n
    for f in maps:
        for c in range(1, n):
            for d in range(n):
                if sum(sign(c, f[x]) * sign(d, x) for x in range(n)):
                    dep[c] |= 1 << d
    reach = 1
    while True:
        old = reach
        for c in range(1, n):
            if dep[c] & reach:
                reach |= 1 << c
        if old == reach:
            return {c for c in range(1, n) if not (reach >> c) & 1}


def minimum_rank(n, maps):
    # Images are bit sets. Canonicalize up to translation, since translations
    # are retained, but try every translated representative before each map.
    def move(S, f):
        out = 0
        while S:
            b = S & -S
            out |= 1 << f[b.bit_length() - 1]
            S -= b
        return out
    translations = [tuple(x ^ a for x in range(n)) for a in range(n)]
    def canonical(S):
        return min(move(S, t) for t in translations)
    start = (1 << n) - 1
    seen = {start}
    todo = deque([start])
    best = n
    while todo:
        S = todo.popleft()
        best = min(best, S.bit_count())
        if best == 1:
            return 1
        for R in {move(S, t) for t in translations}:
            for f in maps:
                T = canonical(move(R, f))
                if T not in seen:
                    seen.add(T)
                    todo.append(T)
    return best


def span(S):
    L = {0}
    for c in S:
        L |= {c ^ d for d in L}
    return L


def quotient(n, maps, K):
    # Choose an explicit linear complement to K and identify its basis with bits.
    H = [0]
    HK = set(K)
    for a in range(1, n):
        if a not in HK:
            H += [a ^ b for b in H]
            HK = {h ^ k for h in H for k in K}
    assert len(H) * len(K) == n
    idx = {h ^ k: i for i, h in enumerate(H) for k in K}
    result = []
    for f in maps:
        g = tuple(idx[f[h]] for h in H)
        assert all(idx[f[h ^ k]] == g[i] for i, h in enumerate(H) for k in K)
        result.append(g)
    return len(H), result


def arithmetic():
    cases = 0
    for k in range(4, 101):
        n = 1 << k
        for w in range(1, k):
            for l in range(1, w + 1):
                q, s, e = 1 << l, 1 << (k-l), w-l
                if w >= q:
                    continue
                for j in range(1, l + 1):
                    r = 1 << j
                    if r > w+1 or (r > 2 and r-1 > 3*e):
                        continue
                    cases += 1
                    if q == r:
                        if w != q-1:
                            continue
                        if (k,q,s) == (4,4,4):
                            continue
                        assert s//2 + (s >= 8) >= k, (k,w,l,r)
                    elif s >= 8 or (s == 4 and r == 2):
                        surplus = n//r-q-s+w+1
                        assert surplus >= k-1, (k,w,l,r,surplus)
                    elif s == 4 and r == 4:
                        assert e == 1 and k >= 5
                        sprime = n//4
                        assert sprime//2 + (sprime >= 8) >= k
                    elif s == 2:
                        assert e == 0 and r == 2 and w == k-1
                        assert 3*n//4-w+1 <= n-k
                        assert n//4 >= k
                    else:
                        raise AssertionError((k,w,l,r))
    return cases


def diagnostics():
    rng = Random(20261202)
    checked = nonsync = triple = collision = 0
    for n, trials in [(4, 100), (8, 120), (16, 90)]:
        k = n.bit_length()-1
        for t in range(trials):
            l0 = rng.randrange(1,k)
            s0, q0 = 1 << (k-l0), 1 << l0
            # Random maps preserving a quotient. Some induce permutations;
            # others act on the quotient by arbitrary maps. Also insert a
            # collapse on each coset in half the tests.
            maps = []
            for z in range(rng.randint(1,3)):
                g = list(range(q0))
                if t % 3:
                    rng.shuffle(g)
                else:
                    g = [rng.randrange(q0) for _ in g]
                maps.append(tuple(s0*g[x//s0]+rng.randrange(s0) for x in range(n)))
            if t % 2:
                maps.append(tuple(x//s0*s0 for x in range(n)))
            W = walsh_space(n,maps)
            r = minimum_rank(n,maps)
            assert (r == 1) == (not W)
            assert n % r == 0 and r <= len(W)+1
            checked += 1
            if not W:
                continue
            nonsync += 1
            L = span(W)
            K = {x for x in range(n) if all(sign(c,x) == 1 for c in W)}
            q, qm = quotient(n,maps,K)
            assert q == len(L) and q*len(K) == n
            assert minimum_rank(q,qm) == r
            if r > 2:
                e = len(W)-(q.bit_length()-1)
                assert r-1 <= 3*e
                triple += 1
            # Arbitrary map to quotient; check the mixed-fiber lower bound
            # on distinct differences outside K exactly.
            g = [rng.randrange(q) for _ in range(n)]
            C = {x^y for x in range(n) for y in range(x)
                 if x^y not in K and g[x] == g[y]}
            if C:
                assert 2*len(C) >= len(K)
                collision += 1
    return checked,nonsync,triple,collision


if __name__ == '__main__':
    print('arithmetic branches:', arithmetic())
    print('literal image/Walsh, nonsync, triple, collision:', diagnostics())
