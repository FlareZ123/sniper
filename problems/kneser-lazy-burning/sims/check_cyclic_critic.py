#!/usr/bin/env python3
"""Literal synchronous partition closure; no modular shortcuts in step()."""
from functools import lru_cache
from itertools import combinations
from math import comb


def mask(xs):
    return sum(1 << x for x in xs)


def gaps(xs, m):
    xs = sorted(xs)
    return [b-a for a,b in zip(xs, xs[1:])] + [m+xs[0]-xs[-1]]


def run(r, k, finish):
    n, m = r*k, r*k-1
    full = (1 << n)-1
    vertices = {mask(a) for a in combinations(range(n), k)}
    s0 = {mask((i+j) % m for j in range(k)) for i in range(m)}
    zsets = {mask(a) | (1 << m) for a in combinations(range(m), k-1)
             if all(d % k == 1 for d in gaps(a,m))}
    rims = {mask(a) for a in combinations(range(m), k)
            if sorted(d % k for d in gaps(a,m)) == [0]+[1]*(k-1)}
    assert len(s0) == m
    assert len(zsets)*(k-1) == m*comb(r+k-3,k-2)
    assert len(rims) == m*comb(r+k-3,k-1)

    def step(burned):
        by_point = [[] for _ in range(n)]
        for b in sorted(burned):
            for i in range(n):
                if b >> i & 1:
                    by_point[i].append(b)

        @lru_cache(None)
        def tiled(rem):
            if not rem:
                return True
            i = (rem & -rem).bit_length()-1
            return any(tiled(rem ^ b) for b in by_point[i] if rem & b == b)

        return burned | {v for v in vertices-burned if tiled(full ^ v)}

    s1 = step(s0)
    s2 = step(s1)
    assert s1 == s0 | zsets, (r,k,1)
    assert s2 == rims | zsets, (r,k,2)
    trace = [len(s0),len(s1),len(s2)]
    if finish is not None:
        cur = s2
        for _ in range(2,finish):
            assert cur != vertices
            cur = step(cur)
            trace.append(len(cur))
        assert cur == vertices, (r,k,finish)
    print(f'r={r:2}, k={k}: {trace}, total={len(vertices)}')
    return len(vertices)


if __name__ == '__main__':
    cases = [(r,2,2) for r in range(3,11)]
    cases += [(3,3,4)]+[(r,3,3) for r in range(4,9)]
    cases += [(3,4,None),(4,4,None),(3,5,None),(3,6,None)]
    total = sum(run(*case) for case in cases)
    print(f'PASS {len(cases)} cases, {total} vertices')
