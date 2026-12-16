#!/usr/bin/env python3
"""Finite augmentation lemma for the Boyer--Goddard fixed-colour proof.
Only integer component profiles are enumerated, never random samples or graphs
of unknown completeness. See fixed-color-exact-complete-agent2.md, section 4.
"""
from functools import lru_cache
from itertools import product


def M(n):
    # Pinned unrestricted theorem: all connected orders <=20.
    assert 0 <= n <= 20
    return (n + 1) // 3


@lru_cache(None)
def partitions(n, lo=1):
    if n == 0:
        return ((),)
    return tuple((i,) + p for i in range(lo, n + 1)
                 for p in partitions(n - i, i))


def profiles8():
    out = {((8, 3),)}
    for r in range(1, 9):
        for pp in partitions(8 - r):
            # Removing r vertices from a connected subcubic graph.
            if len(pp) > 1 + 2*r:
                continue
            for vv in product(*(range(1) if n == 1 else range(1, M(n)+1)
                                for n in pp)):
                if sum(vv) > 2:  # every nonempty deletion saves >=1
                    continue
                if sum(2*(n == 2) + (n == 5 and v == 2)
                       for n, v in zip(pp, vv)) > 2*r:
                    continue  # global packing penalty, c=0
                out.add(tuple(sorted(zip(pp, vv))))
    # Four forbidden profiles, excluded analytically in the manuscript.
    forbidden = {
        ((1,0),(1,0),(1,0),(1,0),(2,1)),
        ((1,0),(1,0),(2,1),(2,1)),
        ((1,0),(1,0),(5,2)),
        ((1,0),(2,1),(4,1)),
    }
    assert forbidden <= out
    return sorted(out - forbidden)


def profiles5():
    out = set()
    for mask in range(32):
        left = {i for i in range(5) if mask >> i & 1}
        fr = []
        while left:
            todo = [left.pop()]
            count = 0
            while todo:
                u = todo.pop()
                count += 1
                for v in ((u+1)%5, (u-1)%5):
                    if v in left:
                        left.remove(v)
                        todo.append(v)
            fr.append((count, 2 if count == 5 else int(count > 1)))
        out.add(tuple(sorted(fr)))
    return sorted(out)


@lru_cache(None)
def aug(fr, t):
    """Upper bound after adding <=t mutually independent vertices.
    fr = sorted tuple of (order, exact isolation number) of surviving fragments.
    Enumerate the connected component containing the first fragment; if it
    contains >1 fragment, at least one new vertex is necessary. A component
    containing no fragment consists of a single isolated new vertex.
    """
    if not fr:
        return 0
    best = -1
    for mask in range(1, 1 << len(fr), 2):
        block = tuple(v for i, v in enumerate(fr) if mask >> i & 1)
        rem = tuple(v for i, v in enumerate(fr) if not (mask >> i & 1))
        size = sum(n for n, _ in block)
        if len(block) == 1:
            best = max(best, block[0][1] + aug(rem, t))
        for e in range(1, t+1):
            best = max(best, M(size+e) + aug(rem, t-e))
    return best


def main():
    P = {2: [(), ((1,0),), ((2,1),)], 5: profiles5(), 8: profiles8()}
    J3 = [(), ((1,0),), ((1,0),(1,0)), ((2,1),), ((3,1),)]
    assert tuple(map(len, P.values())) == (3, 8, 38)
    counts = dict(single2=0, single4=0, pair4=0, pairJ3=0)
    for k, pp in P.items():
        for a in pp:
            assert aug(a, 2) <= M(k), (k,a,2,aug(a,2))
            assert aug(a, 4) <= M(k)+1, (k,a,4,aug(a,4))
            counts['single2'] += 1
            counts['single4'] += 1
            for b in J3:
                assert aug(tuple(sorted(a+b)), 3) <= M(k)+2, (k,a,b)
                counts['pairJ3'] += 1
        for l, qq in P.items():
            if l < k:
                continue
            for a in pp:
                for b in qq:
                    assert aug(tuple(sorted(a+b)), 4) <= M(k)+M(l)+1, (k,l,a,b)
                    counts['pair4'] += 1
    print('profiles', {k: len(v) for k,v in P.items()}, 'checks', counts, 'PASS')


if __name__ == '__main__':
    main()
