#!/usr/bin/env python3
"""Exact finite census, and regression tests for uniform analytic construction."""
from itertools import combinations
from math import comb

def sumset_mask(a, h):
    bits = 1
    for _ in range(h):
        nxt = 0
        for x in a:
            nxt |= bits << x
        bits = nxt
    return bits

def missing_if_full_fringe(a, b, h):
    bits = sumset_mask(a, h)
    edge = (1 << (b+1)) - 1
    if bits & edge != edge or bits >> ((h-1)*b) != edge:
        return None
    if bits == (1 << (h*b+1)) - 1:
        return None
    return tuple(i for i in range(b+1,(h-1)*b) if not ((bits >> i)&1))

W = (0,1,2,5,13,14,16,17)
REF = tuple(sorted(17-a for a in W))
EXPECTED = [(17,W,(25,)),(17,REF,(26,))]
def cardinality_census():
    expect_counts = {4:7,5:91,6:2300,7:82251,8:4187106}
    for k in range(4,9):
        hits = []
        checked = 0
        maxb = (comb(k+2,3)-2)//2
        for b in range(k-1,maxb+1):
            for ext in combinations(range(2,b-1),k-4):
                a = (0,1,*ext,b-1,b)
                checked += 1
                miss = missing_if_full_fringe(a,b,3)
                if miss is not None:
                    hits.append((b,a,miss))
        print("cardinality",k,"checked",checked,"hits",hits,flush=True)
        assert checked == expect_counts[k]
        assert hits == (EXPECTED if k==8 else [])
def diameter_census():
    count = 0
    hits = []
    for b in range(3,18):
        for mask in range(1 << (b-3)):
            a = (0,1,*(i+2 for i in range(b-3) if (mask>>i)&1),b-1,b)
            count += 1
            miss = missing_if_full_fringe(a,b,3)
            if miss is not None:
                hits.append((b,a,miss))
    print("diameter checked",count,"hits",hits,flush=True)
    assert count == 32767 and sorted(hits) == sorted(EXPECTED)
def construction_tests():
    checked = 0
    for h in range(3,41):
        for g in (max(2,h-2),max(2,h-2)+1):
            p = 2*g+1
            b = h*p+g
            t = (2*h-1)*p
            a = sorted(set(range(g+1)) | {p} | {b-r for r in range(2*g+1) if r!=g})
            assert b<t<(h-1)*b
            assert sumset_mask(a,h) == ((1 << (h*b+1))-1) ^ (1 << t)
            if h<=10:
                for w in range(1,4):
                    m=h*w+1
                    bb=m*b+w
                    aa=sorted({m*x+y for x in a for y in range(w+1)})
                    expected=((1 << (h*bb+1))-1) ^ (((1<<m)-1)<<(m*t))
                    assert sumset_mask(aa,h)==expected
                    assert bb<m*t and m*(t+1)-1<(h-1)*bb
            checked+=1
    print("construction parameter pairs",checked,"PASS",flush=True)
if __name__=="__main__":
    cardinality_census()
    diameter_census()
    construction_tests()
    print("ALL EXACT TESTS PASS")
