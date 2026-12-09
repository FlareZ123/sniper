#!/usr/bin/env python3
"""Replay the exact circular-ladder arc consistency round count."""
from itertools import combinations
from math import ceil

def bits(s):
    while s:
        x = s & -s
        s -= x
        yield x.bit_length()-1

def components(s,A):
    while s:
        q = s & -s
        C = q
        while q:
            x = q & -q
            q -= x
            z = A[x.bit_length()-1] & s & ~C
            C |= z
            q |= z
        yield C
        s ^= C

def domains(m):
    A = [0]*(2*m)
    U = (1 << (2*m))-1
    E = [(2*i,2*i+1) for i in range(m)]
    E += [(2*i+j,2*((i+1)%m)+j) for i in range(m) for j in [0,1]]
    for u,v in E:
        A[u] |= 1 << v
        A[v] |= 1 << u
    ds = set()
    for d in combinations(range(2*m),4):
        D = sum(1 << v for v in d)
        opt = set()
        for C in components(U^D,A):
            p = 0
            for v in bits(C):
                p |= 1 << (v//2)
            if p.bit_count() >= 3:
                opt.add(p)
        ds.add(tuple(sorted(opt)))
    return ds

def first_empty(ds):
    alive = set(p for d in ds for p in d)
    r = 0
    while True:
        dds = [set(d)&alive for d in ds]
        if any(not d for d in dds):
            return r
        # Exact compatibility: intersection of rung projections.
        unions = []
        for d in dds:
            u = 0
            for p in d:
                u |= p
            unions.append(u)
        a = {p for p in alive if all(p&u for u in unions)}
        assert a != alive, "unexpected nonrejecting fixpoint"
        alive = a
        r += 1

for m in range(5,21):
    ds = domains(m)
    r = first_empty(ds)
    assert r == max(0,ceil((m-6)/4))
    print(m,len(ds),r)
print("PASS")
