#!/usr/bin/env python3
"""Exact forest-area and marked-depth checks for the packing refinement."""
from collections import Counter
from functools import lru_cache
from math import comb
import sys

@lru_cache(None)
def forests(m):
    if m == 0:
        return ((),)
    return tuple((children,) + tail
                 for k in range(1, m + 1)
                 for children in forests(k - 1)
                 for tail in forests(m - k))

def stats(forest, d=0):
    leaves = 0
    depths = Counter()
    for t in forest:
        depths[d] += 1
        if not t:
            leaves += 1
        else:
            l, c = stats(t, d + 1)
            leaves += l
            depths.update(c)
    return leaves, depths

def B(n,k):
    return comb(n,k) if 0 <= k <= n else 0

def C(m,l,d):
    r = m-d
    if r < l or r < 1:
        return 0
    a = B(r,l)*(B(m+d,l-1)+(2*d+2)*B(m+d,l-2))
    assert a%r == 0
    return a//r

@lru_cache(None)
def cores(m, inchworm=False):
    if m == 1:
        return ((0, ()),) if inchworm else ((0, ()), (1, ()))
    return tuple((2, p) for p in packings(m-1, inchworm))

@lru_cache(None)
def blocks(m, inchworm=False):
    if m == 0:
        return ((),)
    return tuple((c,) + tail for k in range(1,m+1)
                 for c in cores(k,inchworm)
                 for tail in blocks(m-k,inchworm))

@lru_cache(None)
def packings(m, inchworm=False):
    if m == 0:
        return ((),)
    if inchworm:
        return tuple((b,) for b in blocks(m,True))
    return tuple((b,) + tail for k in range(1,m+1)
                 for b in blocks(k) for tail in packings(m-k))

def packing_stats(p):
    m=n=area=steps=0
    for b in p:
        bm=ba=0
        steps += 2+len(b)-1
        for kind, interior in b:
            cm,cn,ca,cs=packing_stats(interior)
            bm += 1+cm
            ba += ca
            n += (1 if kind<2 else 2+cn)
            steps += (1 if kind==0 else 2)+cs
        m += bm
        area += bm+ba
    return m,n,area,steps

def main(limit):
    checked = 0
    paper = {1:{1:2},2:{2:8,3:2},3:{3:32,4:16,5:8,6:2},
             4:{4:128,5:96,6:72,7:48,8:16,9:8,10:2}}
    for m in range(1,limit+1):
        by_leaves = Counter()
        by_depth = Counter()
        by_area = Counter()
        shapes = Counter()
        for f in forests(m):
            l, ds = stats(f)
            assert sum(ds.values()) == m
            by_leaves[l] += 1
            for d,c in ds.items():
                by_depth[l,d] += c
            area = sum((d+1)*c for d,c in ds.items())
            by_area[area] += 4**l//2
            shapes[l,area] += 1
        for l in range(1,m+1):
            assert m*by_leaves[l] == comb(m,l)*comb(m,l-1)
            for d in range(m):
                assert by_depth[l,d] == C(m,l,d), (m,l,d,by_depth[l,d],C(m,l,d))
                checked += 1
            assert sum(C(m,l,d) for d in range(m)) == m*by_leaves[l]
        for l in range(1,m+1):
            areas=[a for (j,a),c in shapes.items() if j==l]
            q,r=divmod(m,l)
            assert min(areas)==(l-r)*q*(q+1)//2+r*(q+1)*(q+2)//2
            assert max(areas)==(m-l+1)*(m+l)//2
        if m<=6:
            counts=Counter(packing_stats(p) for p in packings(m))
            pred=Counter({(m,2*m-l,a,2*(2*m-l)+1+j):c*B(2*l-1,j)
                          for (l,a),c in shapes.items() for j in range(2*l)})
            assert counts==pred
            icounts=Counter(packing_stats(p) for p in packings(m,True))
            ipred=Counter({(m,2*m-l,a,2*(2*m-l)+1):c for (l,a),c in shapes.items()})
            assert icounts==ipred
            print('packing/inchworm grammar checks',sum(counts.values()),sum(icounts.values()))
        if m<=4:
            print('packing area polynomial',m,dict(sorted(by_area.items())))
            assert dict(by_area) == paper[m]
        print('width/4',m,'forests',len(forests(m)))
    print('PASS:',checked,'depth-coefficient checks')

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 10)
