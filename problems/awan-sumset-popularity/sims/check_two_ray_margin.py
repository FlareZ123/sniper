#!/usr/bin/env python3
"""Exact regression for the five-point two-primitive-ray characterization."""
from collections import Counter, defaultdict
from itertools import combinations
from math import comb, gcd


def comps(h, k):
    if k == 1:
        yield (h,)
    else:
        for a in range(h + 1):
            for b in comps(h - a, k - 1):
                yield (a,) + b


def weight(z):
    assert sum(z) == 0
    return sum(max(0, v) for v in z)


def direction(z):
    g = gcd(*z)
    z = tuple(v // g for v in z)
    return z if next(v for v in z if v) > 0 else tuple(-v for v in z)


def literal(A, C):
    fibers = defaultdict(list)
    for z in C:
        fibers[sum(a*b for a, b in zip(A, z))].append(z)
    rays = set()
    for F in fibers.values():
        # Every difference of two compositions is a literal active relation.
        for x, y in combinations(F, 2):
            rays.add(direction(tuple(a-b for a, b in zip(x, y))))
    return len(C) - len(fibers), rays


def construct(h, s, t):
    u, v = h*h+1, h*h+2
    c = s*u+1
    # Coordinates intentionally retain the order of the proof.
    return (c-s*u, c-(s-1)*u, c, c+t*v, c+(t-1)*v)


def main():
    tested, two, margins = 0, 0, Counter()
    for h in range(2, 6):
        C = list(comps(h, 5))
        for A in combinations(range(1, 16), 5):
            D, rays = literal(A, C)
            tested += 1
            if len(rays) != 2:
                continue
            d, e = rays
            s, t = weight(d), weight(e)
            m = s+t-h-1
            assert s >= 2 and t >= 2 and m >= 1
            assert D == comb(h-s+4, 4)+comb(h-t+4, 4)
            for sign in (-1, 1):
                cancellation = sum(min(abs(x), abs(y)) for x, y in zip(d, e) if sign*x*y < 0)
                assert cancellation <= m
                assert weight(tuple(x+sign*y for x,y in zip(d,e))) == s+t-cancellation
            two += 1
            margins[m] += 1
    construction_count = 0
    for h in range(2, 15):
        C = list(comps(h, 5))
        for s in range(2, h+1):
            for t in range(s, h+1):
                if s+t < h+2:
                    continue
                d = (s-1, -s, 1, 0, 0)
                e = (0, 0, 1, t-1, -t)
                A = construct(h,s,t)
                assert len(set(A)) == 5
                D, rays = literal(A,C)
                assert rays == {direction(d), direction(e)}
                assert D == comb(h-s+4,4)+comb(h-t+4,4)
                construction_count += 1
    pair_counts = 0
    for h in range(2, 151):
        low = (h+99)//100
        T = [(a,b) for a in range(low,h) for b in range(a,h) if a+b<=h-2]
        n = h-2-2*low
        assert len(T) == (n+2)**2//4 if n >= 0 else len(T) == 0
        seen = set()
        for a,b in T:
            D = comb(a+4,4)+comb(b+4,4)
            key = (a+b,D)
            assert key not in seen
            seen.add(key)
        pair_counts += len(T)
    s,r = 38,17
    for j in range(31):
        assert s*s-5*r*r == -1
        x,y,z,w = 2*s-r,3*r+s,2*s+r,3*r-s
        a,b,c,d = ((v-5)//2 for v in (x,y,z,w))
        h = 3*s+2*r-8
        assert 100*min(a,b,c,d) >= h
        assert max(a+b,c+d) <= h-2
        D = comb(a+4,4)+comb(b+4,4)
        assert D == comb(c+4,4)+comb(d+4,4)
        assert sorted((a,b)) != sorted((c,d))
        if j%3 == 0:
            assert D%19 == 14
        s,r = 9*s+20*r,4*s+9*r
    print(f'PASS {tested} literal sets, {two} two-ray sets, margins {dict(sorted(margins.items()))}; '
          f'{construction_count} literal constructions; {pair_counts} triangular pair checks; 31 Pell steps')


if __name__ == '__main__':
    main()
