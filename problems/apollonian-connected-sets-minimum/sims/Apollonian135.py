#!/usr/bin/env python3
"""Finite exact certificates for the all-order 3-tree signature inequalities.

Read proof.md for the difference-recurrence argument that makes these finite
integer checks sufficient for ALL branch lengths. No numerical LP, floating
point arithmetic, or sampling is used. Python 3 standard library only.
"""
from itertools import product, permutations
from functools import lru_cache
from math import prod

MASKS = range(1, 8)
PERMS = tuple(permutations(range(3)))
PM = tuple(tuple(sum(1 << p[i] for i in range(3) if s >> i & 1)
                 for s in range(8)) for p in PERMS)
UP = tuple(tuple(s for s in MASKS if u >> (s-1) & 1)
           for u in range(1, 128)
           if all(not (u >> (s-1) & 1) or all(u >> (t-1) & 1
                     for t in MASKS if s & t == s) for s in MASKS))
assert len(UP) == 18 and UP[-1] == tuple(MASKS)
RET = tuple(tuple(sum(1 << j for j, i in enumerate(x for x in range(3) if x != d)
                      if s >> i & 1) for s in range(8)) for d in range(3))

@lru_cache(None)
def abc(n):
    if n == 0:
        return 1, 1, 1
    a, b, c = abc(n-1)
    return 1+c, a+c, b+c

@lru_cache(None)
def path(n, p):
    a = abc(n)
    return (1,) + tuple(a[PM[p][s].bit_length()-1] for s in MASKS)


def tri(A):
    return (1,) + tuple(prod(A[d][RET[d][s]] for d in range(3))
                        + prod(A[d][RET[d][s] | 4] for d in range(3))
                        for s in MASKS)


def parallel(A):
    return tuple(prod(a[s] for a in A) for s in range(8))


def corner_grid(branches, operation):
    """branches: -1 denotes empty, 0..5 denote positive-length orientations.

    Return (base comparison grids, axes) with rows indexed by 0,1,2,3 in
    each active axis (lengths 1,2,3,4). Replace each nonzero coordinate by
    the adjacent forward difference, in every axis, using unmodified values
    for that axis. Last index is the output comparator orientation.
    """
    axes = tuple(i for i, b in enumerate(branches) if b != -1)
    pts = tuple(product(range(4), repeat=len(axes)))
    gaps = {}
    for t in pts:
        m = [0]*len(branches)
        for i,j in zip(axes,t): m[i] = j+1
        S = operation(tuple(path(k, max(0,b)) for k,b in zip(m,branches)))
        n = sum(m) + (operation is tri)
        gaps[t] = tuple(tuple(sum(S[s]-path(n,p)[s] for s in U) for U in UP)
                        for p in range(6))
    raw_base = gaps[(0,)*len(axes)][0][-1]
    for d in range(len(axes)):
        prev = gaps
        gaps = {}
        for t in pts:
            if t[d] == 0:
                gaps[t] = prev[t]
            else:
                t0 = t[:d]+(t[d]-1,)+t[d+1:]
                gaps[t] = tuple(tuple(x-y for x,y in zip(a,b))
                                for a,b in zip(prev[t],prev[t0]))
    return gaps, raw_base


def check():
    witnesses = {}
    counts = {}
    minstrict = {}
    for name,k,op in [('tetra',3,tri),('parallel',2,parallel)]:
        cases = product(range(-1,6),repeat=k)
        ncases = nchecks = 0
        mins = None
        table = []
        for bs in cases:
            gaps, base = corner_grid(bs,op)
            valid = [p for p in range(6) if all(x>=0 for g in gaps.values() for x in g[p])]
            assert valid, (name,bs)
            p = valid[0]
            table.append(p)
            assert all(x>=0 for g in gaps.values() for x in g[p])
            if sum(b>=0 for b in bs) >= 2:
                # total gap is independent of output orientation.
                assert base > 0, (name,bs,base)
                mins = base if mins is None else min(mins,base)
            ncases += 1
            nchecks += len(UP)*len(gaps)
            witnesses[name,bs] = p
        counts[name] = (ncases,nchecks)
        minstrict[name] = mins
        print(f'{name}: {ncases} oriented branch cases, {nchecks} selected-witness mixed differences; minimum positive total base gap = {mins}')
        if __import__('sys').argv[1:] == ['--witnesses']:
            print('witness table:', ','.join(map(str,table)))
    return witnesses

if __name__ == '__main__':
    check()
