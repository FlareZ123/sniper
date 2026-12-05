#!/usr/bin/env python3
"""Independent exact numerical-semigroup ideal-power diagnostic.

Each entry is the least exponent in a residue class mod the multiplicity;
Dijkstra gets the actual Apery set, then min-plus translation by generators
computes all ideal powers, without assuming the proposed multiplication table.
"""
from heapq import heappop, heappush
from math import gcd


def apery(gens):
    e = min(gens)
    dist = [None] * e
    dist[0] = 0
    heap = [(0, 0)]
    while heap:
        w, r = heappop(heap)
        if dist[r] != w:
            continue
        for g in gens:
            q = (r+g) % e
            x = w+g
            if dist[q] is None or x < dist[q]:
                dist[q] = x
                heappush(heap, (x, q))
    if None in dist:
        raise ValueError('not numerical')
    return dist


def power_step(gens, prev):
    e = min(gens)
    return [min(prev[(r-g) % e]+g for g in gens) for r in range(e)]


def powers(gens):
    e = min(gens)
    vals = [apery(gens)]
    while len(vals) <= e+2:
        a = vals[-1]
        b = power_step(gens, a)
        vals.append(b)
        if b == [x+e for x in a]:
            r = len(vals)-2
            hilbert = [sum((y-x)//e for x,y in zip(a,b))
                       for a,b in zip(vals, vals[1:])]
            return r, hilbert, vals
    raise AssertionError('no stability')


def original():
    for gens, expected_r, expected_h, w in [
        ([4,7,17], 3, [1,3,3,4], [0,17,14,7]),
        ([4,21,51], 2, [1,3,4], [0,21,42,51]),
    ]:
        r,h,rows = powers(gens)
        assert (r,h,rows[0]) == (expected_r,expected_h,w), (gens,r,h,rows)
        print('original',gens,'r_x=',r,'H=',h,'Apery=',rows[0])


def family():
    ncases=0; nrows=0; nentries=0
    for e in range(4,101):
        w=[0,e+1]+[2*e+j for j in range(2,e)]
        gens=[e,e+1]+w[3:]
        r,h,rows=powers(gens)
        assert r==e-1 and rows[0]==w, (e,r,rows[0])
        for n,row in enumerate(rows):
            for j,a in enumerate(row):
                # Independent check of the order formula at the minimal
                # valuation of m^n and immediately below it.
                def order(s):
                    if s<w[j]:
                        return -1
                    k=(s-w[j])//e
                    if j<=2:
                        return j+k
                    return k+2 if k>=j-2 else k+1
                assert order(a)>=n and order(a-e)<n, (e,n,j,a)
                nentries+=1
        nrows+=len(rows)
        for d in range(2,9):
            if gcd(d,e)!=1:
                continue
            new_gens=[e]+[d*g for g in gens[1:]]
            rr,hh,rrs=powers(new_gens)
            ap=[0]*e
            for a in w:
                ap[(d*a)%e]=d*a
            assert rrs[0]==ap and rr==2 and hh==[1,e-1,e], (e,d,rr,hh,rrs[0])
            ncases+=1
    print('family PASS',ncases,'scaled cases,',nrows,'source power rows,',nentries,'exact threshold checks')


if __name__=='__main__':
    original()
    family()
