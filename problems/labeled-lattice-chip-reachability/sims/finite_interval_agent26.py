#!/usr/bin/env python3
"""Diagnostics for the all-N interval theorem (no computational premise)."""
from functools import lru_cache
from itertools import product
import argparse


def check_firing_counts(limit):
    rows = diamonds = 0
    for n in range(1, limit + 1):
        q = [n // 2]
        while any(q):
            rows += 1
            assert q == q[::-1]
            half = q[:(len(q)+1)//2]
            assert all(x <= y and (x == 0 or x < y)
                       for x, y in zip(half, half[1:]))
            pad = [0] + q + [0]
            nxt = [(x+y)//2 for x, y in zip(pad, pad[1:])]
            for i, (x, y) in enumerate(zip(nxt, nxt[1:])):
                if x and y:
                    assert q[i] >= 2, (n, q, i)
                    diamonds += 1
            q = nxt
    return rows, diamonds


@lru_cache(None)
def moves(A, L, marked):
    q, rem = divmod(A, 2)
    out = []
    # z=0/1: marked chip goes north/east; z=-1: no marked chip.
    for z in (0, 1) if marked else (-1,):
        mn, me = int(z == 0), int(z == 1)
        for left in range(rem+1):
            for y in range(q+1):
                x = L-left-y
                if y+mn <= x and x+me <= q:
                    out.append((x, y, z))
    return tuple(out)


def rank_edges(n, r):
    arrivals = [n]
    states = {((r-1,), 0)}
    vertices, edges = {(0, 0)}, set()
    d = 0
    while states:
        out = set()
        for counts, pos in states:
            lists = [moves(a, l, i == pos)
                     for i, (a,l) in enumerate(zip(arrivals,counts))]
            for choices in product(*lists):
                direction = choices[pos][2]
                assert direction in (0,1)
                j = pos + direction
                edges.add((d, pos, direction))
                vertices.add((d+1, j))
                low = [0]*(d+2)
                for i,(x,y,_) in enumerate(choices):
                    low[i] += y
                    low[i+1] += x
                out.add((tuple(low), j))
        states = out
        q = [x//2 for x in arrivals]
        arrivals = [x+y for x,y in zip([0]+q,q+[0])]
        d += 1
    return vertices, edges


def check_intervals(limit):
    vcount = ecount = 0
    for n in range(1,limit+1):
        vr, er = {}, {}
        for r in range(1,n+1):
            vs, es = rank_edges(n,r)
            for v in vs: vr.setdefault(v, []).append(r)
            for e in es: er.setdefault(e, []).append(r)
        for vals in (vr,er):
            for key,rs in vals.items():
                assert rs == list(range(rs[0],rs[-1]+1)), (n,key,rs)
        vcount += len(vr)
        ecount += len(er)
    return vcount, ecount


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--counts',type=int,default=2048)
    p.add_argument('--ranks',type=int,default=24)
    a=p.parse_args()
    print('strict rows and diamonds:', *check_firing_counts(a.counts), flush=True)
    print('vertex and directed-edge intervals:', *check_intervals(a.ranks), flush=True)
    print('PASS')
