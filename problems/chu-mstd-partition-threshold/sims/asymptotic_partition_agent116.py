#!/usr/bin/env python3
"""Construct an MSTD k-partition from a certified digit packing and sparse basis.
No external solver. Mathematical proof: agent116-asymptotic-optimal-threshold.md.
"""
from math import isqrt, log
from random import Random
import argparse

H = (0, 2, 3, 4, 7, 11, 12, 14)
A = tuple(x+2 for x in H)
B = tuple(sorted(17-x for x in H))
T = (H, tuple(x+6 for x in H))
M = 21
U = tuple(sorted(set(range(M)) - set().union(*map(set, T))))


def mstd(s):
    return len({x+y for x in s for y in s}) > len({x-y for x in s for y in s})


def packing(n, tiles=T, base=M):
    """Partition [0,n) into affine copies of H and residual points."""
    rest = sorted(set(range(base)) - set().union(*map(set, tiles)))
    power, j = 1, 0
    while power * base <= n:
        power *= base
        j += 1
    pos = 0
    def block(offset, step, depth):
        if depth == 0:
            return
        # First digit outside the residual set selects a tile.
        for high in range(base**(depth-1)):
            for t in tiles:
                yield tuple(offset+step*(base*high+x) for x in t)
        for r in rest:
            yield from block(offset+step*r, step*base, depth-1)
    while power:
        while pos+power <= n:
            yield from block(pos, 1, j)
            pos += power
        power //= base
        j -= 1


def reserved(n, d=None):
    N = n-1
    if d is None:
        d = 1+isqrt(n-1)  # ceil sqrt(n)
    assert d >= 1
    b = d+40
    if N < 2*b:
        raise ValueError('interval too short for the sparse-basis certificate')
    P = set(range(b, N-b+1, d))
    assert P
    return set(range(b)) | set(range(N-b+1, N+1)) | P


def construct(n, k):
    """Either output a certified k-partition or fail if this packing lacks tiles.
    The sufficient inequality in the proof guarantees success, not necessity.
    """
    if k < 3:
        raise ValueError('this certificate treats k >= 3')
    N = n-1
    R = reserved(n)
    classes = [A, tuple(N-x for x in B)]
    for t in packing(n):
        if len(classes) == k-1:
            break
        if not R.intersection(t):
            classes.append(t)
    if len(classes) != k-1:
        raise ValueError('not enough surviving tiles for this choice of n,k')
    used = set().union(*map(set, classes))
    classes.append(tuple(x for x in range(n) if x not in used))
    return classes


def test():
    assert mstd(H) and mstd(A) and mstd(B)
    assert U == (1,5,15,16,19)
    assert set(T[0]).isdisjoint(T[1])
    assert set(T[1]) <= set(range(M))
    alpha = log(5,21)
    for n in list(range(1,1000))+[21**j+i for j in (3,4) for i in (-1,0,1)]:
        tiles = list(packing(n))
        flat = [x for t in tiles for x in t]
        assert len(flat) == len(set(flat))
        assert all(0 <= x < n for x in flat)
        assert n-len(flat) <= 25*n**alpha+1e-8
        for t in tiles:
            d = (t[1]-t[0])//2
            assert d > 0 and tuple(t[0]+d*x for x in H) == t
    rng = Random(116)
    checked = 0
    for d in range(1,31):
        b = d+40
        for r in range(d):
            for q in (0,1,3):
                N = 2*b+q*d+r
                R = reserved(N+1,d)
                C = R - set(A) - {N-x for x in B}
                for _ in range(2):
                    sums = {x+y for x in C for y in C}
                    diffs = {x-y for x in C for y in C}
                    assert sums == set(range(2*N+1))-{5}
                    assert N-6 not in diffs and 6-N not in diffs
                    assert len(sums)>len(diffs)
                    C |= {x for x in range(b,N-b+1) if rng.random()<.2}
                    checked += 1
    for n in (1000,1234,10000):
        R = reserved(n)
        available = sum(not R.intersection(t) for t in packing(n))
        for k in (3, min(10,available+3),available+3):
            parts=construct(n,k)
            flat=[x for c in parts for x in c]
            assert len(parts)==k and len(flat)==n and set(flat)==set(range(n))
            assert all(mstd(c) for c in parts[:-1])
            if n<=1234:
                assert mstd(parts[-1])
    print('PASS: digit packing,',checked,'sparse-basis complements, concrete partitions')


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--test', action='store_true')
    parser.add_argument('--n',type=int)
    parser.add_argument('--k',type=int)
    args=parser.parse_args()
    if args.test:
        test()
    else:
        if args.n is None or args.k is None:
            parser.error('specify --test or --n and --k')
        for c in construct(args.n,args.k):
            print(' '.join(map(str,c)))
