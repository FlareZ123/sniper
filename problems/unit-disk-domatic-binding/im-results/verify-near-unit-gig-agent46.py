#!/usr/bin/env python3
"""Exact near-unit GIG construction for arbitrary d; diagnostic for d=2,...,8."""
from bisect import bisect_left, bisect_right, insort
from collections import defaultdict, Counter
from math import comb
import argparse


def construction(d):
    points = {}
    leaves = []
    def visit(a, b, x, y, s, w):
        if a == 0 or b == 0:
            typ = 'A' if a == 0 else 'B'
            e = tuple(w[:i] for i, t in enumerate(w) if t == typ)
            assert len(e) == d
            leaves.append((typ, x, y, e))
            return
        points[w] = (x, y)
        visit(a-1, b, x+s, y+s//2, s//16, w+'A')
        visit(a, b-1, x+s, y-s//2, s//16, w+'B')
    visit(d, d, 0, 0, 2*16**(2*d), '')
    assert len(points) == comb(2*d,d)-1 and len(leaves) == len(points)+1
    assert len({y for x,y in points.values()}) == len(points)
    # Translate x so every horizontal length is at least the common vertical length.
    shift = max(x for x,y in points.values())
    points = {w:(x-shift,y) for w,(x,y) in points.items()}
    leaves = [(t,x-shift,y,e) for t,x,y,e in leaves]
    return points, leaves


def check(d, ratio_denominator=1000):
    points, leaves = construction(d)
    n = len(points)
    row_count = d*len(leaves)
    D = row_count+1
    m = max(abs(v) for x,y in points.values() for v in (x,y,x-y,x+y))
    m = max(m,max(abs(v) for _,x,y,_ in leaves for v in (x,y,x-y,x+y)))
    M = (ratio_denominator+10)*(m+2)*D
    H = {w: (-M+D*(x-y), M-D*(x+y), D*y) for w,(x,y) in points.items()}
    assert all(l<0<r and 2*M<=r-l<=2*M+2*M//ratio_denominator for l,r,y in H.values())
    v_by_y = {y:w for w,(l,r,y) in H.items()}
    low, high = min(v_by_y), max(v_by_y)
    rows = {'A': [], 'B': []}
    for i,(typ,x,y,e) in enumerate(leaves):
        a = x-y if typ=='A' else x+y
        for j in range(d):
            serial = i*d+j+1
            xq = -M+D*a+serial if typ=='A' else M-D*a-serial
            b = D*y
            lo,hi = (b-2*M,b) if typ=='A' else (b,b+2*M)
            assert hi-lo==2*M and (xq<0 if typ=='A' else xq>0)
            assert lo<low if typ=='A' else hi>high
            rows[typ].append((xq,lo,hi,e,j))
    assert len({x for part in rows.values() for x,_,_,_,_ in part}) == row_count
    # Independently enumerate geometric intersections by two exact sweeps.
    degrees=Counter(); resource_palette={w:{len(w)%3} for w in H}
    for typ,part in rows.items():
        key=0 if typ=='A' else 1
        sgn=1 if typ=='A' else -1
        ordered=sorted(H.items(),key=lambda z:sgn*z[1][key])
        active=[]; j=0
        for x,lo,hi,e,copy in sorted(part,key=lambda z:sgn*z[0]):
            while j<n and sgn*ordered[j][1][key]<sgn*x:
                insort(active,ordered[j][1][2]); j+=1
            # The opposite endpoint lies on the other side of x=0.
            assert j==n or ordered[j][1][key]!=x
            actual=tuple(v_by_y[y] for y in active[bisect_right(active,lo):bisect_left(active,hi)])
            assert len(actual)==d and set(actual)==set(e),(d,typ,x,e,actual)
            # All intended crossings are proper, all rows have degree d.
            assert lo not in v_by_y and hi not in v_by_y
            seen={len(w)%3 for w in actual}; assert len(seen)>=2
            col=copy%3 if len(seen)==3 else next(iter({0,1,2}-seen))
            assert seen|{col}=={0,1,2}
            for w in actual:
                degrees[w]+=1; resource_palette[w].add(col)
    assert len(degrees)==n and min(degrees.values())>=d
    assert all(c=={0,1,2} for c in resource_palette.values())
    # Connectedness of incidence graph, with duplicate rows contracted.
    adj=defaultdict(list)
    for i,(_,_,_,e) in enumerate(leaves):
        for w in e: adj[w].append(i)
    seen_words={''}; seen_rows=set(); stack=['']
    while stack:
        w=stack.pop()
        for i in adj[w]:
            if i in seen_rows: continue
            seen_rows.add(i)
            for v in leaves[i][3]:
                if v not in seen_words: seen_words.add(v); stack.append(v)
    assert len(seen_words)==n and len(seen_rows)==len(leaves)
    # Exhaustive two-color obstruction at the two smallest d.
    exhaustive=0
    if d<=3:
        ix={w:i for i,w in enumerate(points)}
        masks=[sum(1<<ix[w] for w in e) for _,_,_,e in leaves]
        for c in range(1<<n):
            assert any(c&e in (0,e) for e in masks)
            exhaustive+=1
    print('PASS',d,'resources',n,'rows',row_count,'edges',d*row_count,'binary_colorings',exhaustive,flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--max-d',type=int,default=8)
    a=p.parse_args()
    for d in range(2,a.max_d+1):check(d)
