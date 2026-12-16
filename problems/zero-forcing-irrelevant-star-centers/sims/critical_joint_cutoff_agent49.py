#!/usr/bin/env python3
"""Exact local and direct global replay for the k=3 exterior-mark obstruction."""
from itertools import combinations_with_replacement
from math import comb

BASE = [94, 81, 17, 1, 39, 80, 35]
PORT = (5, 49, 16)  # a, c, b; b is forbidden
ALLOW = 63
A, B = 27, 50
D1, D2 = 38, 43
EXPECTED = (27, 31, 38, 43, 46, 47, 50, 54, 57, 58, 59, 61, 62, 63)

def local_graph(leafless):
    g = BASE.copy()
    if leafless:
        g.append(42)
        for i in (1, 3, 5):
            g[i] |= 1 << 7
    return g

def feasible(g, s, u):
    return all((g[i] & s).bit_count() + sum(bool(u & (1 << j) and PORT[j] & (1 << i)) for j in (0, 1)) != 1
               for i in range(len(g)) if not s & (1 << i))

def subchoices(tab, s, u):
    return tuple(w for w in tab[u] if w & s == w)

def maximum(ws):
    assert ws
    r = 0
    for w in ws:
        r |= w
    assert r in ws
    return r

def graph(m):
    local = local_graph(True)
    h = len(local)
    g = [0] * (3 + h*m)
    for i in range(m):
        off = 3 + i*h
        for x in range(h):
            g[off+x] = local[x] << off
            for j in range(3):
                if PORT[j] & (1 << x):
                    g[off+x] |= 1 << j
                    g[j] |= 1 << (off+x)
    for i, row in enumerate(g):
        assert row.bit_count() >= 2
        for j in range(len(g)):
            assert bool(row & (1 << j)) == bool(g[j] & (1 << i))
    return g

def fort(g, f):
    return f != 0 and all((row & f).bit_count() != 1 for i, row in enumerate(g) if not f & (1 << i))

def clears(g, white):
    allv = (1 << len(g))-1
    while white:
        new = 0
        blue = allv ^ white
        while blue:
            bit = blue & -blue
            blue ^= bit
            n = g[bit.bit_length()-1] & white
            if n and not n & (n-1):
                new |= n
        if not new:
            return False
        white &= ~new
    return True

def minimal(g, f):
    if not fort(g, f):
        return False
    remain = f
    while remain:
        bit = remain & -remain
        remain ^= bit
        if not clears(g, f ^ bit):
            return False
    return True

def selection(fragments):
    return 3 | sum(s << (3+8*i) for i,s in enumerate(fragments))

def main():
    tab = [[s for s in range(64) if feasible(local_graph(True),s,u)] for u in range(4)]
    base = [[s for s in range(64) if feasible(local_graph(False),s,u)] for u in range(4)]
    assert tab == base
    assert tuple(tab[3]) == EXPECTED
    clean = [s for s in tab[3] if subchoices(tab,s,0) == (0,)]
    assert clean == [A,B]
    for s in tab[3]:
        ma,mc = (maximum(subchoices(tab,s,u)) for u in (1,2))
        assert (ma & PORT[1]).bit_count() >= 1
        if s == A:
            assert (mc & PORT[0]).bit_count() == 1 and (mc & PORT[2]).bit_count() == 1
        if s == B:
            assert (ma & PORT[2]).bit_count() == 1
    witness = (A,D1,D2,B)
    assert minimal(graph(4),selection(witness))
    counts = []
    for m in (4,5,6):
        g = graph(m)
        n = 0
        examples = []
        for ss in combinations_with_replacement(tab[3],m):
            n += 1
            if minimal(g,selection(ss)):
                examples.append(ss)
        assert n == comb(len(tab[3])+m-1,m)
        if m==4:
            assert tuple(sorted(witness)) in examples
        else:
            assert not examples
        counts.append((m,n,len(examples)))
    print('PASS 256 local feasibility checks; leafless guard preserves all; clean variants',clean)
    print('PASS direct minimal-fort bitset tests (copies, candidates, witnesses):',counts)

if __name__ == '__main__':
    main()
