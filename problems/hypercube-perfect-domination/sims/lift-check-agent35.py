#!/usr/bin/env python3
"""Exact small instances and sampled local checks of the general PDS lift.
No external packages. Analytic proof is independent of this script.
"""
from itertools import product
from random import Random
from collections import Counter


def labels(n, S):
    L = {}
    for x in range(1 << n):
        mask = sum(1 << i for i in range(n) if (x ^ (1 << i)) in S)
        if x not in S:
            if mask.bit_count() != 1:
                return None
        else:
            D = ((1 << n) - 1) ^ mask
            L[x] = D
    for x, D in L.items():
        for i in range(n):
            if not (D >> i & 1):
                assert L[x ^ (1 << i)] == D
    return L


def lift(n, k, L):
    h = 1 << k
    N = h * (n + 1) - 1
    blockmask = (1 << h) - 1
    syndrome = [0] * (1 << h)
    for x in range(1, 1 << h):
        bit = x & -x
        syndrome[x] = syndrome[x ^ bit] ^ (bit.bit_length() - 1)
    parity = [x.bit_count() % 2 for x in range(1 << h)]

    def member(x):
        blocks = [(x >> (h * i)) & blockmask for i in range(n)]
        p = sum(parity[b] << i for i, b in enumerate(blocks))
        if p not in L:
            return False
        D = L[p]
        shift = ((p & D) ^ D) % h
        v = syndrome[((x >> (h * n)) << 1)]
        for i, b in enumerate(blocks):
            if D >> i & 1:
                v ^= syndrome[b]
        return v == shift

    return N, member


def full_check(n, k, L):
    h = 1 << k
    N, member = lift(n, k, L)
    S = {x for x in range(1 << N) if member(x)}
    LL = labels(N, S)
    assert LL is not None
    mass = Counter(D.bit_count() for D in LL.values())
    expected = Counter({h * (d + 1) - 1: a * (1 << ((h - 1) * (n + 1) - k))
                        for d, a in Counter(D.bit_count() for D in L.values()).items()})
    assert mass == expected


def base13():
    H = [v for v in product(range(3), repeat=3) if any(v) and next(t for t in v if t) == 1]
    assert len(H) == 13
    S = set()
    for x in range(1 << 13):
        if all(sum((1 if not (x >> i & 1) else -1) * H[i][j] for i in range(13)) % 3 == 0
               for j in range(3)):
            S.add(x)
    assert len(S) == 288
    for u in product(range(3), repeat=3):
        if not any(u):
            continue
        w = [sum(a*b for a,b in zip(u,v)) % 3 for v in H]
        x = sum(1 << i for i,z in enumerate(w) if z == 2)
        F = [i for i,z in enumerate(w) if z == 0]
        assert len(F) == 4
        for y in range(16):
            S.add(x | sum((y >> j & 1) << i for j,i in enumerate(F)))
    assert len(S) == 704
    L = labels(13, S)
    assert L is not None
    assert Counter(D.bit_count() for D in L.values()) == {13:288,9:416}
    return L


def main():
    tested = 0
    for n in range(1,4):
        for bits in range(1 << (1 << n)):
            L = labels(n, {x for x in range(1 << n) if bits >> x & 1})
            if L is None:
                continue
            full_check(n, 1, L)
            if n <= 2:
                full_check(n, 2, L)
            tested += 1
    print('all small base PDSs:', tested)
    L = base13()
    rng = Random(3513)
    for k in (1,2,3):
        h = 1 << k
        N, member = lift(13, k, L)
        for _ in range(1000):
            x = rng.randrange(1 << N)
            if not member(x):
                assert sum(member(x ^ (1 << i)) for i in range(N)) == 1
            else:
                assert sum(member(x ^ (1 << i)) for i in range(N)) in (0,4*h)
        factor = 1 << ((h-1)*14-k)
        assert (288*factor+416*factor)*128*h == 11*(1<<N)
        print('base13 lift',N,'sampled vertices 1000; exact mass identity')
    print('PASS')

if __name__ == '__main__':
    main()
