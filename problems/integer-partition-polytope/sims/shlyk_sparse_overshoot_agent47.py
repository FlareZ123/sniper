#!/usr/bin/env python3
"""Exact diagnostics for the sparse-residue collision theorem (Agent47).
No asymptotic or proof premise depends on these finite tests.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from random import Random


def signed_patterns(d):
    for z in product((-1, 0, 1), repeat=d):
        yield z, sum(v != 0 for v in z)


def collision_free(w, m):
    a = {0}
    for wi, mi in zip(w, m):
        b = {v + j * wi for v in a for j in range(mi + 1)}
        if len(b) != len(a) * (mi + 1):
            return False
        a = b
    return True


def check_sparse_bound(count, num, den, s):
    if num < den:
        return
    p = 1 << s
    assert count**p * den**(p - 1) <= (25*s)**p * num**(p - 1)


def check_fiber(w, m):
    d = len(w)
    n = sum(a*b for a, b in zip(w, m))
    M = 1 << (d - 1)
    assert collision_free(w, m)
    L = 0
    E = set()
    for i, wi in enumerate(w):
        v = w[:i] + w[i+1:]
        sums = [0]
        for a in v:
            sums += [u+a for u in sums]
        assert len(set(sums)) == M
        residue = Counter(a % wi for a in sums)
        P = sum(r*(r-1)//2 for r in residue.values())
        observed = 0
        by_q = defaultdict(int)
        sparse_q = [set() for _ in range(d)]
        sparse_mass = [0] * d
        for z, s in signed_patterns(d-1):
            vdot = -sum(a*b for a,b in zip(v,z))
            if vdot <= 0 or vdot % wi:
                continue
            q = vdot // wi
            assert q > m[i]
            zfull = z[:i] + (q,) + z[i:]
            assert zfull not in E
            E.add(zfull)
            assert sum(a*b for a,b in zip(w,zfull)) == 0
            assert all(a+b >= 0 for a,b in zip(m,zfull))
            weight = 1 << (d-1-s)
            observed += weight
            by_q[q] += weight
            for S in range(s,d):
                sparse_q[S].add(q)
                sparse_mass[S] += weight
        assert observed == P
        assert all(v <= M for v in by_q.values())
        for S in range(1,d):
            assert sparse_mass[S] <= M*len(sparse_q[S])
            check_sparse_bound(len(sparse_q[S]), sum(v), wi, S)
        L += P
    H = M * sum(Fraction(1,a) for a in w)
    assert Fraction(L, M) >= (H-d)/2
    assert H >= Fraction(M*d*d, n)
    return len(E)


def main():
    fibers = 0
    directions = 0
    for d in range(2, 6):
        for w in combinations(range(1, 17), d):
            m = (1,)*d
            if collision_free(w,m):
                directions += check_fiber(w,m)
                fibers += 1
    rng = Random(471203)
    for _ in range(1000):
        d = rng.randrange(3,8)
        w = tuple(sorted(rng.sample(range(1, 500),d)))
        m = tuple(rng.randrange(1,4) for _ in w)
        if collision_free(w,m):
            directions += check_fiber(w,m)
            fibers += 1
    for w in [(3,5,24,41,42,53),(21,27,62,64,74,75,134),
              (1,2,4,8,16,32,64,128),(2,3,4,8,16,32,64,128)]:
        directions += check_fiber(w,(1,)*len(w))
        fibers += 1
    sparse = 0
    for _ in range(200):
        d = rng.randrange(1,9)
        D = rng.randrange(1,14)
        a = [rng.randrange(1,50) for _ in range(d)]
        levels = [set() for _ in range(d+1)]
        for z,s in signed_patterns(d):
            vdot = sum(x*y for x,y in zip(a,z))
            levels[s].add(vdot)
        cum = {0}
        for s in range(1,d+1):
            cum |= levels[s]
            rcount = Counter(vdot % D for vdot in cum)
            for count in rcount.values():
                check_sparse_bound(count,sum(a),D,s)
                sparse += 1
    print(f'PASS collision-free fibers={fibers} distinct-single-overshoots={directions} shifted-sparse-counts={sparse}')


if __name__ == '__main__':
    main()
