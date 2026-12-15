#!/usr/bin/env python3
"""Exact cycle formula and constructive upper-order diagnostics.

The general proof uses the early-ended-gap/saturation lemmas, not this search.
"""
from itertools import permutations
from bisect import bisect_right
from functools import lru_cache


def ceil_log2(n):
    return (n-1).bit_length()


def formula(n, r):
    assert n >= 3 and r >= 1
    if r == 1:
        return 3
    q = ceil_log2(r)+2
    if r & (r-1) == 0 and n > 2*r and n%2:
        return q+1
    return max(3, min(q, 1+ceil_log2(n)))


def median_order(v):
    if not v:
        return []
    i = len(v)//2
    return [v[i]] + median_order(v[:i]) + median_order(v[i+1:])


def capped_order(v, caps):
    """Construct the weighted-median Cartesian tree for depth caps."""
    if not v:
        return []
    assert min(caps) >= 1
    H = max(caps)
    W = 1 << H
    weights = [1 << (H-c) for c in caps]
    total = sum(weights)
    assert total < W, (v, caps)
    if total < W//2:
        i = len(v)//2
    else:
        partial = 0
        for i, w in enumerate(weights):
            partial += w
            if partial >= W//2:
                break
    return ([v[i]] + capped_order(v[:i],[c-1 for c in caps[:i]])
                   + capped_order(v[i+1:],[c-1 for c in caps[i+1:]]))


def early_gap(a,b,r,m):
    """Order interiors of path [a,b] with both endpoints earlier."""
    d = b-a
    h = m.bit_length()-1
    assert m >= 2 and r <= m
    if d <= m:
        return median_order(list(range(a+1,b)))
    if d > 2*m:
        s = a+m
        return [s]+early_gap(a,s,r,m)+early_gap(s,b,r,m)
    s = a+d//2
    A, B = s-a,b-s
    # In the balanced subgaps, only the far endpoint may add a depth cap.
    lv,rv = list(range(a+1,s)), list(range(s+1,b))
    lc = [h-int(b-x <= r) for x in lv]
    rc = [h-int(x-a <= r) for x in rv]
    return [s]+capped_order(lv,lc)+capped_order(rv,rc)


def path_order(n,r):
    separators = list(range(0,n,r))
    interiors = []
    for i,a in enumerate(separators):
        b = separators[i+1] if i+1 < len(separators) else n
        interiors.extend(median_order(list(range(a+1,b))))
    return separators+interiors


def cycle_order(n,r):
    if r == 1:
        return list(range(n))
    q = ceil_log2(r)+2
    m = 1 << (q-2)
    if n <= 2*m:
        return [0]+median_order(list(range(1,n)))
    if r == m and n%2:
        return [0]+[v+1 for v in path_order(n-1,r)]
    return [0,m]+early_gap(0,m,r,m)+early_gap(m,n,r,m)


def width(n,r,order):
    rank = [0]*n
    for k,v in enumerate(order):
        rank[v]=k
    maximum=1
    for v in range(n):
        reached={v}
        for step in (-1,1):
            low=rank[v]
            for k in range(1,min(r,n-1)+1):
                w=(v+step*k)%n
                if rank[w]<low:
                    low=rank[w]
                    reached.add(w)
        maximum=max(maximum,len(reached))
    return maximum


def all_widths(n,order):
    rank = [0]*n
    for k, v in enumerate(order):
        rank[v] = k
    maximum = [1]*n
    for v in range(n):
        first = [n]*n
        first[v] = 0
        for step in (-1, 1):
            low = rank[v]
            for k in range(1,n):
                w = (v+step*k)%n
                if rank[w] < low:
                    low = rank[w]
                    first[w] = min(first[w], k)
        hist = [0]*n
        for d in first:
            if d<n:
                hist[d]+=1
        count=0
        for r in range(n):
            count+=hist[r]
            maximum[r]=max(maximum[r],count)
    return maximum


def main():
    exact, orders = 0,0
    for n in range(3,10):
        best=[n]*n
        for p in permutations(range(1,n)):
            best=[min(a,b) for a,b in zip(best,all_widths(n,(0,)+p))]
            orders+=1
        for r in range(1,n):
            assert best[r]==formula(n,r),(n,r,best[r],formula(n,r))
            exact+=1
    print('Exact cycles:',exact,'orders:',orders,flush=True)
    constructed=0
    for n in range(3,161):
        for r in range(1,min(n,33)):
            o=cycle_order(n,r)
            assert sorted(o)==list(range(n)),(n,r,o)
            w=width(n,r,o)
            assert w==formula(n,r),(n,r,w,formula(n,r))
            constructed+=1
    print('Constructed exact upper orders:',constructed,flush=True)
    for h in range(1,11):
        m=1<<h
        for r in sorted(set([m//2+1,m-1,m])):
            for n in sorted(set([2*m-1,2*m,2*m+1,2*m+2,3*m-1,3*m,3*m+1])):
                o=cycle_order(n,r)
                assert sorted(o)==list(range(n))
                assert width(n,r,o)==formula(n,r),(n,r)
                constructed+=1
    print('Total direct constructions:',constructed,flush=True)


if __name__=='__main__':
    main()
