#!/usr/bin/env python3
"""Explicit 21-adic MSTD packing + protected sumset basis.
No solver or probabilistic search is needed. Coordinates start at zero.
"""
from itertools import chain
from math import isqrt
import argparse

H = (0, 2, 3, 4, 7, 11, 12, 14)
SEEDS = (H, (6, 8, 9, 13, 16, 17, 18, 20))
HOLES = (1, 5, 10, 15, 19)
LEFT = frozenset((2, 4, 5, 6, 9, 13, 14, 16))
RIGHT_REFLECTED = frozenset((3, 5, 6, 10, 13, 14, 15, 17))


def excess(xs):
    xs = tuple(xs)
    return len({x+y for x in xs for y in xs}) - len({x-y for x in xs for y in xs})


def power_packing(t, offset=0, step=1):
    """Disjoint 8-sets in offset+step*[0,21**t), leaving exactly 5**t points."""
    if t == 0:
        return
    for j in range(21**(t-1)):
        for seed in SEEDS:
            yield tuple(offset+step*(21*j+x) for x in seed)
    for h in HOLES:
        yield from power_packing(t-1, offset+step*h, 21*step)


def base_blocks(n):
    """Decompose [0,n) into consecutive complete base-21 blocks."""
    assert n >= 0
    offset = 0
    while n:
        t, b = 0, 1
        while 21*b <= n:
            t, b = t+1, 21*b
        yield t, offset
        n -= b
        offset += b


def packing(n):
    for t, offset in base_blocks(n):
        yield from power_packing(t, offset)


def residual_count(n):
    return sum(5**t for t, _ in base_blocks(n))


def protected_basis(n):
    """A,B and S with S subset C=[0,n)\\(A union B), S+S=C+C."""
    assert n >= 64
    N = n-1
    A, B = LEFT, frozenset(N-x for x in RIGHT_REFLECTED)
    assert A.isdisjoint(B)
    M = n-36
    q = isqrt(M-1)+1
    base = set(range(q)) | set(range(0,M,q))
    core = base | {M-1-x for x in base}
    S = {18+x for x in core}
    S |= (set(range(36)) | set(range(N-35,N+1))) - A - B
    assert S.isdisjoint(A|B)
    assert len(S) <= 72+4*q
    return A,B,frozenset(S)


def partition(n,k):
    """Return k MSTD classes, or None if this particular sufficient construction fails."""
    if n < 64 or k < 3:
        return None
    A,B,S = protected_basis(n)
    forbidden = A|B|S
    tiles=[]
    if k > 3:
        for row in packing(n):
            if forbidden.isdisjoint(row):
                tiles.append(frozenset(row))
                if len(tiles) == k-3:
                    break
        if len(tiles) != k-3:
            return None
    C = frozenset(range(n)).difference(A,B,*tiles)
    assert S <= C
    return [A,B,*tiles,C]


def test():
    assert all(len(s)==8 and excess(s)==1 for s in SEEDS)
    assert sorted(chain.from_iterable(SEEDS+ (HOLES,)))==list(range(21))
    assert excess(LEFT)==excess(RIGHT_REFLECTED)==1
    L = set(range(32))-LEFT
    R = set(range(32))-RIGHT_REFLECTED
    assert set(range(32))-{x+y for x in L for y in L}=={5}
    assert set(range(32))-{x+y for x in R for y in R}==set()
    assert set(range(16))-{x+y for x in L for y in R}=={6}
    checked = 0
    for n in list(range(1,501))+[777,1023,9261,10000,19457,20000]:
        rows=list(packing(n))
        used=set(chain.from_iterable(rows))
        assert len(used)==8*len(rows)
        assert all(0<=x<n for x in used)
        assert n-len(used)==residual_count(n)
        if n<=500:
            for row in rows:
                assert excess(row)==1
        if n>=64:
            A,B,S=protected_basis(n)
            C=set(range(n))-A-B
            if n<=500 or n in [777,1023]:
                assert {x+y for x in S for y in S}=={x+y for x in C for y in C}
                assert excess(C)==1
                checked += 1
            good = sum((A|B|S).isdisjoint(r) for r in rows)
            assert good>=len(rows)-len(A|B|S)
            for k in {3,3+good,3+good//2}:
                parts=partition(n,k)
                assert parts is not None and len(parts)==k
                assert set(chain.from_iterable(parts))==set(range(n))
                assert sum(map(len,parts))==n
                assert S<=parts[-1]
                if n<=100 or n in [777,1023]:
                    assert all(excess(p)>0 for p in parts)
    print('PASS: 506 interval packings,',checked,'exact sum-basis and dense-fringe checks, 3 target counts per eligible interval; no solver')
    for n in [1000,10000,100000,1000000]:
        A,B,S=protected_basis(n)
        h=residual_count(n)
        guaranteed=max(3,3+(n-h)//8-len(A|B|S))
        print(f'n={n} holes={h} protected={len(A|B|S)} guaranteed_k={guaranteed} overhead={n-8*guaranteed}')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--test',action='store_true')
    p.add_argument('n',type=int,nargs='?')
    p.add_argument('k',type=int,nargs='?')
    a=p.parse_args()
    if a.test: test()
    else:
        assert a.n is not None and a.k is not None
        result=partition(a.n,a.k)
        if result is None:
            raise SystemExit('Not enough eligible tiles for this construction (not an impossibility proof)')
        for part in result: print(*sorted(part))
