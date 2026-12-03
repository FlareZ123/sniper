#!/usr/bin/env python3
"""Polynomial maximal mixed-fort supports in annotated PSD quotients."""
from itertools import product
from random import Random
from psd_module_profiles_agent27 import bits, comps, supports, quotient, mixed


def maximal_mixed_supports(Q, cd):
    """Return the disjoint maximal feasible connected supports (bit masks).

    At most len(Q) rounds remove a vertex. Counts for each round can be
    accumulated by scanning all quotient edges once; O(w(w+m)) time,
    O(w+m) working space for adjacency lists.
    """
    n = len(Q)
    live = sum(1 << i for i,(c,d) in enumerate(cd) if c)
    while True:
        bad = 0
        keep = []
        for C in comps(Q, live):
            if C.bit_count() == 1:
                bad |= C
                continue
            counts = {}
            for j in bits(C):
                c = cd[j][0]
                for i in bits(Q[j]):
                    e, old = counts.get(i, (0,0))
                    counts[i] = (min(2,e+c), 1 << j)
            for i,(e,jmask) in counts.items():
                if e == 1 and (not (C >> i & 1) or not cd[i][1]):
                    bad |= jmask
            keep.append(C)
        if not bad:
            return tuple(sorted(keep))
        live &= ~bad


def mixed_peeling(Q, cd):
    return sum(maximal_mixed_supports(Q, cd))


def brute_maximal(Q, cd):
    live = sum(1 << i for i,(c,d) in enumerate(cd) if c)
    F = []
    for C in supports(Q):
        if C & ~live:
            continue
        for i,(_,d) in enumerate(cd):
            e = sum(cd[j][0] for j in bits(Q[i] & C))
            if e == 1 and (not (C >> i & 1) or not d):
                break
        else:
            F.append(C)
    return tuple(sorted(C for C in F if not any(C != D and C & D == C for D in F)))


def main():
    annotations = ((0,0),(1,0),(1,1),(2,0),(2,1))
    exhaustive = 0
    for n in range(1,5):
        for e in range(1 << (n*(n-1)//2)):
            Q = quotient(n,e)
            for cd in product(annotations, repeat=n):
                ans = maximal_mixed_supports(Q,cd)
                assert ans == brute_maximal(Q,cd), (Q,cd,ans)
                assert sum(ans) == mixed(Q,cd)
                exhaustive += 1
    rng = Random(271204)
    random = 0
    for _ in range(6000):
        n = rng.randint(5,11)
        p = rng.random()
        A = [0]*n
        for i in range(n):
            for j in range(i):
                if rng.random() < p:
                    A[i] |= 1 << j
                    A[j] |= 1 << i
        Q = tuple(A)
        cd = tuple(rng.choice(annotations) for _ in Q)
        ans = maximal_mixed_supports(Q,cd)
        assert ans == brute_maximal(Q,cd), (Q,cd,ans)
        random += 1
        supports.cache_clear()
    print(f'PASS {exhaustive} exhaustive and {random} random annotated quotients; exact maximal supports')
    n=1000
    P=tuple((1 << (i-1) if i else 0)|(1 << (i+1) if i+1<n else 0) for i in range(n))
    assert maximal_mixed_supports(P, ((1,0),)*n) == ()
    K=tuple(((1 << n)-1) ^ (1 << i) for i in range(n))
    assert maximal_mixed_supports(K, ((2,0),)*n) == ((1 << n)-1,)
    print('PASS 1,000-module path and complete quotient stress tests')


if __name__ == '__main__':main()
